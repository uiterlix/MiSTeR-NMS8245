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
#include "Vnms8245_core.h"
#include "verilated.h"

static Vnms8245_core* top;
static uint64_t cycles = 0;
static int failures = 0;

static void tick() {
    top->clk = 0; top->eval();
    top->clk = 1; top->eval();
    cycles++;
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
    ticks(8);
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

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    top = new Vnms8245_core;

    bus_idle();
    top->joy1_n = 0x3F;
    top->joy2_n = 0x3F;
    top->cas_in = 0;
    top->ps2_key = 0;

    // Load a recognisable 64 KB system ROM image while in reset
    top->reset = 1;
    for (uint32_t i = 0; i < 0x10000; i++) {
        top->rom_wr = 1; top->rom_addr = i; top->rom_data = rom_byte(i);
        tick();
    }
    top->rom_wr = 0;
    ticks(10);
    top->reset = 0;
    ticks(10);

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
    check("7FF8 status: not ready", rd(0x7FF8), 0x80);
    check("7FFF: no INTRQ, no DRQ", rd(0x7FFF), 0xFF);
    wr(0x7FF8, 0x00);                      // RESTORE
    check("7FFF: INTRQ after command", rd(0x7FFF), 0xBF);
    check("7FF8 status after RESTORE", rd(0x7FF8), 0x84);
    check("7FFF: INTRQ cleared by status read", rd(0x7FFF), 0xFF);
    wr(0xFFFF, 0xAA);

    printf("PSG\n");
    out(0xA0, 7); out(0xA1, 0xB8);
    out(0xA0, 7);
    check("R7 read back", in(0xA2), 0xB8);
    out(0xA0, 14);
    check("R14 = joystick/cassette inputs", in(0xA2), 0x7F);
    top->joy1_n = 0x3E;                    // port 1 up
    ticks(2);
    check("R14 joystick 1 up", in(0xA2), 0x7E);
    out(0xA0, 15); out(0xA1, 0x40);        // select joystick port 2
    out(0xA0, 14);
    check("R14 joystick port 2 selected", in(0xA2), 0x7F);

    printf("Keyboard\n");
    out(0xAA, 0x52);                       // row 2
    check("row 2 idle", in(0xA9), 0xFF);
    press_key(0x1C, false, true);          // A
    check("row 2 with A pressed", in(0xA9), 0xBF);
    press_key(0x1C, false, false);
    check("row 2 after release", in(0xA9), 0xFF);
    out(0xAB, 0x0F);                       // set bit 7 of port C (key click)
    check("PPI bit set/reset", in(0xAA), 0xD2);

    printf("RTC\n");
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
    check("S#2 TR set, CE clear", in(0x99) & 0x81, 0x80);
    vdp_reg(15, 0);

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

    printf("\n%s: %d failure(s)\n", failures ? "FAILED" : "PASSED", failures);
    delete top;
    return failures ? 1 : 0;
}
