// Verilator testbench for nms8245_core.
//
// The Z80 is not part of the simulated design: this testbench plays the CPU
// and runs bus cycles directly, so the board logic (slots, mapper, I/O
// decoding, PSG, RTC, VDP CPU interface, timing) can be checked in isolation.
//
// Build and run:  make -C sim

#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <vector>
#include <cstring>
#include "Vnms8245_core.h"
#include "verilated.h"
#include "sd_image.h"
#include "sdram_model.h"

static Vnms8245_core* top;
static SdImage<Vnms8245_core> sd;
static SdImage<Vnms8245_core, SavPort> sav;     // cartridge save file (block device 0)
static SdImage<Vnms8245_core, Mmc1Port> mmc1;   // SD cards of the MegaFlashROM SCC+ SD
static SdImage<Vnms8245_core, Mmc2Port> mmc2;
static SdramModel<Vnms8245_core> sdr;
static SdImage<Vnms8245_core, LibPort> lib;     // library of the save manager

// DDR3 for the save states: four slots and the manager's staging area, busy
// now and then
static const uint32_t DDR_BASE = 0x07C00000, DDR_WORDS = 5 * 0x10000;
static std::vector<uint64_t> ddr(DDR_WORDS, 0);
static unsigned ddr_bad = 0;
static void ddr_step() {
    static int lat = 0;
    static uint64_t q = 0;
    static uint32_t rng = 1;
    top->ddr_dout_ready = 0;
    if (lat && --lat == 0) { top->ddr_dout = q; top->ddr_dout_ready = 1; }
    rng = rng * 1103515245u + 12345u;
    top->ddr_busy = ((rng >> 16) & 3) == 0;
    if (top->ddr_busy || !(top->ddr_we || top->ddr_rd)) return;
    uint32_t w = top->ddr_addr - DDR_BASE;
    if (w >= DDR_WORDS) { ddr_bad++; return; }
    if (top->ddr_we) ddr[w] = top->ddr_din;
    else { q = ddr[w]; lat = 4; }
}
static uint64_t cycles = 0;
static uint32_t ss_dir[7];                      // the registers a save state gives the CPU
static int failures = 0;

// Frame grabber: the visible area of the last complete frame, 2 VDP clocks
// per pixel (so a 256-pixel mode pixel is 2 wide)
static const int FW = 640, FH = 320;
static std::vector<uint8_t> fb_cur(FW * FH * 3), fb_last(FW * FH * 3);
static int fx = 0, fy = 0, frames_done = 0;
static bool f_old_hb = true, f_old_vs = false;

static void tick() {
    top->clk = 0; top->eval();
    top->clk = 1; top->eval();
    cycles++;
    sd.step(top);
    sav.step(top);                  // after sd: it does not clear the shared sd_buff_wr
    mmc1.step(top); mmc2.step(top);
    lib.step(top);
    if (top->cpu_dirset) for (int k = 0; k < 7; k++) ss_dir[k] = top->cpu_dir[k];
    sdr.step(top);
    ddr_step();
    if (top->ce_pix) {
        if (!top->vga_hblank && !top->vga_vblank && fx < FW && fy < FH) {
            uint8_t* p = &fb_cur[(fy * FW + fx) * 3];
            p[0] = top->vga_r; p[1] = top->vga_g; p[2] = top->vga_b;
        }
        if (!top->vga_hblank) fx++;
    }
    if (top->vga_hblank && !f_old_hb) {
        if (fx > 0 && !top->vga_vblank) fy++;
        fx = 0;
    }
    f_old_hb = top->vga_hblank;
    if (top->vga_vs && !f_old_vs) {
        fb_last = fb_cur;
        std::fill(fb_cur.begin(), fb_cur.end(), 0);
        fy = 0;
        frames_done++;
    }
    f_old_vs = top->vga_vs;
}

static void save_ppm(const char* name) {
    FILE* f = fopen(name, "wb");
    if (!f) return;
    fprintf(f, "P6\n%d %d\n255\n", FW, FH);
    fwrite(fb_last.data(), 1, fb_last.size(), f);
    fclose(f);
}

static uint32_t px(int x, int y) {
    const uint8_t* p = &fb_last[(y * FW + x) * 3];
    return (p[0] << 16) | (p[1] << 8) | p[2];
}

// RGB the VDP outputs for a 9-bit {R,B,G} palette value
static uint32_t rgb9(int rbg) {
    int r = (rbg >> 6) & 7, b = (rbg >> 3) & 7, g = rbg & 7;
    auto e = [](int c) { return (c << 5) | (c << 2) | (c >> 1); };
    return (e(r) << 16) | (e(g) << 8) | e(b);
}

static void ticks(int n) { while (n--) tick(); }

static void bus_idle() {
    top->cpu_mreq_n = 1; top->cpu_iorq_n = 1;
    top->cpu_rd_n = 1;   top->cpu_wr_n = 1;
    top->cpu_m1_n = 1;   top->cpu_rfsh_n = 1;
}

// VDP VRAM reads return the byte the VDP fetched ahead; give it time to arrive
// (up to ~29 + 16 + slot gap clocks), as real software has between accesses.
static void vdp_settle() { for (int i = 0; i < 200; i++) { top->clk = 0; top->eval(); top->clk = 1; top->eval(); } }

static uint8_t cycle_read(bool io, uint16_t a) {
    top->cpu_a = a;
    if (io) top->cpu_iorq_n = 0; else top->cpu_mreq_n = 0;
    top->cpu_rd_n = 0;
    ticks(io ? 8 : 12);               // a Z80 memory read samples at least 12 clocks after MREQ
    uint8_t d = top->cpu_din;
    bus_idle();
    ticks(io ? 70 : 4);
    return d;
}

static void cycle_write(bool io, uint16_t a, uint8_t d) {
    top->cpu_a = a;
    top->cpu_dout = d;
    if (io) top->cpu_iorq_n = 0; else top->cpu_mreq_n = 0;
    top->cpu_wr_n = 0;
    ticks(8);
    bus_idle();
    ticks(io ? 70 : 4);
}

// Port write followed by only 4 idle clocks: faster than any Z80 can
static void cycle_write_fast(uint8_t p, uint8_t d) {
    top->cpu_a = p; top->cpu_dout = d; top->cpu_iorq_n = 0; top->cpu_wr_n = 0;
    ticks(8);
    bus_idle();
    ticks(4);
}

static uint8_t rd(uint16_t a)             { return cycle_read(false, a); }
// a memory read sampled 12 clocks after MREQ, like a Z80 read cycle
static uint8_t rd12(uint16_t a) {
    top->cpu_a = a; top->cpu_mreq_n = 0; top->cpu_rd_n = 0;
    ticks(12);
    uint8_t d = top->cpu_din;
    bus_idle(); ticks(4);
    return d;
}
static void    wr(uint16_t a, uint8_t d)  { cycle_write(false, a, d); }
static uint8_t in(uint8_t p)              { return cycle_read(true, p); }
static void    out(uint8_t p, uint8_t d)  { cycle_write(true, p, d); }

static void check(const char* what, unsigned got, unsigned expect) {
    bool ok = got == expect;
    printf("  %-48s %s  (got %02X, expected %02X)\n", what, ok ? "ok  " : "FAIL", got, expect);
    if (!ok) failures++;
}

static void check_range(const char* what, uint64_t got, uint64_t lo, uint64_t hi) {
    bool ok = got >= lo && got <= hi;
    printf("  %-48s %s  (got %llu, expected %llu..%llu)\n", what, ok ? "ok  " : "FAIL",
           (unsigned long long)got, (unsigned long long)lo, (unsigned long long)hi);
    if (!ok) failures++;
}

static uint8_t rom_byte(uint32_t i) { return (uint8_t)((i * 7) ^ (i >> 8) ^ 0x5A); }

static void vdp_reg(uint8_t r, uint8_t v) { out(0x99, v); out(0x99, 0x80 | r); }

// Clocks from now until the VDP interrupt is asserted
static uint64_t wait_int(uint64_t limit) {
    uint64_t start = cycles;
    while (top->cpu_int_n && cycles - start < limit) tick();
    return cycles - start;
}

// Wait for two interrupts (acknowledging each) so a stale flag does not count
static void sync_int() {
    wait_int(1000000); in(0x99);
    wait_int(1000000); in(0x99);
}

static void press_key(uint8_t code, bool ext, bool pressed) {
    static bool toggle = false;
    toggle = !toggle;
    top->ps2_key = (toggle << 10) | (pressed << 9) | (ext << 8) | code;
    ticks(2);
}

//----------------------------------------------------------------------------
// WD2793 + drive. Expected times follow openMSX (WD2793.cc, RealDrive.cc):
// 200000 us per rotation, index pulse 4000 us, 32 us per byte, standard
// track with the C byte of sector R at 162 + 658 * (R - 1), data 44 bytes
// after it, first DRQ 2 bytes after the data mark.
//----------------------------------------------------------------------------
static const double US = CLK_HZ / 1e6;             // clocks per microsecond
static uint8_t sec_byte(uint32_t lsec, uint32_t i) { return (uint8_t)(lsec * 13 + i * 7 + (i >> 8)); }

static uint8_t fdc_st()  { return rd(0x7FF8); }
static bool    fdc_drq() { return !(rd(0x7FFF) & 0x80); }
static bool    fdc_irq() { return !(rd(0x7FFF) & 0x40); }
static uint64_t fdc_wait_irq(double max_us) {
    uint64_t t0 = cycles;
    while (!fdc_irq() && cycles - t0 < (uint64_t)(max_us * US)) {}
    return cycles - t0;
}
// time of the next index pulse start (status bit 1 after a Force Interrupt)
static uint64_t fdc_index_edge() {
    wr(0x7FF8, 0xD0);
    uint64_t t0 = cycles;
    while ((fdc_st() & 0x02) && cycles - t0 < 300000 * US) {}
    while (!(fdc_st() & 0x02) && cycles - t0 < 300000 * US) {}
    return cycles;
}

static void test_fdc() {
    printf("WD2793 and drive A\n");
    sd.data.resize(1440 * 512);
    for (uint32_t l = 0; l < 1440; l++)
        for (uint32_t i = 0; i < 512; i++) sd.data[l * 512 + i] = sec_byte(l, i);
    sd.mount();
    ticks(10);

    wr(0xFFFF, 0xAC);                                   // page 1 -> 3-3
    check("7FFD: disk changed (bit 2 low) once", rd(0x7FFD), 0x00);
    check("7FFD: then not changed", rd(0x7FFD), 0x04);
    check("status: ready, motor off: no track 0, no index", fdc_st() & 0x87, 0x00);
    wr(0x7FFD, 0x80);                                   // drive A, motor on
    ticks(200);
    check("status: motor on, head at track 0", fdc_st() & 0x84, 0x04);

    // index pulse: period 200000 us, 4000 us long
    uint64_t e1 = fdc_index_edge();
    while (fdc_st() & 0x02) {}
    uint64_t f1 = cycles;
    uint64_t e2 = fdc_index_edge();
    check_range("index period 200000 us", e2 - e1, (uint64_t)(199995 * US), (uint64_t)(200005 * US));
    check_range("index pulse 4000 us", f1 - e1, (uint64_t)(3995 * US), (uint64_t)(4005 * US));

    // restore (the reset Restore ran with the motor off and left track 254)
    check("track register after the reset Restore", rd(0x7FF9), 254);
    wr(0x7FF8, 0x00);
    check_range("restore at track 0 ends at once", fdc_wait_irq(1000), 0, 100);
    check("track register 0", rd(0x7FF9), 0);

    // seek to track 5 at 6 ms per step
    wr(0x7FFB, 5);
    uint64_t t0 = cycles;
    wr(0x7FF8, 0x10);
    uint64_t dt = fdc_wait_irq(100000);
    check_range("seek 0->5 at 6 ms/step = 30000 us", dt, (uint64_t)(29990 * US), (uint64_t)(30010 * US));
    (void)t0;
    check("track register 5", rd(0x7FF9), 5);
    check("status after seek: not track 0", fdc_st() & 0x9D, 0x00);

    // read sector 3 of track 5 side 0 right after an index pulse
    wr(0x7FFC, 0); wr(0x7FFA, 3);
    uint64_t ie = fdc_index_edge();
    wr(0x7FF8, 0x80);
    uint8_t buf[512]; int n = 0; uint64_t tf = 0, tl = 0;
    uint64_t st0 = cycles;
    while (n < 512 && cycles - st0 < (uint64_t)(400000 * US))
        if (fdc_drq()) { if (!n) tf = cycles; buf[n++] = rd(0x7FFB); tl = cycles; }
    fdc_wait_irq(1000);
    check("read sector: 512 bytes", n, 512);
    uint32_t lsec = 9 * (0 + 2 * 5) + 2;
    int bad = 0;
    for (int i = 0; i < 512; i++) if (buf[i] != sec_byte(lsec, i)) bad++;
    check("read sector: data matches the image", bad, 0);
    check("read sector: status (no CRC error, done)", fdc_st(), 0x00);
    double first = (162 + 658 * 2 + 46) * 32.0;
    check_range("first DRQ (162+1316+46)*32 us after index", tf - ie, (uint64_t)((first - 3) * US), (uint64_t)((first + 3) * US));
    check_range("511 bytes later at 32 us per byte", tl - tf, (uint64_t)((511 * 32 - 2) * US), (uint64_t)((511 * 32 + 2) * US));

    // lost data: read the first byte 100 us late -> byte 3, LOST DATA
    wr(0x7FFA, 4);
    wr(0x7FF8, 0x80);
    while (!fdc_drq()) {}
    ticks((int)(100 * US));
    uint8_t late = rd(0x7FFB);
    for (int i = 0; i < 508; i++) { while (!fdc_drq()) {} rd(0x7FFB); }
    fdc_wait_irq(1000);
    check("lost data: first byte read is byte 3", late, sec_byte(9 * 10 + 3, 3));
    check("lost data: status bit 2", fdc_st(), 0x04);

    // read address: first header after the index pulse is sector 1
    fdc_index_edge();
    wr(0x7FF8, 0xC0);
    uint8_t id[6]; n = 0;
    while (n < 6) if (fdc_drq()) id[n++] = rd(0x7FFB);
    fdc_wait_irq(1000);
    check("read address C", id[0], 5);
    check("read address H", id[1], 0);
    check("read address R", id[2], 1);
    check("read address N", id[3], 2);
    check("read address: sector register = C", rd(0x7FFA), 5);
    check("read address: status", fdc_st(), 0x00);

    // write sector 2 of track 5 side 1
    wr(0x7FFC, 1); wr(0x7FF9, 5); wr(0x7FFA, 2);
    wr(0x7FF8, 0xA0);
    n = 0; st0 = cycles;
    while (n < 512 && cycles - st0 < (uint64_t)(400000 * US))
        if (fdc_drq()) { wr(0x7FFB, (uint8_t)(n ^ 0xA5)); n++; }
    fdc_wait_irq(1000);
    check("write sector: status", fdc_st(), 0x00);
    ticks(100000);                                      // flush to the image
    uint32_t wsec = 9 * (1 + 2 * 5) + 1;
    bad = 0;
    for (int i = 0; i < 512; i++) if (sd.data[wsec * 512 + i] != (uint8_t)(i ^ 0xA5)) bad++;
    check("write sector: image updated", bad, 0);
    bad = 0;
    for (uint32_t l = 0; l < 1440; l++) if (l != wsec)
        for (int i = 0; i < 512; i++) if (sd.data[l * 512 + i] != sec_byte(l, i)) { bad++; break; }
    check("write sector: no other sector changed", bad, 0);
    wr(0x7FF8, 0x80);
    n = 0; st0 = cycles;
    while (n < 512 && cycles - st0 < (uint64_t)(400000 * US))
        if (fdc_drq()) buf[n++] = rd(0x7FFB);
    fdc_wait_irq(1000);
    bad = 0;
    for (int i = 0; i < 512; i++) if (buf[i] != (uint8_t)(i ^ 0xA5)) bad++;
    check("read back the written sector", bad, 0);

    // record not found: after 5 index pulses
    wr(0x7FFA, 10);
    ie = fdc_index_edge();
    wr(0x7FF8, 0x80);
    dt = fdc_wait_irq(1100000);
    check("sector 10: record not found", fdc_st(), 0x10);
    check_range("... after 5 revolutions", cycles - ie, (uint64_t)(1000000 * US) - 2000, (uint64_t)(1000000 * US) + 4000);

    // write track (format) of track 5 side 1, then read a sector
    std::vector<uint8_t> fmt;
    auto put = [&](int cnt, uint8_t v) { while (cnt--) fmt.push_back(v); };
    put(80, 0x4E); put(12, 0x00); put(3, 0xF6); put(1, 0xFC); put(50, 0x4E);
    for (int r = 1; r <= 9; r++) {
        put(12, 0x00); put(3, 0xF5); put(1, 0xFE); put(1, 5); put(1, 1); put(1, r); put(1, 2); put(1, 0xF7);
        put(22, 0x4E); put(12, 0x00); put(3, 0xF5); put(1, 0xFB); put(512, 0xE5); put(1, 0xF7); put(84, 0x4E);
    }
    wr(0x7FF8, 0xF0);
    size_t k = 0; st0 = cycles;
    while (!fdc_irq() && cycles - st0 < (uint64_t)(500000 * US))
        if (fdc_drq()) wr(0x7FFB, k < fmt.size() ? fmt[k++] : 0x4E);
    check("write track: status", fdc_st(), 0x00);
    ticks(200000);
    bad = 0;
    for (int r = 0; r < 9; r++)
        for (int i = 0; i < 512; i++) if (sd.data[(9 * 11 + r) * 512 + i] != 0xE5) bad++;
    check("write track: all 9 sectors E5 in the image", bad, 0);
    wr(0x7FFA, 7);
    wr(0x7FF8, 0x80);
    n = 0; st0 = cycles;
    while (n < 512 && cycles - st0 < (uint64_t)(400000 * US))
        if (fdc_drq()) buf[n++] = rd(0x7FFB);
    fdc_wait_irq(1000);
    bad = 0;
    for (int i = 0; i < 512; i++) if (buf[i] != 0xE5) bad++;
    check("read a formatted sector", bad, 0);
    check("... status", fdc_st(), 0x00);

    wr(0x7FFD, 0x00);                                   // motor off
    wr(0xFFFF, 0xAA);
}

