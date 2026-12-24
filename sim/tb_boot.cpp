// Full-system simulation: boots the real NMS 8245 system ROM on A-Z80 and
// writes the video output as PNG files.
//
//   ./obj_boot/Vsim_system --rom ../roms/NMS8245SystemROM1.08.bin \
//       [--frames 300] [--every 25] [--out frames] [--trace bus.log] [--type "text"]
//
// --frames  number of video frames to run
// --every   save every Nth frame (the last frame is always saved)
// --out     output directory for frame_NNNN.png
// --trace   log every opcode fetch (M1) and I/O cycle to a file
// --marks   log the writes to I/O port 2Eh (test cartridge markers) to a file
// --psg     write the PSG channel levels at each generator step (3 x uint16,
//           little endian), the register writes (FFFFh, register + 256 x
//           clocks since the step, value) and the markers (FFFEh, value, 0)
//           from reset to marker FFh
// --type    type this text on the keyboard once BASIC is up (\n = RETURN,
//           \p = pause 2 s, e.g. while the disk is busy: keys typed during
//           disk access are lost, as on the real machine)
// --type-at frame at which typing starts (default 640; without a disk BASIC
//           is up at frame 592, the disk ROM waits for its timeout)
// --disk    .dsk image in drive A (inserted before reset)
// --disk-out write the image back here at the end (writes are kept in memory)
// --sd1, --sd2  SD card images of a MegaFlashROM SCC+ SD (cartridge type 75)
// --sd1-out write the image of card 1 back here at the end
// --cart1, --cart2  ROM image in cartridge slot 1 / 2 (loaded into SDRAM)
// --cas     .CAS image in the cassette player (loaded before reset)
// --ss-save, --ss-load  frame at which a save state is taken / put back
//           (may be given more than once; slot --ss-slot, default 0)
// --ss-mgr  frame at which the save manager is opened
// --lib     save library image (block device of the save manager), --lib-out
//           writes it back at the end
// --type    also: \e ESC, \u / \d cursor up / down
// --ss-in   a .ss file in slot 0 at power-up (as MiSTer loads it)
// --ss-out  write slot 0 to this .ss file at the end (as MiSTer saves it)
// --cart1-type, --cart2-type  mapper: 0 auto (default), 1 plain, 2 ASCII8,
//           3 ASCII16, 4 Konami, 5 Konami SCC, 6 generic 8 KB, 7 Sound
//           Cartridge (SCC+, needs no image); all codes: the T_* list in
//           rtl/cart/cart_slot.sv (the OSD order)

#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>
#include <sys/stat.h>
#include <zlib.h>
#include "Vsim_system.h"
#include "verilated.h"
#include "sd_image.h"
#include "sdram_model.h"

static Vsim_system* top;
static uint64_t cycles = 0;
static SdramModel<Vsim_system> sdr;

// ---------------------------------------------------------------------------
// PNG writer (zlib only)
// ---------------------------------------------------------------------------
static void put32(std::vector<uint8_t>& v, uint32_t x) {
    v.push_back(x >> 24); v.push_back(x >> 16); v.push_back(x >> 8); v.push_back(x);
}

static void chunk(FILE* f, const char* type, const std::vector<uint8_t>& data) {
    std::vector<uint8_t> buf;
    put32(buf, data.size());
    buf.insert(buf.end(), type, type + 4);
    buf.insert(buf.end(), data.begin(), data.end());
    uint32_t crc = crc32(0, buf.data() + 4, buf.size() - 4);
    put32(buf, crc);
    fwrite(buf.data(), 1, buf.size(), f);
}

static bool write_png(const char* path, int w, int h, const std::vector<uint8_t>& rgb) {
    FILE* f = fopen(path, "wb");
    if (!f) return false;
    static const uint8_t sig[8] = {137, 80, 78, 71, 13, 10, 26, 10};
    fwrite(sig, 1, 8, f);
    std::vector<uint8_t> ihdr;
    put32(ihdr, w); put32(ihdr, h);
    ihdr.insert(ihdr.end(), {8, 2, 0, 0, 0});
    chunk(f, "IHDR", ihdr);
    std::vector<uint8_t> raw;
    for (int y = 0; y < h; y++) {
        raw.push_back(0);
        raw.insert(raw.end(), rgb.begin() + y * w * 3, rgb.begin() + (y + 1) * w * 3);
    }
    uLongf len = compressBound(raw.size());
    std::vector<uint8_t> z(len);
    compress2(z.data(), &len, raw.data(), raw.size(), 6);
    z.resize(len);
    chunk(f, "IDAT", z);
    chunk(f, "IEND", {});
    fclose(f);
    return true;
}

