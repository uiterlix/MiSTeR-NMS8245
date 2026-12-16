// hps_io block device model for the Verilator testbenches: serves a disk
// image from memory with the handshake of sys/hps_io.sv (sd_rd/sd_wr held by
// the core until sd_ack, then sd_buff_addr steps through the blocks; on a
// read sd_buff_wr pulses for every byte, on a write sd_buff_din is sampled
// two clocks after the address changes).
//
// Call step(top) once per clock, after the rising edge.
#pragma once
#include <cstdint>
#include <cstdio>
#include <string>
#include <vector>

template <typename T>
struct SdImage {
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
        top->img_mounted = 0;
        if (mount_pulse) {
            if (--mount_pulse == 0) {
                top->img_mounted = 1;
                top->img_size = data.size();
                top->img_readonly = readonly;
            }
        }
        top->sd_buff_wr = 0;
        switch (st) {
        case IDLE:
            if (top->sd_rd || top->sd_wr) {
                wr = top->sd_wr;
                lba = top->sd_lba;
                n = (top->sd_blk_cnt + 1) * 512;
                wait = latency;
                st = WAIT;
            }
            break;
        case WAIT:
            if (--wait <= 0) {
                top->sd_ack = 1;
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
                    if (off < data.size() && !readonly) data[off] = top->sd_buff_din;
                }
            }
            if (++phase == byte_clocks) {
                phase = 0;
                if (++i == n) st = DONE;
            }
            break;
        case DONE:
            top->sd_ack = 0;
            st = IDLE;
            break;
        }
    }
};