//----------------------------------------------------------------------------
// Cartridges
//----------------------------------------------------------------------------
static uint8_t img_val(uint32_t i) { return (uint8_t)((i >> 13) * 37 + (i & 0x1FFF) * 3 + 1); }
static std::vector<uint8_t> make_img(uint32_t size) {
    std::vector<uint8_t> v(size);
    for (uint32_t i = 0; i < size; i++) v[i] = img_val(i);
    return v;
}
static void put_triples(std::vector<uint8_t>& v, uint32_t at, uint16_t reg, int n) {
    for (int k = 0; k < n; k++) { v[at + 3 * k] = 0x32; v[at + 3 * k + 1] = reg & 0xFF; v[at + 3 * k + 2] = reg >> 8; }
}
// download like hps_io: one byte per write, honouring the wait signal; the
// machine is held in reset
static void load_cart(int slot, const std::vector<uint8_t>& v, int type) {
    if (slot == 1) top->cart1_type = type; else top->cart2_type = type;
    top->reset = 1;
    top->cart_dl = 1; top->cart_dl_slot = slot - 1;
    ticks(4);
    for (uint32_t i = 0; i < v.size(); i++) {
        top->cart_dl_addr = i; top->cart_dl_data = v[i]; top->cart_dl_wr = 1;
        tick();
        top->cart_dl_wr = 0;
        tick();
        while (top->cart_dl_wait) tick();
    }
    ticks(4);
    top->cart_dl = 0;
    ticks(4);
    for (int n = 0; top->sav_busy && n < 100000000; n++) tick();   // a flash chip is filled
    top->reset = 0;
    ticks(10);
}
static uint8_t at(const std::vector<uint8_t>& v, uint32_t block8, uint16_t a) {
    uint32_t i = block8 * 0x2000 + (a & 0x1FFF);
    return i < v.size() ? v[i] : 0xFF;
}

static void test_cart() {
    printf("Cartridge: plain 16 KB ROM, header at 4000 (mirrored)\n");
    auto p16 = make_img(0x4000);
    p16[0] = 'A'; p16[1] = 'B'; p16[2] = 0x10; p16[3] = 0x40;
    for (int i = 4; i < 16; i++) p16[i] = 0;
    load_cart(1, p16, 0);
    out(0xA8, 0x55);                       // all pages slot 1
    check("4000 = ROM 0000", rd12(0x4000), p16[0]);
    check("7FFF = ROM 3FFF", rd12(0x7FFF), p16[0x3FFF]);
    check("8000 mirrors ROM 0000", rd12(0x8000), p16[0]);
    check("0123 mirrors ROM 0123", rd12(0x0123), p16[0x123]);
    check("E000 mirrors ROM 2000", rd12(0xE000), p16[0x2000]);
    out(0xA8, 0x00);
    check("slot 2 empty: FF", (out(0xA8, 0xAA), rd12(0x4000)), 0xFF);

    printf("Cartridge: BASIC ROM in page 2\n");
    auto b16 = make_img(0x4000);
    b16[0] = 'A'; b16[1] = 'B'; for (int i = 2; i < 16; i++) b16[i] = 0; b16[8] = 0x10; b16[9] = 0x80;
    load_cart(1, b16, 0);
    out(0xA8, 0x55);
    check("8000 = ROM 0000", rd12(0x8000), b16[0]);
    check("A001 = ROM 2001", rd12(0xA001), b16[0x2001]);
    check("4000 unmapped", rd12(0x4000), 0xFF);
    check("C000 unmapped", rd12(0xC000), 0xFF);

    printf("Cartridge: ASCII8 512 KB (guessed)\n");
    auto a8 = make_img(0x80000);
    put_triples(a8, 0x100, 0x6800, 5); put_triples(a8, 0x200, 0x7800, 5);
    load_cart(1, a8, 0);
    out(0xA8, 0x55);
    check("reset: 4000 = block 0", rd12(0x4000), at(a8, 0, 0x4000));
    check("reset: A000 = block 0", rd12(0xA000), at(a8, 0, 0xA000));
    check("reset: 0000 unmapped", rd12(0x0000), 0xFF);
    check("reset: C000 unmapped", rd12(0xC000), 0xFF);
    wr(0x6000, 5); wr(0x6800, 6); wr(0x7000, 7); wr(0x7800, 63);
    check("6000=5: 4000 = block 5", rd12(0x4123), at(a8, 5, 0x4123));
    check("6800=6: 6000 = block 6", rd12(0x7FFF), at(a8, 6, 0x7FFF));
    check("7000=7: 8000 = block 7", rd12(0x8000), at(a8, 7, 0x8000));
    check("7800=63: A000 = block 63", rd12(0xBFFE), at(a8, 63, 0xBFFE));
    wr(0x6000, 64 + 3);
    check("block 67 wraps to 3 (64 blocks)", rd12(0x4000), at(a8, 3, 0x4000));
    {
        int bad = 0;
        for (int k = 0; k < 64; k++) {
            uint32_t blk = (k * 29) & 63; uint16_t a = 0x8000 + ((k * 4099) & 0x1FFF);
            wr(0x7000, blk);
            if (rd12(a) != at(a8, blk, a)) bad++;
        }
        check("64 random bank reads from SDRAM", bad, 0);
    }

    printf("Cartridge: ASCII8 128 KB, registers written at 68FF/70FF/78FF (guessed)\n");
    auto a8w = make_img(0x20000);
    put_triples(a8w, 0x100, 0x68FF, 5); put_triples(a8w, 0x200, 0x70FF, 5); put_triples(a8w, 0x300, 0x78FF, 5);
    load_cart(1, a8w, 0);
    out(0xA8, 0x55);
    wr(0x70FF, 7);
    check("70FF=7: 8000 = block 7 (ASCII8, not generic 8 KB)", rd12(0x8000), at(a8w, 7, 0x8000));
    wr(0x68FF, 9);
    check("68FF=9: 6000 = block 9", rd12(0x6001), at(a8w, 9, 0x6001));

    printf("Cartridge: ASCII16 (OSD choice), 128 KB\n");
    auto a16 = make_img(0x20000);
    load_cart(1, a16, 3);
    out(0xA8, 0x55);
    check("reset: 4000 = 16 KB block 0", rd12(0x6001), at(a16, 1, 0x6001));
    wr(0x6000, 2); wr(0x7000, 7);
    check("6000=2: 4000 = 16 KB block 2", rd12(0x4000), at(a16, 4, 0x4000));
    check("... 6000 = its second half", rd12(0x6000), at(a16, 5, 0x6000));
    check("7000=7: 8000 = 16 KB block 7", rd12(0xA555), at(a16, 15, 0xA555));
    wr(0x6800, 1);
    check("6800 is no register", rd12(0x4000), at(a16, 4, 0x4000));
    check("0000 unmapped", rd12(0x0000), 0xFF);

    printf("Cartridge: Konami 256 KB (guessed)\n");
    auto kn = make_img(0x40000);
    put_triples(kn, 0x300, 0x8000, 4); put_triples(kn, 0x400, 0xA000, 4);
    load_cart(1, kn, 0);
    out(0xA8, 0x55);
    check("reset: 0000 = block 0 (mirror)", rd12(0x0000), at(kn, 0, 0));
    check("reset: A000 = block 3", rd12(0xA000), at(kn, 3, 0xA000));
    check("reset: E000 = block 3 (mirror)", rd12(0xE000), at(kn, 3, 0xE000));
    wr(0x6000, 9); wr(0x8000, 10); wr(0xA000, 31);
    check("6000=9", rd12(0x6000), at(kn, 9, 0x6000));
    check("... mirrored at 2000", rd12(0x2000), at(kn, 9, 0x2000));
    check("8000=10, mirrored at C000", rd12(0xC000), at(kn, 10, 0xC000));
    check("A000=31", rd12(0xA000), at(kn, 31, 0xA000));
    wr(0x4000, 12);
    check("4000 is fixed", rd12(0x4000), at(kn, 0, 0x4000));

    printf("Cartridge: Konami SCC 128 KB in slot 2 (guessed)\n");
    auto sc = make_img(0x20000);
    put_triples(sc, 0x500, 0x9000, 4); put_triples(sc, 0x600, 0xB000, 4);
    load_cart(2, sc, 0);
    out(0xA8, 0xAA);
    check("reset: 4000 = block 2 (mirror)", rd12(0x0000), at(sc, 2, 0));
    check("reset: 8000 = block 2", rd12(0x8000), at(sc, 2, 0x8000));
    wr(0x5000, 4); wr(0x7000, 5); wr(0x9000, 6); wr(0xB000, 15);
    check("5000=4", rd12(0x4000), at(sc, 4, 0x4000));
    check("7000=5", rd12(0x6000), at(sc, 5, 0x6000));
    check("9000=6, mirror at 0000", rd12(0x0000), at(sc, 6, 0x0000));
    check("B000=15, mirror at 2000", rd12(0x2000), at(sc, 15, 0x2000));
    check("SCC off: 9800 is ROM", rd12(0x9800), at(sc, 6, 0x9800));
    wr(0x9000, 0x3F);
    wr(0x9800, 0x40);
    check("SCC on: wave RAM write/read", rd12(0x9800), 0x40);
    check("SCC on: 9880 reads FF", rd12(0x9880), 0xFF);
    check("SCC on: 9000 is a bank register", rd12(0x8000), at(sc, 0x3F & 15, 0x8000));
    rd12(0x98E0);                          // read sets the deformation register to FF
    wr(0x9801, 0x11);
    check("deformation FF: waves read-only", rd12(0x9801) != 0x11, 1);
    wr(0x98E0, 0x00);
    wr(0x9801, 0x11);
    check("deformation 00: waves writable", rd12(0x9801), 0x11);
    int16_t base = (int16_t)top->audio;
    for (int i = 0; i < 32; i++) wr(0x9800 + i, 0x7F);
    wr(0x9880, 0x00); wr(0x9881, 0x01);    // period 256
    wr(0x988A, 15); wr(0x988F, 0x01);      // volume 15, channel 1 on
    ticks(300 * 6);
    check("SCC channel 1 sounds: (0x7F*15 >> 4) * 281/16", (int16_t)top->audio - base, 119 * 281 / 16);
    wr(0x988F, 0x00);
    ticks(300 * 6);
    check("... and is silent when disabled", (int16_t)top->audio - base, 0);

    printf("Cartridge: Sound Cartridge (SCC+) in slot 2\n");
    load_cart(2, {}, 7);
    out(0xA8, 0xAA);
    wr(0x4000, 0x99);
    wr(0xBFFE, 0x10);                      // all banks RAM
    wr(0x4000, 0x11); wr(0x6000, 0x22); wr(0x8000, 0x33); wr(0xA000, 0x44);
    check("RAM mode: bank 1 RAM", rd12(0x4000), 0x11);
    check("RAM mode: bank 4 RAM", rd12(0xA000), 0x44);
    wr(0x5000, 0x77);                      // a RAM write, not a bank register
    check("RAM mode: 5000 is RAM", rd12(0x5000), 0x77);
    wr(0xBFFF, 0x00);                      // ROM mode (mirror of BFFE)
    wr(0x5000, 5);                         // bank 1 = block 5
    wr(0xBFFE, 0x01);                      // bank 1 RAM
    wr(0x4000, 0x55);
    wr(0xBFFE, 0x00); wr(0x5000, 0x10);    // block 0 (value & 0F)
    check("bank register: block 0", rd12(0x4000), 0x11);
    wr(0x5000, 5);
    check("bank register: block 5", rd12(0x4000), 0x55);
    wr(0xBFFE, 0x04); wr(0x8000, 0xAB);
    check("mode 04: bank 3 not RAM outside SCC+ mode", rd12(0x8000), 0x33);
    wr(0xBFFE, 0x24); wr(0x8000, 0xAB);
    check("mode 24: bank 3 RAM", rd12(0x8000), 0xAB);
    wr(0xBFFE, 0x00); wr(0x9000, 0x3F);    // SCC mode, SCC at 9800
    wr(0x9800, 0x40);
    check("SCC mode: wave write/read", rd12(0x9800), 0x40);
    wr(0x9860, 0x12);
    check("SCC mode: channel 4 write also writes channel 5 (read at 98A0)", rd12(0x98A0), 0x12);
    check("SCC mode: 9880 reads FF", rd12(0x9880), 0xFF);
    wr(0xBFFE, 0x20); wr(0xB000, 0x80);    // SCC+ mode, SCC+ at B800
    check("SCC+ mode: 9800 is memory again", rd12(0x9800) != 0x40, 1);
    check("SCC+ mode: B800 wave", rd12(0xB800), 0x40);
    wr(0xB880, 0x77);
    check("SCC+ mode: channel 5 wave separate", rd12(0xB880), 0x77);
    check("... channel 4 unchanged", rd12(0xB860), 0x12);
    base = (int16_t)top->audio;
    for (int i = 0; i < 32; i++) wr(0xB800 + i, 0x7F);
    wr(0xB8A0, 0x00); wr(0xB8A1, 0x01);    // period 256 at A0 in SCC+ mode
    wr(0xB8AA, 15); wr(0xB8AF, 0x01);
    ticks(300 * 6);
    check("SCC+ mode: channel 1 sounds", (int16_t)top->audio - base, 119 * 281 / 16);
    wr(0xB8AF, 0x00);
    wr(0xBFFE, 0x00);
    out(0xA8, 0x00);
    top->cart2_type = 0;
}