// ---------------------------------------------------------------------------
// Simulation
// ---------------------------------------------------------------------------
// DDR3 (MiSTer's Avalon port, 64-bit words): the four save state slots,
// with a busy signal now and then and a read latency
static const uint32_t DDR_BASE = 0x07C00000, DDR_WORDS = 5 * 0x10000;   // slot 4: the save manager's staging area
static std::vector<uint64_t> ddr(DDR_WORDS, 0);
static int ddr_lat = 0;
static uint64_t ddr_q = 0;
static uint32_t ddr_rng = 1;
static uint64_t ddr_writes = 0, ddr_reads = 0;
static void ddr_step() {
    top->ddr_dout_ready = 0;
    if (ddr_lat && --ddr_lat == 0) { top->ddr_dout = ddr_q; top->ddr_dout_ready = 1; }
    ddr_rng = ddr_rng * 1103515245u + 12345u;
    bool busy = ((ddr_rng >> 16) & 3) == 0;
    top->ddr_busy = busy;
    if (busy || !(top->ddr_we || top->ddr_rd)) return;
    uint32_t w = top->ddr_addr - DDR_BASE;
    if (w >= DDR_WORDS) { fprintf(stderr, "DDR access outside the slots: %08X\n", top->ddr_addr); exit(1); }
    if (top->ddr_we) { ddr[w] = top->ddr_din; ddr_writes++; }
    else { ddr_q = ddr[w]; ddr_lat = 4; ddr_reads++; }
}

static void tick() {
    top->clk = 0; top->eval();
    top->clk = 1; top->eval();
    sdr.step(top);
    ddr_step();
    cycles++;
}

// cartridge download like hps_io (machine in reset)
static bool load_cart(int slot, const std::string& path, int type) {
    FILE* f = fopen(path.c_str(), "rb");
    if (!f) { perror(path.c_str()); return false; }
    std::vector<uint8_t> v;
    int c;
    while ((c = fgetc(f)) != EOF && v.size() < (8u << 20)) v.push_back((uint8_t)c);
    fclose(f);
    if (slot == 1) top->cart1_type = type; else if (slot == 2) top->cart2_type = type;
    top->cart_dl = 1; top->cart_dl_slot = slot - 1;
    for (int i = 0; i < 4; i++) tick();
    for (uint32_t i = 0; i < v.size(); i++) {
        top->cart_dl_addr = i; top->cart_dl_data = v[i]; top->cart_dl_wr = 1;
        tick();
        top->cart_dl_wr = 0;
        tick();
        while (top->cart_dl_wait) tick();
    }
    for (int i = 0; i < 4; i++) tick();
    top->cart_dl = 0;
    printf("%s %d: %s, %zu bytes\n", slot == 3 ? "cassette" : "cartridge", slot, path.c_str(), v.size());
    return true;
}

// PS/2 set 2 codes for typing
static bool ps2_for(char c, uint8_t& code, bool& shift) {
    static const char* lower = "abcdefghijklmnopqrstuvwxyz0123456789 \n-=;',./";
    static const uint8_t codes[] = {
        0x1C,0x32,0x21,0x23,0x24,0x2B,0x34,0x33,0x43,0x3B,0x42,0x4B,0x3A,0x31,0x44,0x4D,
        0x15,0x2D,0x1B,0x2C,0x3C,0x2A,0x1D,0x22,0x35,0x1A,
        0x45,0x16,0x1E,0x26,0x25,0x2E,0x36,0x3D,0x3E,0x46,
        0x29,0x5A,0x4E,0x55,0x4C,0x52,0x41,0x49,0x4A };
    static const char* shifted = "!@#$%^&*()_+:\"<>?";
    static const char* base    = "1234567890-=;',./";
    shift = false;
    char lc = c;
    if (c >= 'A' && c <= 'Z') { lc = c - 'A' + 'a'; shift = true; }
    const char* s = strchr(shifted, c);
    if (s) { lc = base[s - shifted]; shift = true; }
    const char* p = strchr(lower, lc);
    if (!p || !lc) return false;
    code = codes[p - lower];
    return true;
}

