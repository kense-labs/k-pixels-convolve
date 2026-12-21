namespace pixels_convolve_core;

import std;

inline fn clamp_i64(v: i64, lo: i64, hi: i64) -> i64 {
    if v < lo { return lo; }
    if v > hi { return hi; }
    return v;
}

inline fn fetch_px(w: i64, h: i64, x: i64, y: i64, base_val: i64, zero_pad: bool) -> i64 {
    if x < 0 || x >= w || y < 0 || y >= h {
        if zero_pad { return 0; }
        return base_val;
    }
    return base_val;
}