// opcode fetch (M1) read
static uint8_t rdm1(uint16_t a) {
    top->cpu_m1_n = 0;
    uint8_t d = rd12(a);
    top->cpu_m1_n = 1;
    return d;
}
static void reset_pulse() { top->reset = 1; ticks(10); top->reset = 0; ticks(10); }

// cart_slot T_* codes (OSD order)
enum { C_ASCII8 = 2, C_DOS2 = 27, C_A8R = 16, C_GEN16 = 17, C_RTYPE = 31, C_CROSSB = 32,
       C_SLR = 34, C_GM2 = 36, C_HALNOTE = 37, C_SYNTH = 40, C_KBDM = 41, C_DOOLY = 46,
       C_MSXTRA = 47, C_NEO8 = 48, C_Z90 = 52, C_MULTI = 57, C_HQ2 = 60, C_ARC = 61 };

static uint8_t dooly(uint8_t v, int c) {
    switch (c) {
    case 0: return v;
    case 1: return (v & 0xf8) | (v << 2 & 0x04) | (v >> 1 & 0x03);
    case 4: return (v & 0xf8) | (v >> 2 & 0x01) | (v << 1 & 0x06);
    case 2: case 5: case 6:
        switch (v & 7) {
        case 1: case 2: case 4: return v & 0xf8;
        case 3: case 5: case 6:
            if (c == 2) return (v & 0xf8) | (((v << 2 & 0x04) | (v >> 1 & 0x03)) ^ 0x07);
            if (c == 5) return v ^ 0x07;
            return (v & 0xf8) | (((v >> 2 & 0x01) | (v << 1 & 0x06)) ^ 0x07);
        default: return v;
        }
    default: return v | 0x07;
    }
}
static uint8_t hq2(uint8_t i) {
    return (uint8_t)((((i << 4) & 0x50) | ((i >> 3) & 0x05) | ((i << 1) & 0xa0) | ((i << 2) & 0x08) | ((i >> 6) & 0x02)) ^ 0x4d);
}

static void test_mappers() {
    printf("Cartridge: more mapper types (OSD choice)\n");
    auto img = make_img(0x40000);          // 256 KB
    out(0xA8, 0x55);

    load_cart(1, img, C_GEN16); out(0xA8, 0x55);
    check("Generic16: reset 8000 = 16 KB block 1", rd12(0x8001), at(img, 2, 0x8001));
    check("... 0000 unmapped", rd12(0x0000), 0xFF);
    wr(0x8123, 5);
    check("write 8123=5: 8000 = 16 KB block 5", rd12(0xA000), at(img, 11, 0xA000));

    load_cart(1, img, C_A8R); out(0xA8, 0x55);
    wr(0x6000, 9);
    check("ASCII8-R: 6000 sets page A000", rd12(0xA000), at(img, 9, 0xA000));
    check("... 4000 unchanged", rd12(0x4000), at(img, 0, 0x4000));

    load_cart(1, make_img(0x60000), C_RTYPE); out(0xA8, 0x55);
    {
        auto r = make_img(0x60000);
        check("R-Type: reset 4000 = 16 KB block 17h", rd12(0x4000), at(r, 0x2E, 0x4000));
        wr(0x4000, 0x1F);
        check("write 1F: 8000 = block 17h (bit 4 masks to 17h)", rd12(0x8000), at(r, 0x2E, 0x8000));
        wr(0x7FFF, 0x0A);
        check("write 0A: 8000 = block 0Ah", rd12(0x8000), at(r, 0x14, 0x8000));
    }

    load_cart(1, make_img(0x10000), C_CROSSB); out(0xA8, 0x55);
    {
        auto c = make_img(0x10000);
        check("Cross Blaim: reset 0000 = block 1", rd12(0x0000), at(c, 2, 0x0000));
        wr(0x4045, 3);
        check("write 3: 8000 = block 3", rd12(0x8000), at(c, 6, 0x8000));
        check("... C000 unmapped", rd12(0xC000), 0xFF);
    }

    load_cart(1, img, C_SLR);
    out(0xA8, 0x54);                       // page 0: slot 0 (BIOS)
    check("Super Lode Runner: reset 8000 = block 0", rd12(0x8000), at(img, 0, 0x8000));
    check("... 4000 unmapped", rd12(0x4000), 0xFF);
    wr(0x0000, 6);                         // write to 0000 in slot 0
    check("write 0000 (slot 0) = 6: 8000 = 16 KB block 6", rd12(0x8000), at(img, 12, 0x8000));

    load_cart(1, img, C_Z90); out(0xA8, 0x55);
    out(0x77, 0x85);                       // mode 80, page 2*5 = 10
    check("Zemina 90-in-1: OUT 77h,85h: 4000 = block 8", rd12(0x4000), at(img, 8, 0x4000));
    check("... 8000 = block 10", rd12(0x8000), at(img, 10, 0x8000));
    out(0x77, 0xC3);                       // mode C0, page 6
    check("OUT 77h,C3h: A000 = block 6", rd12(0xA000), at(img, 6, 0xA000));

    load_cart(1, img, C_NEO8); out(0xA8, 0x55);
    wr(0x5000, 0x23); wr(0x5001, 0x00);    // region 0 (0000-1FFF) = 23h (wraps to 3)
    check("Neo-8: 5000/5001 set page 0000", rd12(0x0000), at(img, 0x03, 0x0000));
    wr(0x7800, 0x11);
    check("7800 sets page A000", rd12(0xA000), at(img, 0x11, 0xA000));

    load_cart(1, make_img(0x8000), C_DOOLY); out(0xA8, 0x55);
    {
        auto dv = make_img(0x8000);
        int bad = 0;
        for (int c = 0; c < 8; c++) {
            wr(0x8780, c);
            for (int k = 0; k < 8; k++) { uint16_t a = 0x4000 + k * 0x0F13; if (rd12(a) != dooly(dv[a - 0x4000], c)) bad++; }
        }
        check("Dooly: data conversions 0-7", bad, 0);
    }

    load_cart(1, make_img(0x20000), C_HQ2); out(0xA8, 0x55);
    {
        auto h = make_img(0x20000);
        check("Holy Quran 2: plain before the first opcode fetch", rd12(0x4010), at(h, 0, 0x4010));
        check("... the opcode fetch itself plain", rdm1(0x4000), at(h, 0, 0x4000));
        check("... then decrypted", rd12(0x4010), hq2(at(h, 0, 0x4010)));
        wr(0x5400, 0x85);                   // region 3 (6000) = block 5
        check("5400 sets page 6000 (value & 7F)", rd12(0x6001), hq2(at(h, 5, 0x6001)));
    }

    load_cart(1, img, C_ARC); out(0xA8, 0x55);
    check("Arc: port 7F reads FF", in(0x7F), 0xFF);
    out(0x7F, 0x35); out(0x7F, 0x35); out(0x7F, 0x35);
    check("after three 35h: DA", in(0x7F), 0xDA);
    check("Arc: 8000 = 16 KB block 1", rd12(0x8000), at(img, 2, 0x8000));

    load_cart(1, make_img(0x8000), C_MSXTRA); out(0xA8, 0x55);
    check("MSXtra: RAM initial A5", rd12(0x6000), 0xA5);
    check("... 5A", rd12(0x6801), 0x5A);
    wr(0x7123, 0x42);
    check("RAM write, mirrored every 2 KB", rd12(0x6123), 0x42);
    check("4000 = ROM", rd12(0x4000), make_img(0x8000)[0]);

    {
        auto mr = make_img(0x80000);       // 8 x 64 KB
        load_cart(1, mr, C_MULTI); out(0xA8, 0x55);
        uint8_t v = rd12(0x0000); int g0 = -1;
        for (int g = 0; g < 8; g++) if (v == at(mr, g * 8, 0)) g0 = g;
        check_range("MultiRom: a game is selected", g0, 0, 7);
        reset_pulse(); out(0xA8, 0x55);
        check("reset selects the next game", rd12(0x4000), at(mr, ((g0 + 1) & 7) * 8 + 2, 0x4000));
    }

    load_cart(1, make_img(0x8000), C_SYNTH); out(0xA8, 0x55);
    {
        int16_t lo, hi;
        wr(0x4000, 0x00); ticks(50); lo = (int16_t)top->audio;
        wr(0x4000, 0xFF); ticks(50); hi = (int16_t)top->audio;
        check_range("Synthesizer: DAC moves the audio", hi - lo, 1000, 30000);
        wr(0x4010, 0x00); ticks(50);
        check("... 4010 is no DAC address", (int16_t)top->audio, hi);
    }

    load_cart(1, make_img(0x8000), C_KBDM); out(0xA8, 0x55);
    check("Keyboard Master: port 00 reads 00 (VLM5030 not busy)", in(0x00), 0x00);

    {
        auto gm = make_img(0x20000);
        load_cart(1, gm, C_GM2); out(0xA8, 0x55);
        check("Game Master 2: reset 6000 = block 1", rd12(0x6000), at(gm, 1, 0x6000));
        wr(0x8000, 0x07);
        check("8000=7: 8000 = block 7", rd12(0x9FFF), at(gm, 7, 0x9FFF));
        wr(0xA000, 0x30);                  // SRAM upper half at A000-BFFF, writable
        wr(0xB123, 0x5C);
        check("SRAM write B123, read at A123 (4 KB mirror)", rd12(0xA123), 0x5C);
        wr(0x6000, 0x10);                  // SRAM lower half at 6000-7FFF
        wr(0xB124, 0x6D);                  // now goes to the lower half
        check("lower half at 7124", rd12(0x7124), 0x6D);
        wr(0xA000, 0x02);                  // ROM block 2, SRAM read-only
        check("A000=2: A000 = block 2", rd12(0xA000), at(gm, 2, 0xA000));
        wr(0xB124, 0x11);
        check("SRAM not writable: lower half keeps 6D", rd12(0x7124), 0x6D);
        check("... B124 still ROM", rd12(0xB124), at(gm, 2, 0xB124));
    }

    {
        auto hn = make_img(0x100000);
        load_cart(1, hn, C_HALNOTE); out(0xA8, 0x55);
        check("Halnote: reset 4000 = block 0", rd12(0x4000), at(hn, 0, 0x4000));
        wr(0x4FFF, 0x80 | 3);              // page 4000 = block 83h, SRAM on
        check("4FFF=83h: 4000 = block 3 (128 blocks)", rd12(0x4000), at(hn, 3, 0x4000));
        wr(0x1234, 0x99);
        check("SRAM at 0000-3FFF", rd12(0x1234), 0x99);
        wr(0x77FF, 0x21); wr(0x6FFF, 0x80 | 1);   // sub-mapper on
        check("sub-mapper: 7000 = 80000 + 21h x 2 KB", rd12(0x7001), hn[0x80000 + 0x21 * 0x800 + 1]);
        check("... 6000 = block 1", rd12(0x6000), at(hn, 1, 0x6000));
    }

    load_cart(1, {}, 0);
    out(0xA8, 0x00);
    top->cart1_type = 0;
}

// Main mounts the .sav file right after a cartridge download, the machine
// still in reset; the top level keeps it in reset while sav_busy
static void mount_sav(const std::vector<uint8_t>& d, int slot) {
    sav.data = d;
    top->sav_slot = slot - 1;
    top->reset = 1;
    sav.mount();
    ticks(4);
    int n = 0;
    while (top->sav_busy && n < 100000000) { tick(); n++; }
    top->reset = 0;
    ticks(10);
}
static void pulse_save() {
    top->sav_save = 1; tick(); top->sav_save = 0;
}
// port B only gets SDRAM during CPU memory cycles that need no cartridge:
// keep reading the BIOS like a running Z80
static void wait_writes(uint64_t n) {
    for (int i = 0; i < 400000 && sav.writes < n; i++) rd12(0x0000);
    for (int i = 0; i < 300; i++) rd12(0x0000);   // the last block's transfer
}

static void test_sram() {
    printf("Cartridge SRAM: ASCII8 + 8 KB SRAM, 128 KB ROM in slot 1, save file present\n");
    auto rom = make_img(0x20000);
    std::vector<uint8_t> file(0x2000);
    for (int i = 0; i < 0x2000; i++) file[i] = (uint8_t)(i * 7 + 3);
    load_cart(1, rom, 8);
    mount_sav(file, 1);
    check("loaded, held in reset meanwhile; SRAM available", top->sav_avail, 1);
    out(0xA8, 0x55);
    wr(0x7000, 0x10);                       // SRAM bit = 16 blocks of 8 KB
    check("7000=10h: 8000 reads SRAM 0000", rd12(0x8000), file[0]);
    check("... 9FFF reads SRAM 1FFF", rd12(0x9FFF), file[0x1FFF]);
    wr(0x6000, 0x10);
    check("6000=10h: 4000 reads SRAM too", rd12(0x4123), file[0x123]);
    wr(0x4123, 0x99);
    check("... but takes no writes there", rd12(0x4123), file[0x123]);
    wr(0x8010, 0x5A);
    check("8010 written", rd12(0x8010), 0x5A);
    check("... seen at 4010 too", rd12(0x4010), 0x5A);
    wr(0x7000, 3);
    check("7000=3: 8000 = ROM block 3 again", rd12(0x8000), at(rom, 3, 0x8000));
    wr(0x8010, 0x11);                       // ROM: no effect
    wr(0x7000, 0x13);
    check("7000=13h: SRAM (bit 4 set)", rd12(0x8010), 0x5A);
    uint64_t w0 = sav.writes;
    out(0xA8, 0x00);
    pulse_save();
    wait_writes(w0 + 16);
    check("save: 16 blocks written", (unsigned)(sav.writes - w0), 16);
    check("... file byte 0010 = 5A", sav.data[0x10], 0x5A);
    check("... file byte 0011 kept", sav.data[0x11], file[0x11]);
    w0 = sav.writes;
    out(0xA8, 0x00);
    pulse_save(); for (int i = 0; i < 20000; i++) rd12(0x0000);
    check("save again without changes: nothing written", (unsigned)(sav.writes - w0), 0);

    printf("Cartridge SRAM: ASCII16 + 2 KB SRAM in slot 2, no save file yet\n");
    sav.grow = true;
    load_cart(2, make_img(0x20000), 13);
    mount_sav({}, 2);
    check("SRAM available", top->sav_avail, 1);
    out(0xA8, 0xAA);
    wr(0x7000, 0x10);
    check("7000=10h: 8000 reads SRAM, blank (FF)", rd12(0x8000), 0xFF);
    wr(0x8001, 0x42);
    check("8001 written", rd12(0x8001), 0x42);
    check("... mirrored every 2 KB (8801)", rd12(0x8801), 0x42);
    check("... (BFFF = 07FF)", rd12(0xBFFF), 0xFF);
    wr(0x6000, 0x10);
    check("6000=10h: 4001 reads SRAM", rd12(0x4001), 0x42);
    wr(0x4002, 0x77);
    check("... no writes in 4000-7FFF", rd12(0x4002), 0xFF);
    out(0xA8, 0x55);
    wr(0x7000, 0x10);
    check("slot 1's SRAM is separate (8010)", rd12(0x8010), 0x5A);
    out(0xA8, 0x00);
    w0 = sav.writes;
    pulse_save();
    wait_writes(w0 + 4);
    check("save: 4 blocks, file created (2 KB)", (unsigned)sav.data.size(), 0x800);
    check("... byte 0001 = 42", sav.data[1], 0x42);

    printf("Cartridge SRAM: Koei 32 KB SRAM, 256 KB ROM\n");
    load_cart(2, make_img(0x40000), 11);
    mount_sav({}, 2);
    out(0xA8, 0xAA);
    wr(0x6000, 0x22);                       // SRAM bit 20h (32 blocks), block 2
    wr(0x4000, 0x77);
    check("Koei: 4000 takes SRAM writes", rd12(0x4000), 0x77);
    wr(0x7000, 0x22);
    check("block 2 at 8000 too", rd12(0x8000), 0x77);
    wr(0x7000, 0x21);
    check("block 1 differs", rd12(0x8000), 0xFF);
    out(0xA8, 0x00);
    w0 = sav.writes;
    pulse_save();
    wait_writes(w0 + 64);
    check("save: 32 KB file", (unsigned)sav.data.size(), 0x8000);
    check("... block 2 byte 0 = 77", sav.data[0x4000], 0x77);
    out(0xA8, 0x00);
    sav.grow = false;
    top->cart1_type = 0; top->cart2_type = 0;
}