struct KeyEvent { uint64_t at; uint16_t code; bool pressed; };

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);

    std::string rom_path, out_dir = "frames", trace_path, marks_path, psg_path, type_text;
    int type_at = 640;
    std::string sd1_path, sd2_path, sd1_out, disk_path, disk_out, cart_path[2], cas_path;
    int cart_type[2] = {0, 0};
    int frames = 300, every = 25;
    std::vector<std::pair<int, int>> ss_events;           // frame, 0 save 1 load 2 manager
    std::string lib_path, lib_out;
    int ss_slot = 0;
    std::string ss_in, ss_out;
    long settle = 0;
    for (int i = 1; i < argc; i++) {
        std::string a = argv[i];
        auto next = [&]() { return i + 1 < argc ? std::string(argv[++i]) : std::string(); };
        if (a == "--rom") rom_path = next();
        else if (a == "--frames") frames = atoi(next().c_str());
        else if (a == "--every") every = atoi(next().c_str());
        else if (a == "--out") out_dir = next();
        else if (a == "--trace") trace_path = next();
        else if (a == "--marks") marks_path = next();
        else if (a == "--psg") psg_path = next();
        else if (a == "--type") {
            std::string t = next();
            for (size_t i = 0; i < t.size(); i++) {   // \n in the argument means RETURN
                if (t[i] == '\\' && i + 1 < t.size() && t[i + 1] == 'n') { type_text += '\n'; i++; }
                else if (t[i] == '\\' && i + 1 < t.size() && t[i + 1] == 'p') { type_text += '\x01'; i++; }
                else if (t[i] == '\\' && i + 1 < t.size() && t[i + 1] == 'e') { type_text += '\x1b'; i++; }
                else if (t[i] == '\\' && i + 1 < t.size() && t[i + 1] == 'u') { type_text += '\x02'; i++; }
                else if (t[i] == '\\' && i + 1 < t.size() && t[i + 1] == 'd') { type_text += '\x03'; i++; }
                else type_text += t[i];
            }
        }
        else if (a == "--type-at") type_at = atoi(next().c_str());
        else if (a == "--disk") disk_path = next();
        else if (a == "--disk-out") disk_out = next();
        else if (a == "--cart1") cart_path[0] = next();
        else if (a == "--cart2") cart_path[1] = next();
        else if (a == "--cart1-type") cart_type[0] = atoi(next().c_str());
        else if (a == "--sd1") sd1_path = next();
        else if (a == "--sd2") sd2_path = next();
        else if (a == "--sd1-out") sd1_out = next();
        else if (a == "--cas") cas_path = next();
        else if (a == "--cart2-type") cart_type[1] = atoi(next().c_str());
        else if (a == "--ss-save") ss_events.push_back({atoi(next().c_str()), false});
        else if (a == "--ss-load") ss_events.push_back({atoi(next().c_str()), true});
        else if (a == "--ss-slot") ss_slot = atoi(next().c_str());
        else if (a == "--ss-in") ss_in = next();
        else if (a == "--ss-mgr") ss_events.push_back({atoi(next().c_str()), 2});
        else if (a == "--lib") lib_path = next();
        else if (a == "--lib-out") lib_out = next();
        else if (a == "--ss-out") ss_out = next();
        else if (a == "--settle") settle = atol(next().c_str());   // extra clocks in reset after the ROM load
    }
    if (rom_path.empty()) { fprintf(stderr, "usage: %s --rom <64 KB system ROM> [options]\n", argv[0]); return 2; }

    std::vector<uint8_t> rom(65536, 0xFF);
    FILE* rf = fopen(rom_path.c_str(), "rb");
    if (!rf) { perror(rom_path.c_str()); return 2; }
    size_t n = fread(rom.data(), 1, rom.size(), rf);
    fclose(rf);
    if (n != 65536) { fprintf(stderr, "%s: expected 65536 bytes, got %zu\n", rom_path.c_str(), n); return 2; }
    mkdir(out_dir.c_str(), 0755);
    FILE* trace = trace_path.empty() ? nullptr : fopen(trace_path.c_str(), "w");
    FILE* marks = marks_path.empty() ? nullptr : fopen(marks_path.c_str(), "w");
    FILE* psg = psg_path.empty() ? nullptr : fopen(psg_path.c_str(), "wb");
    bool psg_on = psg != nullptr;
    unsigned psg_phase = 0;                             // clocks since the last step

    top = new Vsim_system;
    top->ps2_key = 0;
    // MiSTer clock: Wed 16 Dec 2026, 23:30:00 (sent once at power-up)
    top->rtc[0] = 0x16233000; top->rtc[1] = 0x00032612; top->rtc[2] = 0;
    if (!ss_in.empty()) {
        FILE* f = fopen(ss_in.c_str(), "rb");
        if (!f) { perror(ss_in.c_str()); return 2; }
        size_t got = fread(ddr.data(), 1, 0x80000, f);
        fclose(f);
        printf("save state %s: %zu bytes in slot 0\n", ss_in.c_str(), got);
    }
    top->ss_slot = ss_slot;
    top->reset = 1;
    top->sdram_init = 1;
    for (int i = 0; i < 4; i++) tick();
    top->sdram_init = 0;
    SdImage<Vsim_system> sd;
    if (!disk_path.empty()) {
        if (!sd.load(disk_path)) { perror(disk_path.c_str()); return 2; }
        sd.mount();
    }
    SdImage<Vsim_system, Mmc1Port> mmc1;
    SdImage<Vsim_system, Mmc2Port> mmc2;
    mmc1.clear_shared = mmc2.clear_shared = false;
    if (!sd1_path.empty() && !mmc1.load(sd1_path)) { perror(sd1_path.c_str()); return 2; }
    if (!sd2_path.empty() && !mmc2.load(sd2_path)) { perror(sd2_path.c_str()); return 2; }
    // the system ROM goes to SDRAM like an hps_io download: one byte, then wait
    top->rom_dl = 1;
    for (uint32_t i = 0; i < 65536; i++) {
        top->rom_wr = 1; top->rom_addr = i; top->rom_data = rom[i];
        tick();
        top->rom_wr = 0;
        tick();
        while (top->cart_dl_wait) tick();
    }
    top->rom_dl = 0;
    for (long i = 0; i < settle; i++) tick();
    for (int s = 0; s < 2; s++) {
        if (!cart_path[s].empty() && !load_cart(s + 1, cart_path[s], cart_type[s])) return 2;
        if (cart_path[s].empty()) {                     // a type without an image (7: Sound Cartridge)
            if (s == 0) top->cart1_type = cart_type[s]; else top->cart2_type = cart_type[s];
        }
    }
    if (!cas_path.empty() && !load_cart(3, cas_path, 0)) return 2;
    for (int i = 0; i < 200; i++) tick();
    while (top->sav_busy) tick();                       // a flash chip is filled
    if (!sd1_path.empty()) { mmc1.mount(); for (int i = 0; i < 10; i++) { tick(); mmc1.step(top); } }
    if (!sd2_path.empty()) { mmc2.mount(); for (int i = 0; i < 10; i++) { tick(); mmc2.step(top); } }
    top->rtc[2] = 1;
    top->reset = 0;

    const int W = 640, H = 320;
    std::vector<uint8_t> fb(W * H * 3, 0);
    int x = 0, y = 0, frame = 0;
    bool old_hblank = true, old_vs = false;
    bool old_m1 = true, old_iorq = true, old_clk = false, old_mreq = true;
    int first_m1_clocks = -1, m1_clocks = 0;
    bool measuring = false;
    bool io_pending = false;
    uint64_t io_at = 0;

    std::vector<KeyEvent> keys;
    size_t key_idx = 0;
    bool typing_scheduled = false;
    uint16_t last_pc = 0;

    bool old_led = false;
    bool old_ss_busy = false, old_mgr = false;
    SdImage<Vsim_system, LibPort> lib;
    lib.clear_shared = false;
    if (!lib_path.empty()) {
        if (!lib.load(lib_path)) { perror(lib_path.c_str()); return 2; }
        lib.mount();
        for (int i = 0; i < 10; i++) { tick(); lib.step(top); }
    }
    uint64_t ss_start = 0;
    while (frame < frames) {
        tick();
        top->ss_save = 0; top->ss_load = 0; top->ss_mgr = 0;
        if (top->mgr != old_mgr) {
            old_mgr = top->mgr;
            printf("frame %4d  manager mode %s\n", frame, old_mgr ? "on" : "off");
        }
        if (top->ss_busy != old_ss_busy) {
            old_ss_busy = top->ss_busy;
            if (old_ss_busy) ss_start = cycles;
            else printf("frame %4d  save state done in %.1f ms (DDR: %llu writes, %llu reads)\n", frame,
                        (cycles - ss_start) * 1000.0 / CLK_HZ, (unsigned long long)ddr_writes, (unsigned long long)ddr_reads);
        }
        sd.step(top);
        if (!sd1_path.empty()) mmc1.step(top);
        if (!sd2_path.empty()) mmc2.step(top);
        if (!lib_path.empty()) lib.step(top);          // after sd: it clears the shared sd_buff_wr
        if (psg && psg_on && top->dbg_psg_step) {
            uint16_t v[3] = { top->dbg_psg_a, top->dbg_psg_b, top->dbg_psg_c };
            fwrite(v, 2, 3, psg);
            psg_phase = 0;
        }
        if (psg && psg_on && top->dbg_psg_wr) {         // a write: FFFFh, register + 256 * phase, value
            uint16_t v[3] = { 0xFFFF, (uint16_t)(top->dbg_psg_reg | psg_phase << 8), top->dbg_psg_val };
            fwrite(v, 2, 3, psg);
        }
        psg_phase++;
        if (top->fdd_led != old_led) {
            old_led = top->fdd_led;
            printf("%8.3f s  drive A motor %s\n", cycles / (double)CLK_HZ, old_led ? "on" : "off");
        }
        static bool old_cas = false;
        if (top->cas_active != old_cas) {
            old_cas = top->cas_active;
            printf("%8.3f s  tape %s\n", cycles / (double)CLK_HZ, old_cas ? "moving" : "stopped");
        }

        // CPU bus trace
        bool m1 = top->dbg_m1_n, iorq = top->dbg_iorq_n, cclk = top->cpu_clk_o, mreq = top->dbg_mreq_n;
        if (old_mreq && !mreq && !m1) {   // opcode fetch: MREQ falls while M1 is low
            last_pc = top->dbg_a;
            if (trace) fprintf(trace, "%llu M1 %04X\n", (unsigned long long)cycles, top->dbg_a);
            if (first_m1_clocks < 0 && !measuring) { measuring = true; m1_clocks = 1; }
        }
        if (measuring && cclk && !old_clk) {
            if (!m1) m1_clocks++;
            else { first_m1_clocks = m1_clocks; measuring = false; }
        }
        if (marks && old_iorq && !iorq && m1 && !top->dbg_wr_n && (top->dbg_a & 0xFF) == 0x2E) {
            fprintf(marks, "%llu %02X\n", (unsigned long long)cycles, top->dbg_d);
            fflush(marks);
            if (psg && psg_on) {                // a marker: FFFEh, value, 0
                uint16_t v[3] = { 0xFFFE, top->dbg_d, 0 };
                fwrite(v, 2, 3, psg);
                psg_on = top->dbg_d != 0xFF;
            }
        }
        if (trace && old_iorq && !iorq && m1) {
            io_pending = true; io_at = cycles;
        }
        // log I/O with its data a few clocks into the cycle (data is valid by then)
        if (trace && io_pending && cycles - io_at == 6) {
            io_pending = false;
            fprintf(trace, "%llu IO %s %02X %02X\n", (unsigned long long)io_at, !top->dbg_wr_n ? "W" : "R",
                    top->dbg_a & 0xFF, top->dbg_d);
        }
        old_m1 = m1; old_iorq = iorq; old_clk = cclk; old_mreq = mreq;

        // keyboard
        if (key_idx < keys.size() && cycles >= keys[key_idx].at) {
            static bool toggle = false;
            toggle = !toggle;
            top->ps2_key = (toggle << 10) | (keys[key_idx].pressed << 9) | keys[key_idx].code;
            key_idx++;
        }

        // video capture
        if (top->ce_pix) {
            if (!top->hblank && !top->vblank && x < W && y < H) {
                uint8_t* p = &fb[(y * W + x) * 3];
                p[0] = top->r; p[1] = top->g; p[2] = top->b;
            }
            if (!top->hblank) x++;
        }
        if (top->hblank && !old_hblank) {
            if (x > 0 && !top->vblank) y++;
            x = 0;
        }
        old_hblank = top->hblank;

        if (top->vs && !old_vs) {
            frame++;
            if (frame % every == 0 || frame == frames) {
                char path[512];
                snprintf(path, sizeof(path), "%s/frame_%04d.png", out_dir.c_str(), frame);
                write_png(path, W, H, fb);
                printf("frame %4d  t=%6.2fs  PC=%04X  clock %llu  -> %s\n", frame, cycles / (double)CLK_HZ, last_pc,
                       (unsigned long long)cycles, path);
                fflush(stdout);
            }
            y = 0;
            std::fill(fb.begin(), fb.end(), 0);

            for (auto& e : ss_events) if (e.first == frame) {
                if (e.second == 2) { top->ss_mgr = 1; printf("frame %4d  open the save manager\n", frame); continue; }
                if (e.second) top->ss_load = 1; else top->ss_save = 1;
                printf("frame %4d  %s slot %d\n", frame, e.second ? "put back the state of" : "take a state into", ss_slot);
            }

            // schedule typing once BASIC is up
            if (!type_text.empty() && !typing_scheduled && frame == type_at) {
                typing_scheduled = true;
                uint64_t t = cycles;
                const uint64_t gap = CLK_HZ / 25;     // 40 ms per event (2 keyboard scans)
                for (char c : type_text) {
                    if (c == '\x01') { t += 2 * (uint64_t)CLK_HZ; continue; }   // \p: pause 2 s
                    if (c == '\x1b' || c == '\x02' || c == '\x03') {       // ESC, cursor up / down
                        uint16_t k = c == '\x1b' ? 0x76 : c == '\x02' ? 0x175 : 0x172;
                        keys.push_back({t += gap, k, true});
                        keys.push_back({t += gap, k, false});
                        continue;
                    }
                    uint8_t code; bool shift;
                    if (!ps2_for(c, code, shift)) continue;
                    if (shift) keys.push_back({t += gap, 0x12, true});
                    keys.push_back({t += gap, code, true});
                    keys.push_back({t += gap, code, false});
                    if (shift) keys.push_back({t += gap, 0x12, false});
                }
            }
        }
        old_vs = top->vs;
    }

    printf("first M1 cycle: M1 low for %d CPU clocks (T1..T2 = 2, with one wait state = 3)\n", first_m1_clocks);
    printf("simulated %.2f s (%llu clocks)\n", cycles / (double)CLK_HZ, (unsigned long long)cycles);
    if (!disk_path.empty())
        printf("disk: %llu track reads, %llu sector writes\n", (unsigned long long)sd.reads, (unsigned long long)sd.writes);
    if (sdr.errors) printf("SDRAM: %llu protocol errors\n", (unsigned long long)sdr.errors);
    if (!sd1_path.empty())
        printf("SD card 1: %llu sector reads, %llu writes\n", (unsigned long long)mmc1.reads, (unsigned long long)mmc1.writes);
    if (!sd1_out.empty() && !mmc1.save(sd1_out)) perror(sd1_out.c_str());
    if (!disk_out.empty() && !sd.save(disk_out)) perror(disk_out.c_str());
    if (!lib_out.empty()) {
        if (!lib.save(lib_out)) perror(lib_out.c_str());
        else printf("save library: %llu sector reads, %llu writes, written to %s\n",
                    (unsigned long long)lib.reads, (unsigned long long)lib.writes, lib_out.c_str());
    }
    if (!ss_out.empty()) {
        uint32_t size = ddr[0] >> 32;
        FILE* f = fopen(ss_out.c_str(), "wb");
        if (!f) perror(ss_out.c_str());
        else {
            fwrite(ddr.data(), 1, (size + 2) * 4, f);
            fclose(f);
            printf("save state: %u bytes to %s\n", (size + 2) * 4, ss_out.c_str());
        }
    }
    if (trace) fclose(trace);
    if (marks) fclose(marks);
    if (psg) fclose(psg);
    delete top;
    return 0;
}
