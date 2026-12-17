// SDRAM chip model for the simulations (32 MB, 4 banks, 8192 rows, 512
// columns, CAS latency 2). step() is called once per clock after the rising
// edge: it sees the command the controller registered on that edge, which a
// real chip samples half a clock later on the inverted SDRAM_CLK (chip edge
// S0). With CAS latency 2 the data is driven from tAC after chip edge S1 to
// tOH after S2, then the bus floats: the controller's only clock edge in
// that window is the second one after the READ. The model shows the data
// for exactly that edge; a controller that samples earlier or later reads
// garbage (0xDEAD). Byte masks are taken from A12/A11 (DQMH/DQML), as on
// MiSTer modules that tie the DQM pins to those address lines.
#pragma once
#include <cstdint>
#include <cstdio>
#include <vector>

template <class T> struct SdramModel {
    std::vector<uint16_t> mem = std::vector<uint16_t>(16u << 20, 0xFFFF);
    uint16_t row[4] = {0, 0, 0, 0};
    bool open[4] = {false, false, false, false};
    int pend = 0, hold = 0;
    uint16_t pdata = 0;
    uint64_t errors = 0;

    uint32_t widx(int bank, uint16_t r, uint16_t col) const {
        // the controller maps byte address = {row, bank, column, byte}
        return ((uint32_t)r << 11) | ((uint32_t)bank << 9) | (col & 0x1FF);
    }
    uint8_t byte(uint32_t a) const { uint16_t w = mem[(a >> 1) & 0xFFFFFF]; return (a & 1) ? w >> 8 : w & 0xFF; }

    void step(T* top) {
        if (hold && !--hold) top->SDRAM_DQ_I = 0xDEAD;
        if (pend && !--pend) { top->SDRAM_DQ_I = pdata; hold = 1; }
        int cmd = (top->SDRAM_nRAS << 2) | (top->SDRAM_nCAS << 1) | top->SDRAM_nWE;
        int bank = top->SDRAM_BA;
        switch (cmd) {
        case 3:  // ACTIVE
            if (open[bank]) { errors++; fprintf(stderr, "SDRAM: ACTIVE on open bank %d\n", bank); }
            row[bank] = top->SDRAM_A; open[bank] = true; break;
        case 5:  // READ
        case 4: { // WRITE
            if (!open[bank]) { errors++; fprintf(stderr, "SDRAM: access to closed bank %d\n", bank); }
            uint32_t i = widx(bank, row[bank], top->SDRAM_A & 0x1FF);
            if (cmd == 5) { pdata = mem[i]; pend = 1; }
            else {
                if (!top->SDRAM_DQ_OE) { errors++; fprintf(stderr, "SDRAM: write without DQ driven\n"); }
                uint16_t d = top->SDRAM_DQ_O;
                // modules that tie DQML/DQMH to A11/A12 see the masks there:
                // model that board, and check the DQM pins agree
                int dqml = (top->SDRAM_A >> 11) & 1, dqmh = (top->SDRAM_A >> 12) & 1;
                if (dqml != top->SDRAM_DQML || dqmh != top->SDRAM_DQMH) {
                    errors++; fprintf(stderr, "SDRAM: DQM pins differ from A12/A11\n");
                }
                if (!dqml) mem[i] = (mem[i] & 0xFF00) | (d & 0x00FF);
                if (!dqmh) mem[i] = (mem[i] & 0x00FF) | (d & 0xFF00);
            }
            if (top->SDRAM_A & 0x400) open[bank] = false;   // auto-precharge
            break;
        }
        case 2:  // PRECHARGE
            if (top->SDRAM_A & 0x400) for (auto& o : open) o = false; else open[bank] = false;
            break;
        case 1:  // REFRESH
            for (int b = 0; b < 4; b++) if (open[b]) { errors++; fprintf(stderr, "SDRAM: REFRESH with bank %d open\n", b); }
            break;
        default: break;
        }
    }
};