// ---- flash cartridges ----------------------------------------------------
enum { C_MFRSCC = 62, C_MANBOW = 63, C_MANBOW2 = 64, C_HAMA = 65, C_RBSC = 66, C_MFRP = 67, C_KUC = 68,
       C_REPRO1 = 69, C_REPRO2 = 70, C_YAMA = 71, C_A16X = 72, C_MATRAI = 73, C_ROMHUN = 74 };
// another mapper type for the loaded image, with a reset
static void retype(int type) {
    top->cart1_type = type;
    top->reset = 1; ticks(10);
    for (int n = 0; top->sav_busy && n < 100000000; n++) tick();
    top->reset = 0; ticks(10);
    out(0xA8, 0x55);
}
// wait until two reads of a status byte agree (toggle bit); clocks taken
static uint64_t fl_wait(uint16_t a) {
    uint64_t t0 = cycles;
    for (int n = 0; n < 4000000; n++) if (rd12(a) == rd12(a)) break;
    return cycles - t0;
}
// u1/u2: CPU addresses of the two unlock cycles
static void fl_cmd(uint16_t u1, uint16_t u2, uint8_t c) { wr(u1, 0xAA); wr(u2, 0x55); wr(u1, c); }
static void fl_prog(uint16_t u1, uint16_t u2, uint16_t a, uint8_t d) { fl_cmd(u1, u2, 0xA0); wr(a, d); fl_wait(a); }

static void test_flash() {
    printf("Flash cartridge: MegaFlashROM SCC (AM29F040B), 128 KB image\n");
    auto img = make_img(0x20000);
    img[0x12345] = 0xF0;
    sav.grow = true;
    load_cart(1, img, C_MFRSCC);
    mount_sav({}, 1);
    out(0xA8, 0x55);
    check("save file available", top->sav_avail, 1);
    check("reset: A000 = block 3", rd12(0xA000), at(img, 3, 0xA000));
    wr(0x5000, 0x1F);
    check("past the image: FF", rd12(0x4567), 0xFF);
    wr(0x5000, 0x3F);
    check("... up to the end of the chip", rd12(0x5FFF), 0xFF);
    wr(0x5000, 0x49);
    check("block 49h wraps at 64 blocks", rd12(0x4345), at(img, 9, 0x4345));
    wr(0x5000, 0);
    fl_cmd(0x4555, 0x42AA, 0x90);
    check("autoselect: AMD", rd12(0x4000), 0x01);
    check("... AM29F040B", rd12(0x4001), 0xA4);
    check("... sector not protected", rd12(0x4002), 0x00);
    wr(0x4000, 0xF0);
    check("reset command: array again", rd12(0x4001), at(img, 0, 0x4001));
    wr(0x5000, 9);                               // 12000-13FFF at 4000
    fl_cmd(0x4555, 0x42AA, 0xA0);
    wr(0x4345, 0x30);
    uint8_t s1 = rd12(0x4345), s2 = rd12(0x4345);
    check("programming: DQ7 inverted, DQ6 toggles", (s1 & 0x80) | ((s1 ^ s2) & 0x40), 0xC0);
    check_range("... takes 7 us", fl_wait(0x4345), 20, (uint64_t)(12 * US));
    check("byte programmed", rd12(0x4345), 0x30);
    check("neighbour unchanged", rd12(0x4346), at(img, 9, 0x4346));
    fl_cmd(0x4555, 0x42AA, 0xA0); wr(0x4345, 0xFF); for (int i = 0; i < 40; i++) rd12(0x4345);
    check("0 -> 1 fails: DQ5", rd12(0x4345) & 0x20, 0x20);
    wr(0x4000, 0xF0);
    check("... cell keeps 30", rd12(0x4345), 0x30);
    wr(0x4555, 0xAA); wr(0x42AA, 0x55); wr(0x4556, 0xA0); wr(0x4345, 0x00); for (int i = 0; i < 40; i++) rd12(0x4345);
    check("wrong unlock address: nothing happens", rd12(0x4345), 0x30);

    uint64_t w0 = sav.writes;
    out(0xA8, 0x00); pulse_save(); wait_writes(w0 + 0x92);
    check("save: blocks up to the changed one", (unsigned)sav.data.size(), 0x92 * 512);
    check("... the byte", sav.data[0x12345], 0x30);
    check("... image data before it", sav.data[0x100], img[0x100]);
    out(0xA8, 0x55);
    wr(0x5000, 1); fl_prog(0x4555, 0x42AA, 0x4000, 0x00);
    w0 = sav.writes;
    out(0xA8, 0x00); pulse_save(); wait_writes(w0 + 1);
    check("next save: only the changed block", (unsigned)(sav.writes - w0), 1);
    check("... the byte", sav.data[0x2000], 0x00);

    printf("Flash cartridge: sector erase\n");
    out(0xA8, 0x55);
    wr(0x5000, 9);
    uint64_t t0 = cycles;
    wr(0x4555, 0xAA); wr(0x42AA, 0x55); wr(0x4555, 0x80); wr(0x4555, 0xAA); wr(0x42AA, 0x55); wr(0x4345, 0x30);
    check("erase timer not over: DQ3 = 0", rd12(0x4345) & 0x88, 0x00);
    ticks((int)(60 * US));
    check("... then 1", rd12(0x4345) & 0x88, 0x08);
    ticks((int)(1000 * US));
    wr(0x4000, 0xB0); ticks((int)(30 * US));
    check("suspended: other sector readable", (wr(0x7000, 0), rd12(0x6100)), at(img, 0, 0x6100));
    { uint8_t a = rd12(0x4345), b = rd12(0x4345); check("... DQ2 toggles in the erased one", (a ^ b), 0x04); }
    wr(0x4000, 0x30);
    for (int n = 0; n < 4000000 && !(rd12(0x4345) & 0x80); n++) {}
    check_range("finished after 1 s (ms)", (uint64_t)((cycles - t0) / US / 1000), 1000, 1010);
    check("sector 1 is FF", rd12(0x4345), 0xFF);
    wr(0x5000, 15);
    check("... to its end", rd12(0x5FFF), 0xFF);
    wr(0x5000, 8);
    check("... from its start", rd12(0x4000), 0xFF);
    wr(0x5000, 7);
    check("sector 0 unchanged", rd12(0x5FFF), at(img, 7, 0x5FFF));
    w0 = sav.writes;
    out(0xA8, 0x00); pulse_save(); wait_writes(w0 + 128);
    check("save: the 128 blocks of the sector", (unsigned)(sav.writes - w0), 128);

    auto file = sav.data;
    load_cart(1, img, C_MFRSCC);
    mount_sav(file, 1);
    out(0xA8, 0x55);
    wr(0x5000, 9);
    check("loaded again with the file: erased byte", rd12(0x4345), 0xFF);
    wr(0x5000, 1);
    check("... programmed byte", rd12(0x4000), 0x00);
    check("... other bytes", rd12(0x4001), at(img, 1, 0x4001));
    wr(0x9000, 0x3F); wr(0x9801, 0x5A);
    check("SCC at 9800", rd12(0x9801), 0x5A);

    printf("Flash cartridge: Manbow 2 (only the last 64 KB writable)\n");
    auto im5 = make_img(0x80000);
    for (int i = 0x70000; i < 0x80000; i++) im5[i] = 0xFF;
    load_cart(1, im5, C_MANBOW2);
    mount_sav({}, 1);
    out(0xA8, 0x55);
    fl_prog(0x4555, 0x42AA, 0x4010, 0x00);
    check("sector 0 is protected", rd12(0x4010), at(im5, 0, 0x4010));
    fl_cmd(0x4555, 0x42AA, 0x90);
    check("autoselect: protected", rd12(0x4002), 0x01);
    wr(0x4000, 0xF0);
    wr(0x5000, 0x38); fl_prog(0x4555, 0x42AA, 0x4010, 0x12);
    check("last sector programmed", rd12(0x4010), 0x12);
    w0 = sav.writes;
    out(0xA8, 0x00); pulse_save(); wait_writes(w0 + 1);
    check("file holds that sector only", (unsigned)sav.data.size(), 512);
    check("... the byte", sav.data[0x10], 0x12);
    out(0x10, 7); out(0x11, 0xB8);
    check("PSG at 10h, read at 12h", in(0x12), 0xB8);
    out(0x10, 0); out(0x11, 1); out(0x10, 1); out(0x11, 0); out(0x10, 8);
    { int lo = 99999, hi = -99999;
      out(0x11, 15);
      for (int i = 0; i < 4000; i++) { ticks(1); int v = (int16_t)top->audio; if (v < lo) lo = v; if (v > hi) hi = v; }
      check_range("... and it sounds", hi - lo, 5200, 5300); out(0x11, 0); }

    printf("Flash cartridge: 8 MB chips (one image, changing the type)\n");
    sav.grow = false;
    load_cart(1, img, C_KUC);
    out(0xA8, 0x55);
    check("Konami Ultimate Collection: 4000 = block 0", rd12(0x4001), at(img, 0, 0x4001));
    wr(0x7FFE, 4);
    check("offset register 4: A000 = block 7", rd12(0xA001), at(img, 7, 0xA001));
    wr(0x7FFE, 0); wr(0x7FFF, 0xC0);
    check("2 MB bank 3: FF", rd12(0x4001), 0xFF);
    wr(0x7FFF, 0x12);                            // flash writable, banks off
    fl_cmd(0x4AAA, 0x4555, 0x90);
    check("M29W640GB: manufacturer", rd12(0x4000), 0x20);
    check("... device", rd12(0x4002), 0x7E);
    check("... odd bytes 0", rd12(0x4003), 0x00);
    check("... device byte 2", rd12(0x401C), 0x10);
    wr(0x4000, 0xF0);
    wr(0x40AA, 0x98);
    check("CFI: Q", rd12(0x4020), 'Q');
    check("... size 2^23", rd12(0x404E), 23);
    check("... 127 large sectors", rd12(0x4062), 0x7E);
    wr(0x4000, 0xF0);
    wr(0x4AAA, 0x56); wr(0xB000, 0x01 & img[0x7000]); wr(0xB001, 0); wr(0xB002, 0); wr(0xB003, 0);
    fl_wait(0xB000);
    check("quadruple byte program", rd12(0xB003) | rd12(0xB002) | rd12(0xB001), 0x00);
    check("... next byte kept", rd12(0xB004), at(img, 3, 0xB004));

    retype(C_REPRO1);
    check("Repro V1: A000 = block 3", rd12(0xB004), at(img, 3, 0xB004));
    out(0x13, 2);
    check("main block 2: FF", rd12(0x4001), 0xFF);
    out(0x13, 0);
    wr(0xBFFE, 0x20); wr(0xB000, 0x80); wr(0xB880, 0x3C);
    check("SCC+ at B800", rd12(0xB880), 0x3C);

    retype(C_REPRO2);
    wr(0x7FFE, 2); wr(0x6000, 5);
    check("Repro V2, ASCII8 mode: 6000=5", rd12(0x4001), at(img, 5, 0x4001));
    wr(0x7FFE, 3); wr(0x7000, 4);
    check("... ASCII16 mode: 7000=4", rd12(0xA001), at(img, 9, 0xA001));
    out(0x33, 1);
    check("main block 1 (1 MB): FF", rd12(0x4001), 0xFF);

    retype(C_YAMA);
    wr(0x7FFF, 0x01);
    check("Yamanooto: CFGR reads 80", rd12(0x7FFD), 0x80);
    wr(0x7FFE, 1); wr(0x5000, 2);
    check("offset 4: 5000=2 gives block 6", rd12(0x4001), at(img, 6, 0x4001));
    check("mirrored at C000", rd12(0xC001), at(img, 6, 0x4001));
    wr(0x7FFF, 0x10);
    wr(0x4AAA, 0xAA); wr(0x4555, 0x55); wr(0x8000, 0x25); wr(0x8000, 3);
    wr(0x8123, 0); wr(0x8120, 0); wr(0x8122, 0); wr(0x8121, 0); wr(0x8000, 0x29);
    check_range("S29GL064N write buffer: us", (uint64_t)(fl_wait(0x8121) / US), 60, 95);
    check("... 4 bytes", rd12(0x8120) | rd12(0x8121) | rd12(0x8122) | rd12(0x8123), 0);
    check("... next byte kept", rd12(0x8124), at(img, 2, 0x8124));
    wr(0x4AAA, 0xAA); wr(0x4555, 0x55); wr(0x8000, 0x25); wr(0x8000, 3); wr(0x8120, 0); wr(0x8140, 0);
    check("other page: abort (DQ1)", rd12(0x8000) & 0x02, 0x02);
    wr(0x8000, 0xF0);
    check("... F0 is not enough", rd12(0x8000) & 0x02, 0x02);
    fl_cmd(0x4AAA, 0x4555, 0xF0);
    check("... AA 55 F0 is", rd12(0x8000), at(img, 2, 0x8000));

    retype(C_A16X);
    check("ASCII16-X: 8000 = 16 KB block 1", rd12(0x8001), at(img, 2, 0x8001));
    check("... mirrored at 0000", rd12(0x0001), at(img, 2, 0x0001));
    wr(0x7100, 0x02);
    check("7100=2: block 102h: FF", rd12(0x8001), 0xFF);
    wr(0x7000, 0x02);
    check("7000=2", rd12(0x8001), at(img, 4, 0x8001));
    wr(0x4AAA, 0x70);
    check("S29GL064S status register", rd12(0x4000), 0x80);
    check("... one read", rd12(0x4001), at(img, 0, 0x4001));

    printf("Flash cartridge: MegaFlashROM SCC+ (M29W800DB)\n");
    load_cart(1, img, C_MFRP);
    out(0xA8, 0x55);
    auto sw = [&](uint32_t block, uint16_t a) { return img[block * 0x2000 + (((a & 0xFFF) << 1) | ((a >> 12) & 1))]; };
    check("4001 = flash address 2 (A12 is A0)", rd12(0x4001), sw(0, 0x4001));
    check("5001 = flash address 3", rd12(0x5001), sw(0, 0x5001));
    fl_cmd(0x4555, 0x5AAA, 0x90);
    check("autoselect: 5B", rd12(0x4001), 0x5B);
    wr(0x4000, 0xF0);
    wr(0x7FFF, 0x80); wr(0x6800, 6);
    check("ASCII8 mode: 6800=6", rd12(0x6001), sw(6, 0x6001));
    wr(0x7FFF, 0xC0); wr(0x7000, 3);
    check("ASCII16 mode: 7000=3", rd12(0xA001), sw(7, 0xA001));
    wr(0x7FFF, 0x40); wr(0x6000, 2);
    check("64 KB mode: 6000=2 at 4000", rd12(0x4001), img[2 * 0x4000 + 2]);
    check("... C000 mapped too (bank 7 from before)", rd12(0xC001), img[7 * 0x4000 + 2]);
    wr(0x7FFF, 0x10); wr(0xFFFF, 0x04);
    check("subslots: FFFF reads inverted", rd12(0xFFFF), 0xFB);
    check("... subslot 1 in page 1: 256 KB up: FF", rd12(0x4001), 0xFF);

    printf("Matra INK, RBSC, ROM Hunter Mk2\n");
    auto im1 = make_img(0x20000);
    for (int i = 0x10000; i < 0x20000; i++) im1[i] = 0xFF;
    load_cart(1, im1, C_MATRAI); out(0xA8, 0x55);
    check("Matra INK: C001 = image C001", rd12(0xC001), im1[0xC001]);
    fl_prog(0x4555, 0x42AA, 0x8010, 0x21);
    check("writes go 64 KB up", rd12(0x8010), im1[0x8010]);
    retype(C_MFRSCC); wr(0x5000, 12);
    check("... found there", rd12(0x4010), 0x21);
    load_cart(1, img, C_RBSC); out(0xA8, 0x55);
    fl_cmd(0x4555, 0x42AA, 0x90);
    check("RBSC: AM29F016D", rd12(0x4001), 0xAD);
    load_cart(1, make_img(0x2000), C_ROMHUN); out(0xA8, 0x55);
    check("ROM Hunter: 6001 mirrors the ROM", rd12(0x6001), img_val(1));
    wr(0x3FFF, 0x02); wr(0x4001, 0x77); wr(0x3FFF, 0x08);
    check("... RAM in 4000-7FFF", rd12(0x4001), 0x77);
    wr(0x4001, 0x11);
    check("... write-protected", rd12(0x4001), 0x77);

    load_cart(1, {}, 0);
    out(0xA8, 0x00);
    top->cart1_type = 0;
}

