// hps_io block device model for the Verilator testbenches: serves a disk
// image from memory with the handshake of sys/hps_io.sv (sd_rd/sd_wr held by
// the core until sd_ack, then sd_buff_addr steps through the blocks; on a
// read sd_buff_wr pulses for every byte, on a write sd_buff_din is sampled
// two clocks after the address changes).
//
// Call step(top) once per clock, after the rising edge.
//
// P picks the device's own signals (DiskPort: sd_*, img_mounted; SavPort:
// the cartridge save file, sav_*). sd_buff_addr/dout/wr and img_size are
// shared like in hps_io: step the device with clear_shared = true first.
// grow: writes past the end extend the image (a MiSTer .sav file).
#pragma once
#include <cstdint>
#include <cstdio>
#include <string>
#include <vector>

struct DiskPort {
    template <typename T> static auto& mounted(T* t)  { return t->img_mounted; }
    template <typename T> static auto& readonly(T* t) { return t->img_readonly; }
    template <typename T> static auto& lba(T* t)      { return t->sd_lba; }
    template <typename T> static auto& blk_cnt(T* t)  { return t->sd_blk_cnt; }
    template <typename T> static auto& rd(T* t)       { return t->sd_rd; }
    template <typename T> static auto& wr(T* t)       { return t->sd_wr; }
    template <typename T> static auto& ack(T* t)      { return t->sd_ack; }
    template <typename T> static auto& din(T* t)      { return t->sd_buff_din; }
};
struct SavPort {
    template <typename T> static auto& mounted(T* t)  { return t->sav_mounted; }
    template <typename T> static auto& readonly(T* t) { return t->sav_readonly; }
    template <typename T> static auto& lba(T* t)      { return t->sav_lba; }
    template <typename T> static auto& blk_cnt(T* t)  { return t->sav_blk_cnt; }
    template <typename T> static auto& rd(T* t)       { return t->sav_rd; }
    template <typename T> static auto& wr(T* t)       { return t->sav_wr; }
    template <typename T> static auto& ack(T* t)      { return t->sav_ack; }
    template <typename T> static auto& din(T* t)      { return t->sav_buff_din; }
};

struct Mmc1Port {
    template <typename T> static auto& mounted(T* t)  { return t->mmc1_mounted; }
    template <typename T> static auto& readonly(T* t) { return t->mmc1_readonly; }
    template <typename T> static auto& lba(T* t)      { return t->mmc1_lba; }
    template <typename T> static int blk_cnt(T*)      { return 0; }
    template <typename T> static auto& rd(T* t)       { return t->mmc1_rd; }
    template <typename T> static auto& wr(T* t)       { return t->mmc1_wr; }
    template <typename T> static auto& ack(T* t)      { return t->mmc1_ack; }
    template <typename T> static auto& din(T* t)      { return t->mmc1_buff_din; }
};
struct Mmc2Port {
    template <typename T> static auto& mounted(T* t)  { return t->mmc2_mounted; }
    template <typename T> static auto& readonly(T* t) { return t->mmc2_readonly; }
    template <typename T> static auto& lba(T* t)      { return t->mmc2_lba; }
    template <typename T> static int blk_cnt(T*)      { return 0; }
    template <typename T> static auto& rd(T* t)       { return t->mmc2_rd; }
    template <typename T> static auto& wr(T* t)       { return t->mmc2_wr; }
    template <typename T> static auto& ack(T* t)      { return t->mmc2_ack; }
    template <typename T> static auto& din(T* t)      { return t->mmc2_buff_din; }
};

struct LibPort {
    template <typename T> static auto& mounted(T* t)  { return t->lib_mounted; }
    template <typename T> static auto& readonly(T* t) { return t->lib_readonly; }
    template <typename T> static auto& lba(T* t)      { return t->lib_lba; }
    template <typename T> static int blk_cnt(T*)      { return 0; }
    template <typename T> static auto& rd(T* t)       { return t->lib_rd; }
    template <typename T> static auto& wr(T* t)       { return t->lib_wr; }
    template <typename T> static auto& ack(T* t)      { return t->lib_ack; }
    template <typename T> static auto& din(T* t)      { return t->lib_buff_din; }
};

template <typename T, typename P = DiskPort>
struct SdImage {
    bool clear_shared = true;
    bool grow = false;
    std::vector<uint8_t> data;
    bool readonly = false;
    int latency = 200;          // clocks from request to sd_ack
    int byte_clocks = 4;        // clocks per byte
    uint64_t reads = 0, writes = 0;

    enum { IDLE, WAIT, XFER, DONE } st = IDLE;
    int wait = 0, phase = 0;
    uint32_t lba = 0, n = 0, i = 0;
    bool wr = false;
    int mount_pulse = 0;

    bool load(const std::string& path) {
        FILE* f = fopen(path.c_str(), "rb");
        if (!f) return false;
        fseek(f, 0, SEEK_END);
        long sz = ftell(f);
        fseek(f, 0, SEEK_SET);
        data.resize(sz);
        size_t got = fread(data.data(), 1, sz, f);
        fclose(f);
        return got == (size_t)sz;
    }
    bool save(const std::string& path) const {
        FILE* f = fopen(path.c_str(), "wb");
        if (!f) return false;
        fwrite(data.data(), 1, data.size(), f);
        fclose(f);
        return true;
    }
    void mount() { mount_pulse = 2; }

    void step(T* top) {
        P::mounted(top) = 0;
        if (mount_pulse) {
            if (--mount_pulse == 0) {
                P::mounted(top) = 1;
                top->img_size = data.size();
                P::readonly(top) = readonly;
            }
        }
        if (clear_shared) top->sd_buff_wr = 0;
        switch (st) {
        case IDLE:
            if (P::rd(top) || P::wr(top)) {
                wr = P::wr(top);
                lba = P::lba(top);
                n = (P::blk_cnt(top) + 1) * 512;
                wait = latency;
                st = WAIT;
            }
            break;
        case WAIT:
            if (--wait <= 0) {
                P::ack(top) = 1;
                top->sd_buff_addr = 0;
                i = 0; phase = 0;
                st = XFER;
                if (wr) writes++; else reads++;
            }
            break;
        case XFER:
            if (!wr) {
                if (phase == 0) {
                    size_t off = (size_t)lba * 512 + i;
                    top->sd_buff_addr = i;
                    top->sd_buff_dout = off < data.size() ? data[off] : 0;
                    top->sd_buff_wr = 1;
                }
            } else {
                if (phase == 0) top->sd_buff_addr = i;
                if (phase == 2) {
                    size_t off = (size_t)lba * 512 + i;
                    if (grow && off >= data.size() && !readonly) data.resize(off + 1, 0);
                    if (off < data.size() && !readonly) data[off] = P::din(top);
                }
            }
            if (++phase == byte_clocks) {
                phase = 0;
                if (++i == n) st = DONE;
            }
            break;
        case DONE:
            P::ack(top) = 0;
            st = IDLE;
            break;
        }
    }
};
