namespace pixels_convolve;

import std;
import .internal.pixels_convolve_core;

struct KernelSpec {
    width:      i64  = 4,
    height:     i64  = 4,
    center_w:   i64  = 1,
    neighbor_w: i64  = 1,
    divisor:    i64  = 9,
    zero_pad:   bool = false,
}

struct ConvolveResult {
    ok:         bool = false,
    rc:         i64  = 0,
    center_out: i64  = 0,
    corner_out: i64  = 0,
}

inline fn convolve_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_image_dimensions"; }
    if rc == 2 { return "zero_kernel_divisor"; }
    return "unknown_error";
}

inline fn apply_kernel(req: KernelSpec&, fill_value: i64) -> ConvolveResult {
    if req.width <= 0 || req.height <= 0 || req.width > 512 || req.height > 512 {
        return ConvolveResult { ok: false, rc: 1, .. };
    }
    if req.divisor == 0 {
        return ConvolveResult { ok: false, rc: 2, .. };
    }
    let cx = req.width / 2;
    let cy = req.height / 2;
    var sum_center: i64 = 0;
    var sum_corner: i64 = 0;
    for dy in -1..2 {
        for dx in -1..2 {
            let wt = if dx == 0 && dy == 0 { req.center_w } else { req.neighbor_w };
            sum_center += wt * pixels_convolve_core::fetch_px(req.width, req.height, cx + dx, cy + dy, fill_value, req.zero_pad);
            sum_corner += wt * pixels_convolve_core::fetch_px(req.width, req.height, dx, dy, fill_value, req.zero_pad);
        }
    }
    return ConvolveResult {
        ok:         true,
        rc:         0,
        center_out: pixels_convolve_core::clamp_i64(sum_center / req.divisor, 0, 255),
        corner_out: pixels_convolve_core::clamp_i64(sum_corner / req.divisor, 0, 255),
    };
}