// ---- MegaFlashROM SCC+ SD -------------------------------------------------
enum { C_MFRSD = 75 };
// command with the dummy accesses of Nextor's driver (SD_CMD in mfrsd.asm)
static uint8_t sd_cmd(uint8_t c, uint32_t a, int* polls = nullptr) {
    rd12(0x4000);
    wr(0x4000, 0x40 | c); wr(0x4000, a >> 24); wr(0x4000, a >> 16); wr(0x4000, a >> 8); wr(0x4000, a); wr(0x4000, 0x95);
    rd12(0x4000); rd12(0x4000);
    for (int i = 0; i < 256; i++) { uint8_t r = rd12(0x4000); if (r != 0xFF) { if (polls) *polls = i; return r; } }
    return 0xFF;
}
static bool sd_token() { for (int i = 0; i < 5000; i++) if (rd12(0x4000) == 0xFE) return true; return false; }
static uint16_t crc16(const std::vector<uint8_t>& d) {
    uint16_t c = 0;
    for (uint8_t b : d) for (int i = 7; i >= 0; i--) c = (c << 1) ^ ((((c >> 15) ^ (b >> i)) & 1) ? 0x1021 : 0);
    return c;
}
static std::vector<uint8_t> sd_block(int n, uint16_t* crc = nullptr) {
    std::vector<uint8_t> v;
    for (int i = 0; i < n; i++) v.push_back(rd12(0x4000));
    uint16_t c = rd12(0x4000) << 8; c |= rd12(0x4000);
    if (crc) *crc = c;
    return v;
}
static uint8_t sd_write(uint8_t token, uint8_t seed) {    // returns the data response
    wr(0x4000, token);
    for (int i = 0; i < 512; i++) wr(0x4000, (uint8_t)(seed + i * 3));
    rd12(0x4000); rd12(0x4000); rd12(0x4000);             // CRC, CRC, the dummy of the driver
    return rd12(0x4000) & 0x1F;
}
static int sd_busy() { int n = 0; while (rd12(0x4000) == 0 && n < 100000) n++; return n; }

static void test_mfrsd() {
    printf("MegaFlashROM SCC+ SD: flash, subslots\n");
    auto img = make_img(0x720000);
    load_cart(1, img, C_MFRSD);
    out(0xA8, 0x55);                             // slot 1 in all pages
    check("subslot register reads inverted", rd12(0xFFFF), 0xFF);
    check("subslot 0: recovery ROM at 4000", rd12(0x4123), img[0x123]);
    check("... mirrored at 8000", rd12(0x8123), img[0x123]);
    wr(0xFFFF, 0x55);
    check("FFFF = 55 reads AA", rd12(0xFFFF), 0xAA);
    check("subslot 1: 4000 = flash 10000", rd12(0x4123), img[0x10123]);
    check("... A000 = bank 3", rd12(0xA123), img[0x16123]);
    wr(0x9000, 5);
    check("Konami SCC bank 5 at 8000", rd12(0x8123), img[0x1A123]);
    wr(0x7FFE, 1); wr(0x7FFD, 2);
    check("offset 102h", rd12(0x8123), img[0x10123 + (0x105 + 2) * 0x2000]);
    wr(0x7FFE, 0); wr(0x7FFD, 0);
    wr(0x7FFC, 0x13);
    check("DSK mode: bank 0 = flash 4000", rd12(0x4123), img[0x4123]);
    check("... bank 1 = flash 6000", rd12(0x6123), img[0x6123]);
    wr(0x7FFC, 0x03);
    wr(0x9000, 0x3F); wr(0x9801, 0x5A);
    check("SCC", rd12(0x9801), 0x5A);
    wr(0xBFFE, 0x20); wr(0xB000, 0x80); wr(0xB880, 0x3C);
    check("SCC-I at B800", rd12(0xB880), 0x3C);
    wr(0xBFFE, 0);
    wr(0x7FFF, 0xC0); wr(0x7000, 0xC1);
    check("ASCII16, 9-bit banks", rd12(0xA123), img[0x10123 + 0x183 * 0x2000]);
    wr(0x7FFF, 0x40); wr(0x6000, 0x05);
    check("64 KB mode", rd12(0x4123), img[0x10123 + 5 * 0x4000]);
    wr(0x7FFF, 0x80); wr(0x6000, 0); wr(0x6800, 1);
    fl_cmd(0x4AAA, 0x4555, 0x90);
    check("flash ID through subslot 1", rd12(0x4000), 0x20);
    wr(0x4000, 0xF0);
    fl_prog(0x4AAA, 0x4555, 0x4000, 0x00);
    check("programmed", rd12(0x4000), 0x00);
    wr(0x7FFC, 0x02);
    fl_cmd(0x4AAA, 0x4555, 0x90);
    check("flash writes off: no ID", rd12(0x4002), img[0x10002]);
    wr(0x7FFC, 0x03);
    wr(0xFFFF, 0x00);
    uint8_t old = rd12(0x4010);
    fl_prog(0x4AAA, 0x4555, 0x4010, 0x00);
    check("first 16 KB protected (WP#)", rd12(0x4010), old);
    wr(0x4000, 0xF0); wr(0x4000, 0xF0);
    wr(0xFFFF, 0x04); wr(0x7FFC, 0x01); wr(0xFFFF, 0x00);
    fl_prog(0x4AAA, 0x4555, 0x4010, 0x00);
    check("... writable with WP# high", rd12(0x4010), 0x00);

    printf("MegaFlashROM SCC+ SD: memory mapper\n");
    wr(0xFFFF, 0xA8);                            // pages 1-3: RAM, page 0: ROM
    for (int i = 0; i < 4; i++) out(0xFC + i, i);
    wr(0x4000, 0x11); wr(0x8000, 0x22); wr(0xC000, 0x33);
    out(0xFD, 2); check("segment 2 in page 1", rd12(0x4000), 0x22);
    out(0xFD, 3); check("segment 3", rd12(0x4000), 0x33);
    wr(0x7FFF, 0x77); wr(0xFFFF, 0xA8);
    check("FFFF does not write the RAM", rd12(0x7FFF), 0x77);
    out(0xFD, 31); wr(0x4000, 0x44); out(0xFD, 1);
    check("segment 1 kept", rd12(0x4000), 0x11);
    out(0xFD, 63); check("32 segments", rd12(0x4000), 0x44);

    printf("MegaFlashROM SCC+ SD: SD card\n");
    wr(0xFFFF, 0xFF);
    check("subslot 3: kernel at 4000", rd12(0x4123), img[0x700123]);
    check("... bank 1 at 6000", rd12(0x6123), img[0x702123]);
    wr(0x6000, 0x40);
    check("no card: FF", sd_cmd(0, 0), 0xFF);
    mmc1.data.resize(8 << 20);
    for (size_t i = 0; i < mmc1.data.size(); i++) mmc1.data[i] = (uint8_t)(i * 5 + (i >> 9) * 17 + 1);
    auto card = mmc1.data;
    mmc1.mount(); ticks(10);
    for (int i = 0; i < 10; i++) rd12(0x5000);
    check("before CMD0: no answer", sd_cmd(8, 0x1AA), 0xFF);
    int polls = 0;
    check("CMD0: idle", sd_cmd(0, 0, &polls), 0x01);
    check("... at the first poll of the driver", polls, 0);
    check("read before initialization: illegal", sd_cmd(17, 0), 0x05);
    check("CMD8", sd_cmd(8, 0x1AA), 0x01);
    rd12(0x4000); rd12(0x4000);
    check("... 2.7-3.6 V", rd12(0x4000), 0x01);
    check("... pattern", rd12(0x4000), 0xAA);
    check("CMD41 without CMD55: illegal", sd_cmd(41, 0x40000000), 0x05);
    check("CMD55", sd_cmd(55, 0), 0x01);
    check("ACMD41: ready", sd_cmd(41, 0x40000000), 0x00);
    check("CMD58", sd_cmd(58, 0), 0x00);
    check("... SDHC", rd12(0x4000), 0xC0);
    for (int i = 0; i < 3; i++) rd12(0x4000);
    uint16_t crc = 0;
    check("CMD9", sd_cmd(9, 0), 0x00);
    check("... token", sd_token(), 1);
    auto csd = sd_block(16, &crc);
    check("... 8 MB: C_SIZE", csd[7] << 16 | csd[8] << 8 | csd[9], 15);
    check("... CRC16", crc, crc16(csd));
    check("CMD10", sd_cmd(10, 0), 0x00);
    sd_token(); auto cid = sd_block(16);
    check("... product name", cid[3] == 'M' && cid[7] == 'r', 1);

    check("CMD17", sd_cmd(17, 3), 0x00);
    check("... token", sd_token(), 1);
    auto b = sd_block(512, &crc);
    check("... block 3", memcmp(b.data(), &card[3 * 512], 512), 0);
    check("... CRC16", crc, crc16(b));
    check("... then FF", rd12(0x4000), 0xFF);
    uint64_t r0 = mmc1.reads;
    check("CMD18", sd_cmd(18, 100), 0x00);
    int bad = 0;
    for (int i = 0; i < 4; i++) { if (!sd_token()) bad++; b = sd_block(512); bad += memcmp(b.data(), &card[(100 + i) * 512], 512) != 0; }
    check("... 4 blocks", bad, 0);
    check("CMD12", sd_cmd(12, 0), 0x00);
    check("... no block read too many", (unsigned)(mmc1.reads - r0), 4);
    check("CMD18 up to the end of the card", sd_cmd(18, 16383), 0x00);
    sd_token(); sd_block(512);
    { uint8_t t = 0xFF; for (int i = 0; i < 10 && t == 0xFF; i++) t = rd12(0x4000); check("... then out of range", t, 0x08); }
    sd_cmd(12, 0);
    check("CMD17 past the end: parameter error", sd_cmd(17, 16384), 0x40);

    check("CMD24", sd_cmd(24, 7), 0x00);
    rd12(0x4000);
    check("... data accepted", sd_write(0xFE, 9), 0x05);
    check_range("... busy", sd_busy(), 5, 1000);
    check("... in the image", mmc1.data[7 * 512 + 511], (uint8_t)(9 + 511 * 3));
    check("... next block kept", mmc1.data[8 * 512], card[8 * 512]);
    check("CMD25", sd_cmd(25, 20), 0x00);
    rd12(0x4000);
    bad = 0;
    for (int i = 0; i < 3; i++) { bad += sd_write(0xFC, 40 + i) != 5; sd_busy(); }
    wr(0x4000, 0xFD); rd12(0x4000); rd12(0x4000); sd_busy();
    for (int i = 0; i < 3; i++) for (int j = 0; j < 512; j++) bad += mmc1.data[(20 + i) * 512 + j] != (uint8_t)(40 + i + j * 3);
    check("... 3 blocks written", bad, 0);
    check("... block after them kept", mmc1.data[23 * 512], card[23 * 512]);
    check("read back", (sd_cmd(17, 21), sd_token(), sd_block(512)[1]), 44);

    // read stopped while the image is being read
    sd_cmd(18, 50); rd12(0x4000); rd12(0x4000); rd12(0x4000);
    sd_cmd(12, 0);
    sd_cmd(17, 60); sd_token(); b = sd_block(512);
    check("stop during a read, then another block", memcmp(b.data(), &card[60 * 512], 512), 0);

    wr(0x5800, 1);
    check("slot 2: no card", sd_cmd(0, 0), 0xFF);
    mmc2.data.assign(1 << 20, 0x99); mmc2.readonly = true; mmc2.mount(); ticks(10);
    sd_cmd(0, 0); sd_cmd(55, 0); sd_cmd(41, 0x40000000);
    check("slot 2: write-protected image", (sd_cmd(24, 0), rd12(0x4000), sd_write(0xFE, 1)), 0x0D);
    check("... unchanged", mmc2.data[0], 0x99);
    wr(0x5800, 0);
    check("slot 1 still initialized", sd_cmd(13, 0), 0x00);
    wr(0x6000, 0);
    check("kernel back at 4000", rd12(0x4123), img[0x700123]);
    mmc1.data.clear(); mmc1.mount(); ticks(10);

    load_cart(1, {}, 0);
    out(0xA8, 0x00);
    top->cart1_type = 0;
}

//----------------------------------------------------------------------------
// Save states and the save manager. The CPU registers are ours: a pattern.
//----------------------------------------------------------------------------
static void cpu_regs(uint32_t seed) {
    for (int i = 0; i < 7; i++) top->cpu_reg[i] = seed * (2 * i + 3) + i * 0x1234567;
    top->cpu_reg[6] &= 0xFFFFF & ~(1u << 18);       // 212 bits; IFF1 = 0
}
// n opcode fetches at an address, as the CPU makes them
static void fetch(uint16_t a, int n) {
    while (n--) {
        top->cpu_a = a; top->cpu_m1_n = 0; top->cpu_mreq_n = 0; top->cpu_rd_n = 0;
        ticks(12);
        bus_idle();
        ticks(12);
    }
}
// fetches until the engine is done; false: it did not finish
static bool ss_run() {
    ticks(2);
    for (int n = 0; n < 400000 && top->ss_busy; n++) {
        top->cpu_a = 0xC000; top->cpu_m1_n = 0; top->cpu_mreq_n = 0; top->cpu_rd_n = 0;
        ticks(12);
        bus_idle();
        ticks(12);
    }
    ticks(20);
    return !top->ss_busy;
}
static void ss_pulse(int what, int slot) {        // 0 save, 1 load, 2 manager
    top->ss_slot = slot;
    top->ss_save = what == 0; top->ss_load = what == 1; top->ss_mgr = what == 2;
    tick();
    top->ss_save = top->ss_load = top->ss_mgr = 0;
}
static const int SS_BYTES = 262912;
// bits that differ between two slots, but for the save counter and the VDP's
// blink, field and interrupt flags, which go on
static unsigned ss_diff(int a, int b) {
    unsigned n = 0;
    const uint64_t *p = &ddr[a * 0x10000], *q = &ddr[b * 0x10000];
    if (p[0] >> 32 != q[0] >> 32) n++;
    for (int i = 1; i < SS_BYTES / 8; i++) {
        uint64_t d = p[i] ^ q[i];
        if (!d) continue;
        for (int k = 0; k < 64; k++) if (d >> k & 1) {
            int bit = (i - 2) * 64 + k - 212 - 365;     // in the VDP's part
            if (i >= 2 && bit >= 552 && bit < 572) continue;
            if (n++ < 5) printf("    word %d bit %d differs (chip bit %d)\n", i, k, bit + 365);
        }
    }
    return n;
}
static void psg_reg(uint8_t r, uint8_t v) { out(0xA0, r); out(0xA1, v); }
static uint8_t vram_rd(uint16_t a) { vdp_reg(14, a >> 14); out(0x99, a & 0xFF); out(0x99, a >> 8 & 0x3F); vdp_settle(); return in(0x98); }
static void vram_wr(uint16_t a, uint8_t v) { vdp_reg(14, a >> 14); out(0x99, a & 0xFF); out(0x99, (a >> 8 & 0x3F) | 0x40); out(0x98, v); vdp_settle(); }
static uint8_t lib_cmd(uint8_t c, uint32_t lba) {
    out(0x41, lba); out(0x42, lba >> 8); out(0x43, lba >> 16);
    out(0x40, c);
    int n = 0;
    while (in(0x40) & 1 && n < 10000000) n++;
    return in(0x40);
}

