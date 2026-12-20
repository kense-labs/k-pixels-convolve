import std;
import pixels_convolve from "..";

fn main() {
    var k = pixels_convolve::KernelSpec { width: 4, height: 4, center_w: 1, neighbor_w: 1, divisor: 9, zero_pad: false };
    let r = pixels_convolve::apply_kernel(k, 90);
    assert(r.ok && r.rc == 0 && r.center_out == 90 && r.corner_out == 90);

    var bad = pixels_convolve::KernelSpec { width: 4, height: 4, center_w: 1, neighbor_w: 0, divisor: 0, zero_pad: false };
    let e = pixels_convolve::apply_kernel(bad, 90);
    assert(!e.ok && e.rc == 2);
    assert(pixels_convolve::convolve_diagnostic(e.rc) == "zero_kernel_divisor");

    var zp = pixels_convolve::KernelSpec { width: 4, height: 4, center_w: 1, neighbor_w: 1, divisor: 9, zero_pad: true };
    let r2 = pixels_convolve::apply_kernel(zp, 90);
    assert(r2.ok && r2.center_out == 90 && r2.corner_out == 40);
    print("E2E OK");
}