// the machine in a state that depends on v
static void ss_machine(uint8_t v) {
    out(0xA8, 0xFF);
    wr(0xFFFF, 0xAA);                              // RAM everywhere
    out(0xFC, 3); out(0xFD, 2); out(0xFE, 1); out(0xFF, v & 7);
    for (int i = 0; i < 64; i++) wr(0xC000 + i * 0x101, i ? v + i : 0);
    wr(0xC001, 0xDD);                              // a prefix, for the capture point
    wr(0x0000, v); wr(0x4000, v + 1); wr(0x8000, v + 2);
    out(0xFC, v + 3 & 7);
    out(0xA8, 0xF4);                               // page 1: cartridge
    wr(0x5000, v & 7);
    out(0xA8, 0xD4);                               // page 2 too: the SCC
    wr(0x9000, 0x3F);
    for (int i = 0; i < 0x80; i++) wr(0x9800 + i, v + i);
    wr(0x988A, v & 15); wr(0x988F, 0x1F);
    out(0xAA, v & 0xF);                            // keyboard row
    for (int i = 0; i < 13; i++) psg_reg(i, (v + i * 3) & (i == 7 ? 0x3F : 0x0F));
    psg_reg(13, 0);
    out(0xA0, 5);                                  // the register that was chosen
    out(0xB4, 13); out(0xB5, 10);                  // RTC block 2
    out(0xB4, 3); out(0xB5, v);
    for (int i = 0; i < 24; i++) if (i != 1 && i != 9 && i != 15 && i != 16) vdp_reg(i, i == 0 ? 0x06 : (v + i) & 0x0F);
    vdp_reg(1, 0x40);
    vdp_reg(16, 3); out(0x9A, v & 0x77); out(0x9A, v & 7);
    vram_wr(0x1234, v); vram_wr(0xFEDC, v ^ 0xFF);
}
static void ss_check(const char* what, uint8_t v) {
    printf("  %s\n", what);
    check("  slot register", in(0xA8), 0xD4);
    check("  mapper page 0", in(0xFC) & 7, v + 3 & 7);
    check("  mapper page 3", in(0xFF) & 7, v & 7);
    check("  RAM", rd12(0xC000 + 63 * 0x101), (uint8_t)(v + 63));
    check("  cartridge bank", rd12(0x4005), make_img(0x20000)[(v & 7) * 0x2000 + 0x0005]);
    check("  SCC wave", rd12(0x9811), (uint8_t)(v + 0x11));
    check("  PSG register, still chosen", in(0xA2), (v + 15) & 0x0F);
    check("  keyboard row", in(0xAA) & 15, v & 15);
    check("  RTC block and memory", (out(0xB4, 13), in(0xB5) & 3), 2);
    check("  ", (out(0xB4, 3), in(0xB5) & 15), v & 15);
    check("  VRAM", vram_rd(0x1234), v);
    check("  VRAM, high", vram_rd(0xFEDC), (uint8_t)(v ^ 0xFF));
}

static void test_savestate() {
    printf("Save states\n");
    top->cart1_type = 5;
    load_cart(1, make_img(0x20000), 5);
    reset_pulse();
    ss_machine(0x35);
    cpu_regs(0x89ABCDEF);
    uint32_t regs[7];
    for (int i = 0; i < 7; i++) regs[i] = top->cpu_reg[i];

    out(0xA8, 0xD4);
    fetch(0xC001, 3);                              // DD
    ss_pulse(0, 0);
    fetch(0xC001, 30);
    check("not taken after a prefix", ddr[1] == 0 && top->ss_busy, 1);
    check("taken at a fetch", ss_run(), 1);
    check("header: words after it", ddr[0] >> 32, SS_BYTES / 4 - 2);
    check("header: change counter", (uint32_t)ddr[0], 1);
    ss_check("the machine goes on as it was", 0x35);

    ss_machine(0x35); out(0xA0, 5);
    ss_pulse(0, 0); ss_run();
    check("counter goes up for the next one", (uint32_t)ddr[0], 2);
    ss_machine(0xC2);
    cpu_regs(0x13579BDF);
    ss_pulse(1, 0);
    check("put back", ss_run(), 1);
    unsigned d = 0;
    for (int i = 0; i < 7; i++) d += ss_dir[i] != regs[i];
    check("CPU registers", d, 0);
    for (int i = 0; i < 7; i++) top->cpu_reg[i] = regs[i];
    ss_pulse(0, 1); ss_run();                      // everything, bit by bit
    check("a state of what came back is the same", ss_diff(0, 1), 0);
    ss_check("the machine as it was", 0x35);

    ss_machine(0x5A);
    ss_pulse(1, 3); ss_run();
    ss_check("an empty slot changes nothing", 0x5A);

    top->cpu_halt_n = 0;
    ss_pulse(0, 2); ss_run();
    top->cpu_halt_n = 1;
    ss_pulse(1, 2); ss_run();
    check("in HALT: PC on the HALT again", ss_dir[2] & 0xFFFF, (regs[2] & 0xFFFF) - 1);
    ddr[0x20001] = 0;

    vdp_reg(1, 0x60); wait_int(1000000);
    top->cpu_reg[6] |= 1u << 18;
    uint32_t count = (uint32_t)ddr[0x20000];
    ss_pulse(0, 2);
    fetch(0xC000, 30);
    check("not taken when an interrupt comes", top->ss_busy && (uint32_t)ddr[0x20000] == count && ddr[0x20001] == 0, 1);
    top->cpu_reg[6] &= ~(1u << 18);
    check("... and after it", ss_run(), 1);
    vdp_reg(1, 0x40); in(0x99);

    printf("Save manager\n");
    check("no ports 40h outside the manager", in(0x40), 0xFF);
    ss_machine(0x35); out(0xA0, 5);
    ss_pulse(2, 0);
    check("opens", ss_run() && top->mgr, 1);
    check("its program at 0000", rd12(0x0000), 0xF3);
    check("BIOS at 4000", rd12(0x4123), rom_byte(0x0123));
    check("status: no library", in(0x40), 0x00);
    check("reading without one: error", lib_cmd(1, 0), 0x04);
    lib.data.assign(600 * 512, 0);
    lib.readonly = false;
    lib.mount(); ticks(10);
    check("mounted", in(0x40) & 2, 2);
    check("size", in(0x46) | in(0x47) << 8 | in(0x48) << 16, 600);
    out(0x45, 0);
    for (int i = 0; i < 512; i++) out(0x44, i * 3 + (i >> 8));
    check("write a sector", lib_cmd(2, 7), 0x02);
    d = 0;
    for (int i = 0; i < 600 * 512; i++) d += lib.data[i] != (i / 512 == 7 ? (uint8_t)(i % 512 * 3 + (i % 512 >> 8)) : 0);
    check("... only that one", d, 0);
    lib.data[9 * 512] = 0x12; lib.data[9 * 512 + 511] = 0x34;
    check("read a sector", lib_cmd(1, 9), 0x02);
    out(0x45, 0);
    d = in(0x44);
    for (int i = 1; i < 511; i++) in(0x44);
    check("... first and last byte", d << 8 | in(0x44), 0x1234);
    check("past the end: error", lib_cmd(3, 87), 0x06);
    out(0x41, 32); out(0x42, 0); out(0x43, 0); out(0x40, 3);
    ticks(5000);
    ss_pulse(1, 0);                                // Restore state in the OSD
    check("store a state", lib_cmd(0, 32), 0x02);
    check("... a restore meanwhile is ignored", top->mgr, 1);
    check("... as it is in DDR3", memcmp(&lib.data[32 * 512], &ddr[0x40000], SS_BYTES), 0);
    std::fill(ddr.begin() + 0x40000, ddr.end(), 0);
    check("fetch it", lib_cmd(4, 32), 0x02);
    check("... the same", memcmp(&lib.data[32 * 512], &ddr[0x40000], SS_BYTES), 0);
    lib.readonly = true; lib.mount(); ticks(10);
    check("read-only: no writing", lib_cmd(2, 7), 0x0E);
    out(0x40, 5);
    check("leaves", ss_run() && !top->mgr, 1);
    ss_check("the machine as it was", 0x35);

    ss_pulse(2, 0); ss_run();
    check("open again", top->mgr, 1);
    reset_pulse();
    check("a reset leaves it", top->mgr, 0);
    check("... BIOS at 0000", rd(0x0000), rom_byte(0x0000));
    check("no DDR3 access outside the slots", ddr_bad, 0);
    lib.data.clear(); lib.mount(); ticks(10);
    load_cart(1, {}, 0);
    top->cart1_type = 0;
    reset_pulse();
}

int main(int argc, char** argv) {
    sav.clear_shared = lib.clear_shared = mmc1.clear_shared = mmc2.clear_shared = false;
    Verilated::commandArgs(argc, argv);
    top = new Vnms8245_core;

    bus_idle();
    top->cpu_halt_n = 1;
    top->joy1_n = 0x3F;
    top->joy2_n = 0x3F;
    top->cas_in = 0;
    top->ps2_key = 0;
    top->sdram_init = 1;
    ticks(4);
    top->sdram_init = 0;

    // Load a recognisable 64 KB system ROM image while in reset
    top->reset = 1;
    top->rom_dl = 1;                  // into SDRAM, with the download handshake
    for (uint32_t i = 0; i < 0x10000; i++) {
        top->rom_wr = 1; top->rom_addr = i; top->rom_data = rom_byte(i);
        tick();
        top->rom_wr = 0;
        tick();
        while (top->cart_dl_wait) tick();
    }
    top->rom_dl = 0;
    ticks(10);
    top->reset = 0;
    ticks(10);

    if (argc > 1 && !strcmp(argv[1], "ss")) {      // only the save states
        test_savestate();
        printf("\n%s: %d failure(s)\n", failures ? "FAILED" : "PASSED", failures);
        return failures ? 1 : 0;
    }

    printf("Slot 0: BIOS\n");
    check("0000 = ROM[0000]", rd(0x0000), rom_byte(0x0000));
    check("7FFF = ROM[7FFF]", rd(0x7FFF), rom_byte(0x7FFF));
    check("8000 unmapped in slot 0", rd(0x8000), 0xFF);

    printf("Slot 3: secondary slot register\n");
    out(0xA8, 0xFF);                       // all pages slot 3
    wr(0xFFFF, 0xAA);                      // all pages 3-2 (RAM)
    check("FFFF reads back inverted", rd(0xFFFF), 0x55);
    check("A8 reads back", in(0xA8), 0xFF);

    printf("Slot 3-2: 128 KB memory mapper\n");
    wr(0x4000, 0x12);
    out(0xFD, 0x05);
    check("segment 5 power-on pattern at 0000", rd(0x4000), 0x00);
    check("segment 5 power-on pattern at 0001", rd(0x4001), 0xFF);
    check("segment 5 power-on pattern at 0100", rd(0x4100), 0xFF);
    wr(0x4000, 0x34);
    out(0xFD, 0x02);
    check("segment 2 keeps its data", rd(0x4000), 0x12);
    check("mapper read-back sets unused bits", in(0xFD), 0xFA);
    out(0xFD, 0x0D);                       // 13 & 7 = 5
    check("mapper wraps at 128 KB", rd(0x4000), 0x34);

    printf("Slot 3-0: sub ROM\n");
    wr(0xFFFF, 0xA8);                      // page 0 -> 3-0, others 3-2
    check("0000 = ROM[8000]", rd(0x0000), rom_byte(0x8000));
    check("3FFF = ROM[BFFF]", rd(0x3FFF), rom_byte(0xBFFF));

    printf("Slot 3-3: disk ROM and WD2793 registers\n");
    wr(0xFFFF, 0xAC);                      // page 1 -> 3-3
    check("4000 = ROM[C000]", rd(0x4000), rom_byte(0xC000));
    check("7FF7 = ROM[FFF7]", rd(0x7FF7), rom_byte(0xFFF7));
    check("7FF8: busy with the reset Restore (READY tied high: bit 7 = 0)", rd(0x7FF8), 0x01);
    check("7FFF: no INTRQ, no DRQ", rd(0x7FFF), 0xFF);
    wr(0x7FF8, 0xD0);                      // force interrupt
    check("7FF8 after force interrupt", rd(0x7FF8), 0x00);
    check("7FFF: D0 gives no INTRQ", rd(0x7FFF), 0xFF);
    wr(0x7FF8, 0xD8);                      // immediate interrupt
    check("7FFF: INTRQ after D8", rd(0x7FFF), 0xBF);
    rd(0x7FF8);
    check("7FFF: D8 INTRQ survives a status read", rd(0x7FFF), 0xBF);
    wr(0x7FF8, 0xD0);
    check("7FFF: D0 clears it", rd(0x7FFF), 0xFF);
    check("7FFD: drive register", rd(0x7FFD), 0x04);
    wr(0xFFFF, 0xAA);

    printf("PSG\n");
    {   // the mixer must not overflow: tone and noise off = the channel level
        auto psg_w = [](int r, int v) { out(0xA0, r); out(0xA1, v); };
        psg_w(7, 0xBF); psg_w(8, 0); psg_w(9, 0); psg_w(10, 0); ticks(50);
        int silent = (int16_t)top->audio;
        psg_w(8, 15); ticks(50);
        check("PSG: one channel at full volume", (int16_t)top->audio - silent, 4095 * 41 / 32);
        psg_w(9, 15); ticks(50);
        check("PSG: two channels at full volume", (int16_t)top->audio - silent, 2 * 4095 * 41 / 32);
        psg_w(10, 15); ticks(50);
        check("PSG: three channels at full volume", (int16_t)top->audio - silent, 3 * 4095 * 41 / 32);
        psg_w(8, 0); psg_w(9, 0); psg_w(10, 0);
    }
    out(0xA0, 7); out(0xA1, 0xB8);
    out(0xA0, 7);
    check("R7 read back", in(0xA2), 0xB8);
    out(0xA0, 14);
    check("R14 = joystick/cassette inputs", in(0xA2), 0xFF);
    top->joy1_n = 0x3E;                    // port 1 up
    ticks(2);
    check("R14 joystick 1 up", in(0xA2), 0xFE);
    out(0xA0, 15); out(0xA1, 0x40);        // select joystick port 2
    out(0xA0, 14);
    check("R14 joystick port 2 selected (cassette input idle = 1)", in(0xA2), 0xFF);
    {
        auto psg_w = [](int r, int v) { out(0xA0, r); out(0xA1, v); };
        auto psg_r = [](int r) { out(0xA0, r); return in(0xA2); };
        psg_w(1, 0xFF);
        check("YM2149 reads back all 8 bits", psg_r(1), 0xFF);
        psg_w(1, 0x00);
        psg_w(7, 0x7F);
        check("R7 direction bits: A input, B output", psg_r(7), 0xBF);
        int16_t base = (int16_t)top->audio;
        psg_w(8, 15); ticks(4);
        check("A: tone/noise off, volume 15 = full scale 4095 x 41/32", (int16_t)top->audio - base, 5246);
        psg_w(8, 1); ticks(4);
        check("A: volume 1 = level 3 (1.5 dB steps)", (int16_t)top->audio - base, 32 * 41 / 32);
        // tone period 4: the output toggles every 4 steps = 64 CPU clocks = 384 clocks
        psg_w(8, 15); psg_w(0, 4); psg_w(7, 0xBE);
        int last = (int16_t)top->audio, t = 0, edges = 0, first = 0, period = 0;
        for (int i = 0; i < 3000 && edges < 3; i++) {
            tick(); t++;
            int v = (int16_t)top->audio;
            if (v != last) { if (edges == 1) first = t; if (edges == 2) period = t - first; edges++; last = v; }
        }
        check("tone period 4 = 384 clocks per half wave", period, 384);
        // envelope /|___ (shape 0Dh: attack, hold at the top), period 1:
        // one level per step, from 0 to 31
        psg_w(7, 0xBF); psg_w(11, 1); psg_w(12, 0); psg_w(8, 0x10); psg_w(13, 0x0D);
        int lv0 = (int16_t)top->audio - base;
        ticks(96 * 16 * 6);
        check("envelope 0Dh starts at level 0 (or 1 after one step)", lv0 <= 23 * 41 / 32, 1);
        check("... and holds at the top", (int16_t)top->audio - base, 5246);
        psg_w(13, 0x00);
        ticks(40 * 16 * 6);
        check("envelope 00h decays to 0 and holds", (int16_t)top->audio - base, 0);
        psg_w(8, 0); psg_w(0, 0); psg_w(11, 0); psg_w(7, 0xB8);
    }

    printf("Keyboard\n");
    out(0xAA, 0x52);                       // row 2
    check("row 2 idle", in(0xA9), 0xFF);
    press_key(0x1C, false, true);          // A
    check("row 2 with A pressed", in(0xA9), 0xBF);
    press_key(0x1C, false, false);
    check("row 2 after release", in(0xA9), 0xFF);
    // ghosting: A (2/6) and I (3/6) share column 6, so C (3/0) also shows in row 2
    press_key(0x1C, false, true); press_key(0x43, false, true); press_key(0x21, false, true);
    check("ghosting: row 2 reads A + ghost of C", in(0xA9), 0xBE);
    out(0xAA, 0x53);
    check("... row 3 reads I + C", in(0xA9), 0xBE);
    press_key(0x21, false, false);
    out(0xAA, 0x52);
    check("... C released: ghost gone", in(0xA9), 0xBF);
    press_key(0x1C, false, false); press_key(0x43, false, false);
    // SHIFT/GRAPH/CODE are not ghosted into other rows: F1 (6/5) and 5 (0/5)
    // connect rows 0 and 6, then SHIFT (6/0) and 1 (0/1)
    press_key(0x05, false, true); press_key(0x2E, false, true);
    press_key(0x12, false, true); press_key(0x16, false, true);
    out(0xAA, 0x50);
    check("SHIFT not ghosted into row 0", in(0xA9), 0xDD);
    out(0xAA, 0x56);
    check("row 6 gets the ghost of 1", in(0xA9), 0xDC);
    press_key(0x05, false, false); press_key(0x2E, false, false);
    press_key(0x12, false, false); press_key(0x16, false, false);
    out(0xAA, 0x52);
    int16_t click0 = (int16_t)top->audio;
    out(0xAB, 0x0F);                       // set bit 7 of port C (key click)
    ticks(4);
    check("key click level (openMSX: 0.4845 x 8192)", (int16_t)top->audio - click0, 3969);
    check("PPI bit set/reset", in(0xAA), 0xD2);

    printf("Mouse on port 1\n");
    {
        top->mouse_port = 1;
        auto psg_w = [](int r, int v) { out(0xA0, r); out(0xA1, v); };
        auto port_a = []() { out(0xA0, 14); return in(0xA2) & 0x3F; };
        static int tg = 0;
        auto move = [](int dx, int dy, int btn) {
            tg ^= 1;
            top->ps2_mouse = (tg << 24) | ((dy & 0xFF) << 16) | ((dx & 0xFF) << 8)
                           | (((dy >> 8) & 1) << 5) | (((dx >> 8) & 1) << 4) | btn;
            ticks(4);
        };
        move(5, 3, 0); move(0, 0, 0);          // 5 right, 3 up
        psg_w(15, 0x00);                       // strobe low first
        ticks(CLK_HZ / 500);                      // > 1.5 ms: sequence restarts
        int n[4];
        psg_w(15, 0x10); n[0] = port_a();      // latch, X high
        psg_w(15, 0x00); n[1] = port_a();      // X low
        psg_w(15, 0x10); n[2] = port_a();      // Y high
        psg_w(15, 0x00); n[3] = port_a();      // Y low
        check("X = -5 (right is negative): high nibble", n[0] & 0x0F, 0x0F);
        check("... low nibble", n[1] & 0x0F, 0x0B);
        check("Y = +3 (up is positive)", ((n[2] & 0x0F) << 4) | (n[3] & 0x0F), 0x03);
        check("buttons released", n[0] & 0x30, 0x30);
        psg_w(15, 0x10); int z0 = port_a();    // second sequence: zeros
        psg_w(15, 0x00); int z1 = port_a();
        check("second sequence reads 0", ((z0 & 0x0F) << 4) | (z1 & 0x0F), 0);
        move(-200, 0, 1);                      // 200 left, left button
        ticks(CLK_HZ / 500);
        psg_w(15, 0x10); n[0] = port_a();
        psg_w(15, 0x00); n[1] = port_a();
        check("200 left is clamped to +127", ((n[0] & 0x0F) << 4) | (n[1] & 0x0F), 0x7F);
        check("left button = trigger A low", n[0] & 0x30, 0x20);
        psg_w(15, 0x10); psg_w(15, 0x00);
        ticks(CLK_HZ / 500);
        psg_w(15, 0x10); n[0] = port_a();
        psg_w(15, 0x00); n[1] = port_a();
        check("the remaining 73 comes next", ((n[0] & 0x0F) << 4) | (n[1] & 0x0F), 73);
        top->mouse_port = 0;
        top->joy1_n = 0x3F;
        psg_w(15, 0x00);
        check("mouse off: joystick port idle", port_a(), 0x3F);
        move(0, 0, 0);
    }

    printf("RTC\n");
    // MiSTer clock: Wed 16 Dec 2026, 23:59:58
    top->rtc[0] = 0x16235958; top->rtc[1] = 0x00032612; top->rtc[2] = 1;
    ticks(4);
    auto rtc_rd = [](int r) { out(0xB4, r); return in(0xB5) & 0x0F; };
    auto rtc_wr = [](int r, int v) { out(0xB4, r); out(0xB5, v); };
    rtc_wr(13, 0x08);                      // timer on, block 0
    check("seconds 58",      rtc_rd(1) * 10 + rtc_rd(0), 58);
    check("minutes 59",      rtc_rd(3) * 10 + rtc_rd(2), 59);
    check("hours 23 (24-hour mode)", rtc_rd(5) * 10 + rtc_rd(4), 23);
    check("day of week 3",   rtc_rd(6), 3);
    check("date 16",         rtc_rd(8) * 10 + rtc_rd(7), 16);
    check("month 12",        rtc_rd(10) * 10 + rtc_rd(9), 12);
    check("year 46 (1980 + 46)", rtc_rd(12) * 10 + rtc_rd(11), 46);
    rtc_wr(13, 0x09);                      // block 1
    check("leap year counter 2", rtc_rd(11), 2);
    rtc_wr(10, 0);                         // 12-hour mode: the registers are reread, 23 = 20 + 3 PM
    rtc_wr(13, 0x08);
    check("12-hour mode: 23 reads as 3 PM (20 + 3)", rtc_rd(5) * 10 + rtc_rd(4), 23);
    rtc_wr(13, 0x09);
    rtc_wr(10, 1);                         // back to 24 hours: "23" is now 23 h (openMSX regs2Time)
    rtc_wr(13, 0x08);
    check("... and back in 24-hour mode 23", rtc_rd(5) * 10 + rtc_rd(4), 23);
    rtc_wr(5, 2); rtc_wr(4, 3);            // 23 h again
    rtc_wr(14, 0x01);                      // test: seconds at 16384 Hz
    ticks(1311 * 3);
    rtc_wr(14, 0x00);
    check("test mode: next day 00:00", rtc_rd(5) * 10 + rtc_rd(4) + rtc_rd(3) * 10 + rtc_rd(2), 0);
    check("... date 17", rtc_rd(8) * 10 + rtc_rd(7), 17);
    check("... day of week 4", rtc_rd(6), 4);
    rtc_wr(8, 3); rtc_wr(7, 1);            // 31 December
    rtc_wr(14, 0x04);                      // test: days at 16384 Hz
    ticks(1311);
    rtc_wr(14, 0x00);
    check("new year: month 1", rtc_rd(10) * 10 + rtc_rd(9), 1);
    check("... year 47", rtc_rd(12) * 10 + rtc_rd(11), 47);
    rtc_wr(13, 0x09);
    check("... leap year counter 3", rtc_rd(11), 3);
    rtc_wr(0, 0x0F);                       // block 1 reg 0 does not exist
    check("block 1 reg 0 reads 0", rtc_rd(0), 0);
    rtc_wr(13, 0x08);
    rtc_wr(1, 0x07); rtc_wr(0, 0x09);      // 79 seconds -> carries a minute
    check("79 s carries into the minutes", rtc_rd(1) * 10 + rtc_rd(0), 19);
    out(0xB4, 13); out(0xB5, 0x02);        // block 2
    out(0xB4, 0);  out(0xB5, 0x0A);
    out(0xB4, 13); out(0xB5, 0x00);        // block 0
    out(0xB4, 0);  out(0xB5, 0x03);
    check("block 0 reg 0", in(0xB5), 0xF3);
    out(0xB4, 13); out(0xB5, 0x02);
    out(0xB4, 0);
    check("block 2 reg 0", in(0xB5), 0xFA);

    printf("VDP\n");
    auto vram_rd = [](uint8_t hi, uint8_t lo) {     // set read address, return byte
        out(0x99, lo); out(0x99, hi & 0x3F);
        vdp_settle();
        uint8_t v = in(0x98);
        vdp_settle();
        return v;
    };
    out(0x99, 0x00); out(0x99, 0x40);      // write address 0000
    out(0x98, 0x11); out(0x98, 0x22);
    check("VRAM 0000", vram_rd(0x00, 0x00), 0x11);
    check("VRAM 0001 (auto increment)", in(0x98), 0x22);

    // TMS modes (G1 after reset): the pointer wraps at 16 KB, R#14 unchanged
    out(0x99, 0xFF); out(0x99, 0x7F);      // write address 3FFF
    out(0x98, 0x33); out(0x98, 0x44);
    check("G1: 3FFF written", vram_rd(0x3F, 0xFF), 0x33);
    check("G1: pointer wrapped to 0000", vram_rd(0x00, 0x00), 0x44);

    // MSX2 modes (G4): the pointer carries into R#14
    vdp_reg(0, 0x06);
    out(0x99, 0xFF); out(0x99, 0x7F);
    out(0x98, 0x55); out(0x98, 0x66);
    vdp_reg(14, 0x01);
    check("G4: carry into R#14, 4000 written", vram_rd(0x00, 0x00), 0x66);
    out(0x9D, 0x00); out(0x9D, 0x00);      // mirrored control port
    vdp_settle();
    check("VRAM 4000 via mirror 9C/9D", in(0x9C), 0x66);
    vdp_settle();

    // G4 is not planar, G7 is: logical 0001 is physical 10000
    vdp_reg(14, 0x00);
    vdp_reg(0, 0x0E);                      // G7
    out(0x99, 0x01); out(0x99, 0x40);
    out(0x98, 0x77);
    vdp_reg(0, 0x06);                      // back to G4 (linear)
    vdp_reg(14, 0x04);
    check("G7 interleave: logical 00001 -> physical 10000", vram_rd(0x00, 0x00), 0x77);
    vdp_reg(14, 0x00);

    // A second request while the first still waits for its slot is lost
    out(0x99, 0x00); out(0x99, 0x48);      // write address 0800
    cycle_write_fast(0x98, 0xAA);
    cycle_write_fast(0x98, 0xBB);
    check("too fast: first write done", vram_rd(0x08, 0x00), 0xAA);
    check("too fast: second write lost", vram_rd(0x08, 0x01), 0x00);
    vdp_reg(0, 0x00);

    vdp_reg(15, 1);
    check("S#1 ID = V9938", in(0x99) & 0x3E, 0x00);
    vdp_reg(15, 2);
    check("S#2 TR, CE clear after reset", in(0x99) & 0x81, 0x00);
    vdp_reg(15, 0);

    printf("VDP command engine (G4, display off)\n");
    {
        vdp_reg(0, 0x06); vdp_reg(1, 0x00); vdp_reg(8, 0x02);   // G4, screen off, sprites off
        vdp_reg(14, 0x00);
        auto cmd = [](int sx, int sy, int dx, int dy, int nx, int ny, uint8_t col, uint8_t arg, uint8_t op) {
            uint16_t v[] = { (uint16_t)sx, (uint16_t)sy, (uint16_t)dx, (uint16_t)dy, (uint16_t)nx, (uint16_t)ny };
            for (int i = 0; i < 6; i++) { vdp_reg(32 + 2 * i, v[i] & 0xFF); vdp_reg(33 + 2 * i, v[i] >> 8); }
            vdp_reg(44, col); vdp_reg(45, arg); vdp_reg(46, op);
        };
        auto s2 = []() { vdp_reg(15, 2); uint8_t v = in(0x99); vdp_reg(15, 0); return v; };
        auto wait_ce = [&]() {
            uint64_t t0 = cycles;
            for (int i = 0; i < 20000; i++) if (!(s2() & 1)) return cycles - t0;
            return (uint64_t)0;
        };
        auto wait_tr = [&]() { for (int i = 0; i < 2000; i++) if (s2() & 0x80) return true; return false; };
        auto sreg = [](int r) { vdp_reg(15, r); uint8_t v = in(0x99); vdp_reg(15, 0); return v; };
        auto rd = [&](uint32_t a) { vdp_reg(14, a >> 14); uint8_t v = vram_rd((a >> 8) & 0x3F, a & 0xFF); vdp_reg(14, 0); return v; };

        cmd(0, 0, 10, 5, 20, 3, 0xAB, 0x00, 0xC0);                      // HMMV
        check("HMMV: CE set while running", s2() & 1, 1);
        wait_ce();
        check("HMMV: first byte", rd(5 * 128 + 5), 0xAB);
        check("HMMV: last byte of a line", rd(5 * 128 + 14), 0xAB);
        check("HMMV: right of the area", rd(5 * 128 + 15), 0x00);
        check("HMMV: last line", rd(7 * 128 + 5), 0xAB);
        check("HMMV: below the area", rd(8 * 128 + 5), 0x00);

        cmd(0, 0, 11, 5, 1, 1, 0x0F, 0x00, 0x83);                        // LMMV XOR
        wait_ce();
        check("LMMV XOR on an odd pixel", rd(5 * 128 + 5), 0xA4);
        cmd(0, 0, 10, 5, 1, 1, 0x00, 0x00, 0x88);                        // LMMV TIMP colour 0
        wait_ce();
        check("LMMV TIMP with colour 0 writes nothing", rd(5 * 128 + 5), 0xA4);

        cmd(10, 5, 40, 20, 2, 1, 0, 0x00, 0x90);                         // LMMM
        wait_ce();
        check("LMMM", rd(20 * 128 + 20), 0xA4);
        cmd(11, 5, 40, 21, 1, 1, 0, 0x00, 0x90);
        wait_ce();
        check("LMMM odd -> even pixel", rd(21 * 128 + 20), 0x40);

        cmd(0, 0, 0, 100, 7, 3, 0x05, 0x00, 0x70);                       // LINE
        wait_ce();
        check("LINE (0,100)-(1,100)", rd(100 * 128 + 0), 0x55);
        check("LINE nothing at (2,100)", rd(100 * 128 + 1), 0x00);
        check("LINE (2,101)-(3,101)", rd(101 * 128 + 1), 0x55);
        check("LINE (6,103)-(7,103)", rd(103 * 128 + 3), 0x55);
        check("LINE stops after NX+1 pixels", rd(103 * 128 + 4), 0x00);

        sreg(9);                                                         // clear BD
        cmd(0, 5, 0, 0, 0, 0, 0x0A, 0x00, 0x60);                         // SRCH colour A
        wait_ce();
        check("SRCH found: BD", s2() & 0x10, 0x10);
        check("SRCH found: S#8", sreg(8), 10);
        check("SRCH found: S#9", sreg(9), 0xFE);
        cmd(0, 5, 0, 0, 0, 0, 0x07, 0x00, 0x60);                         // SRCH colour 7
        wait_ce();
        check("SRCH not found: BD clear", s2() & 0x10, 0x00);
        check("SRCH not found: S#8 (X = 256)", sreg(8), 0x00);
        check("SRCH not found: S#9", sreg(9), 0xFF);

        cmd(11, 5, 0, 0, 0, 0, 0x00, 0x00, 0x40);                        // POINT
        wait_ce();
        check("POINT -> S#7", sreg(7), 0x04);

        cmd(0, 0, 3, 200, 0, 0, 0x09, 0x00, 0x50);                       // PSET
        wait_ce();
        check("PSET", rd(200 * 128 + 1), 0x09);

        cmd(0, 0, 0, 210, 4, 1, 0x12, 0x00, 0xF0);                       // HMMC, first byte in R#44
        check("HMMC: TR for the next byte", wait_tr(), 1);
        vdp_reg(44, 0x34);
        check("HMMC: done after 2 bytes", wait_ce() != 0, 1);
        check("HMMC byte 1", rd(210 * 128 + 0), 0x12);
        check("HMMC byte 2", rd(210 * 128 + 1), 0x34);

        cmd(0, 0, 0, 211, 2, 1, 0x07, 0x00, 0xB0);                       // LMMC
        check("LMMC: TR for the next pixel", wait_tr(), 1);
        vdp_reg(44, 0x08);
        check("LMMC: done after 2 pixels", wait_ce() != 0, 1);
        check("LMMC", rd(211 * 128 + 0), 0x78);

        cmd(0, 211, 0, 0, 2, 1, 0x00, 0x00, 0xA0);                       // LMCM
        check("LMCM: TR for pixel 1", wait_tr(), 1);
        check("LMCM pixel 1", sreg(7), 0x07);
        check("LMCM: TR for pixel 2", wait_tr(), 1);
        check("LMCM pixel 2", sreg(7), 0x08);
        check("LMCM: done", s2() & 1, 0);

        cmd(0, 0, 200, 5, 0, 0, 0x0C, 0x00, 0x50);                       // PSET (200,5)
        wait_ce();
        cmd(0, 5, 190, 300, 0, 1, 0x00, 0x00, 0xE0);                     // YMMM line 5 -> 300 from x=190
        wait_ce();
        check("YMMM copies right part of the line", rd(300 * 128 + 100), 0xC0);
        check("YMMM leaves the left part", rd(300 * 128 + 94), 0x00);

        // Timing: HMMV with the screen off takes the first slot >= 46 memory
        // cycles after the previous write, 104 at the end of a line
        cmd(0, 0, 0, 400, 256, 4, 0x11, 0x00, 0xC0);                     // 128 bytes x 4 lines
        uint64_t t = wait_ce();
        printf("  HMMV 128x4 bytes took %llu clocks (%.1f per byte)\n", (unsigned long long)t, t / 512.0);
        check("HMMV 128x4 timing plausible", t > 512 * 46 && t < 512 * 60, 1);
        check("HMMV big fill", rd(403 * 128 + 127), 0x11);

        // Same with the display on: sprites off (tight slots, padding) and
        // sprites on (every step one cycle longer)
        vdp_reg(1, 0x40);
        for (int spr = 0; spr < 2; spr++) {
            vdp_reg(8, spr ? 0x00 : 0x02);
            cmd(0, 0, 0, 400, 256, 8, 0x22, 0x00, 0xC0);                 // HMMV
            uint64_t th = wait_ce();
            cmd(0, 400, 0, 600, 128, 8, 0x00, 0x00, 0x90);               // LMMM
            uint64_t tl = wait_ce();
            cmd(0, 600, 0, 700, 256, 8, 0x00, 0x00, 0xD0);               // HMMM
            uint64_t tm = wait_ce();
            printf("  display on, sprites %s: HMMV %.1f, LMMM %.1f, HMMM %.1f clocks per byte/pixel\n",
                   spr ? "on " : "off", th / 1024.0, tl / 1024.0, tm / 1024.0);
            check(spr ? "copy chain, sprites on" : "copy chain, sprites off", rd(707 * 128 + 63), 0x22);
        }
        vdp_reg(1, 0x00); vdp_reg(8, 0x02);

        printf("VDP sprites (G4, sprite mode 2)\n");
        {
            auto vwr = [&](uint32_t a, std::vector<uint8_t> d) {
                vdp_reg(14, a >> 14);
                out(0x99, a & 0xFF); out(0x99, 0x40 | ((a >> 8) & 0x3F));
                for (auto b : d) { out(0x98, b); ticks(60); }
                vdp_reg(14, 0);
            };
            auto wait_frames = [&](int n) { int f = frames_done + n; while (frames_done < f) tick(); };
            vdp_reg(1, 0x00);
            cmd(0, 0, 0, 0, 256, 256, 0x00, 0x00, 0xC0);                 // clear page 0
            wait_ce();
            vdp_reg(0, 0x06); vdp_reg(2, 0x1F); vdp_reg(5, 0xEF); vdp_reg(11, 0x00);
            vdp_reg(6, 0x0F); vdp_reg(7, 0x04); vdp_reg(9, 0x00); vdp_reg(23, 0x00);
            vdp_reg(8, 0x00);                                              // sprites on, TP=0
            vwr(0x0000, {0xF0});                                           // marker: colour 15 at (0,0)
            vwr(0x7800, std::vector<uint8_t>(32, 0xFF));                   // pattern 0: solid 16x16
            vwr(0x7400, std::vector<uint8_t>(16, 0x08));                   // sprite 0 colour 8
            vwr(0x7410, std::vector<uint8_t>(16, 0x0A));                   // sprite 1 colour 10
            vwr(0x7600, {49, 100, 0, 0, 49, 108, 0, 0, 216, 0, 0, 0});    // two sprites, then end
            vdp_reg(1, 0x42);                                              // display on, 16x16
            wait_frames(1); sreg(0); sreg(5);                              // clear earlier flags
            wait_frames(2);
            save_ppm("../frames/test_sprites.ppm");

            int x0 = -1, y0 = -1;                                          // find the marker
            for (int y = 0; y < FH && x0 < 0; y++)
                for (int x = 0; x < FW; x++) if (px(x, y) == rgb9(0777)) { x0 = x; y0 = y; break; }
            check("sprites: found display origin", x0 >= 0, 1);
            auto at = [&](int xs, int line) { return px(x0 + 2 * xs, y0 + line); };
            check("sprite 0 colour at (100,50)", at(100, 50) == rgb9(0711), 1);
            check("sprite 0 over sprite 1 at (110,50)", at(110, 50) == rgb9(0711), 1);
            check("sprite 1 colour at (118,50)", at(118, 50) == rgb9(0616), 1);
            check("backdrop right of sprite 1", at(124, 50) == rgb9(0171), 1);
            check("backdrop left of sprite 0", at(99, 50) == rgb9(0171), 1);
            check("Y=49 is not shown on line 49", at(100, 49) == rgb9(0171), 1);
            check("16 lines: line 65 shown", at(100, 65) == rgb9(0711), 1);
            check("16 lines: line 66 not", at(100, 66) == rgb9(0171), 1);

            uint8_t s0 = sreg(0);
            check("S#0: collision, last sprite 2", s0 & 0x7F, 0x22);
            check("S#3: collision X = 108 + 12", sreg(3), 120);
            check("S#5: collision Y = 49 + 8", sreg(5), 57);
            check("S#5 read cleared the coordinates", sreg(3), 0);

            // CC: sprite 1 ORs its colour into sprite 0 and does not collide
            vwr(0x7410, std::vector<uint8_t>(16, 0x42));
            wait_frames(1); sreg(0); wait_frames(2);
            check("CC: overlap = 8 | 2", at(110, 50) == rgb9(0616), 1);
            check("CC: own pixels colour 2", at(118, 50) == rgb9(0116), 1);
            check("CC: no collision", sreg(0) & 0x20, 0x00);

            // Nine sprites on a line: the 9th is not shown, S#0 = 5S | 8
            std::vector<uint8_t> sat;
            for (int i = 0; i < 9; i++) { sat.insert(sat.end(), {99, (uint8_t)(i * 20), 0, 0}); }
            sat.insert(sat.end(), {216, 0, 0, 0});
            vwr(0x7600, sat);
            std::vector<uint8_t> cols(16 * 9, 0x03);
            vwr(0x7400, cols);
            wait_frames(2);
            while (!(s2() & 0x40)) tick();                                 // in the vertical blank
            sreg(0);                                                       // F clear
            wait_frames(1);
            check("S#0: 9th sprite flag and number", sreg(0) & 0x5F, 0x48);
            check("8th sprite shown", at(140, 100) == rgb9(0337), 1);
            check("9th sprite not shown", at(160, 100) == rgb9(0171), 1);

            printf("VDP sprites (G1, sprite mode 1)\n");
            vdp_reg(1, 0x00);
            vdp_reg(0, 0x00); vdp_reg(2, 0x06); vdp_reg(3, 0x80); vdp_reg(10, 0x00);
            vdp_reg(4, 0x00); vdp_reg(5, 0x36); vdp_reg(11, 0x00); vdp_reg(6, 0x07);
            vwr(0x2000, {0xF0});                                           // chars 0-7: fg 15
            vwr(0x3800, std::vector<uint8_t>(8, 0xFF));                    // pattern 0: solid 8x8
            vwr(0x1B00, {59, 50, 0, 6,  119, 0, 0, 3,  119, 20, 0, 3,  119, 40, 0, 3,
                         119, 60, 0, 3,  119, 80, 0, 3,  208});
            vdp_reg(1, 0x41);                                              // display on, 8x8 magnified
            wait_frames(1); sreg(0);
            wait_frames(2);
            x0 = -1;
            for (int y = 0; y < FH && x0 < 0; y++)
                for (int x = 0; x < FW; x++) if (px(x, y) == rgb9(0777)) { x0 = x; y0 = y; break; }
            save_ppm("../frames/test_sprites_m1.ppm");
            check("mode 1: found display origin", x0 >= 0, 1);
            check("mode 1: magnified sprite (50,60)", at(50, 60) == rgb9(0511), 1);
            check("mode 1: magnified sprite (65,75)", at(65, 75) == rgb9(0511), 1);
            check("mode 1: right of it (66,61)", at(66, 61) == rgb9(0171), 1);
            check("mode 1: below it (50,77)", at(50, 77) == rgb9(0171), 1);
            check("mode 1: 4th sprite on line 120 shown", at(60, 121) == rgb9(0337), 1);
            check("mode 1: 5th sprite not shown", at(80, 121) == rgb9(0171), 1);
            while (!(s2() & 0x40)) tick();
            sreg(0);
            wait_frames(1);
            check("S#0: 5th sprite flag and number", sreg(0) & 0x5F, 0x45);

            printf("VDP fast blink (R#1 bit 2)\n");
            vdp_reg(1, 0x00); vdp_reg(0, 0x06); vdp_reg(8, 0x02);
            cmd(0, 0, 0, 0, 256, 212, 0x33, 0x00, 0xC0);   wait_ce();      // page 0: colour 3
            cmd(0, 0, 0, 256, 256, 212, 0x55, 0x00, 0xC0); wait_ce();      // page 1: colour 5
            vdp_reg(2, 0x3F);                                              // show page 1 (blinks with 0)
            vdp_reg(13, 0x11);                                             // 10 lines each
            vdp_reg(1, 0x44);                                              // display on, fast blink
            wait_frames(2);
            save_ppm("../frames/test_fastblink.ppm");
            {
                // Find the display area via the left edge colour, then look
                // at the run lengths of the page shown per line
                int yy = -1, xx = -1;
                for (int y = 0; y < FH && yy < 0; y++)
                    for (int x = 0; x < FW; x++)
                        if (px(x, y) == rgb9(0337) || px(x, y) == rgb9(0272)) { yy = y; xx = x; break; }
                std::vector<int> runs;
                uint32_t last = px(xx + 10, yy); int run = 0;
                for (int l = 0; l < 150; l++) {
                    uint32_t c = px(xx + 10, yy + l);
                    if (c == last) run++; else { runs.push_back(run); run = 1; last = c; }
                }
                bool ok = runs.size() >= 5;
                for (size_t i = 1; i < runs.size(); i++) ok = ok && runs[i] == 10;
                printf("  page runs:"); for (int r : runs) printf(" %d", r); printf("\n");
                check("fast blink alternates pages every 10 lines", ok, 1);
                check("fast blink shows both pages", px(xx + 10, yy) != rgb9(0171), 1);
            }
            vdp_reg(13, 0x00); vdp_reg(2, 0x1F);

            vdp_reg(1, 0x00); vdp_reg(8, 0x02);
        }

        // Commands do nothing outside the bitmap modes on a V9938
        vdp_reg(0, 0x00);
        cmd(0, 0, 0, 0, 2, 1, 0x55, 0x00, 0xC0);
        check("no command in G1", s2() & 1, 0);
        vdp_reg(8, 0x00);
    }

    printf("VDP frame timing and interrupts\n");
    vdp_reg(1, 0x60);                      // display on, IE0
    vdp_reg(9, 0x00);                      // NTSC, 192 lines
    sync_int();                            // sync to the vertical interrupt
    check("INT released by S#0 read", top->cpu_int_n, 1);
    uint64_t ntsc = wait_int(1000000); in(0x99);
    check_range("NTSC frame = 262 x 1368 clocks", ntsc, 262 * 1368 - 200, 262 * 1368 + 200);
    vdp_reg(9, 0x02);                      // PAL
    sync_int();
    uint64_t pal = wait_int(1000000); in(0x99);
    check_range("PAL frame = 313 x 1368 clocks", pal, 313 * 1368 - 200, 313 * 1368 + 200);
    vdp_reg(1, 0x40);                      // IE0 off
    vdp_reg(0, 0x10);                      // IE1 on
    vdp_reg(19, 100);                      // line interrupt at line 100
    vdp_reg(15, 1);
    sync_int();
    uint64_t lint = wait_int(1000000); in(0x99);
    check_range("line interrupt once per PAL frame", lint, 313 * 1368 - 200, 313 * 1368 + 200);
    vdp_reg(0, 0x00);
    vdp_reg(15, 0);

    printf("M1 wait state\n");
    while (!top->cpu_ce_p) tick();
    tick();
    top->cpu_a = 0x0000; top->cpu_m1_n = 0; top->cpu_mreq_n = 0; top->cpu_rd_n = 0;
    int low = 0;
    for (int i = 0; i < 24; i++) { tick(); if (!top->cpu_wait_n) low++; }
    bus_idle();
    ticks(12);
    check("WAIT low for one CPU clock (6 clocks)", low, 6);

    test_fdc();
    test_cart();
    test_mappers();
    test_sram();
    test_flash();
    test_mfrsd();
    test_savestate();

    printf("SDRAM chip model\n");
    check("no SDRAM protocol errors", (unsigned)sdr.errors, 0);
    printf("\n%s: %d failure(s)\n", failures ? "FAILED" : "PASSED", failures);
    delete top;
    return failures ? 1 : 0;
}
