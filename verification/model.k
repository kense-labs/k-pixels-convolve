import std;
import pixels_convolve from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let divs: i64[3] = [0, 1, 9];
    for wi in 0..2 {
        for di in 0..3 {
            for zp in 0..2 {
                let w: i64 = if wi == 0 { 0 } else { 4 };
                let d = divs[di];
                var k = pixels_convolve::KernelSpec { width: w, height: 4, center_w: 1, neighbor_w: 1, divisor: d, zero_pad: zp == 1 };
                let res = pixels_convolve::apply_kernel(k, 90);
                let exp = (w > 0) && (d != 0);
                let post = if exp {
                    res.rc == 0 && res.center_out >= 0 && res.center_out <= 255
                } else {
                    res.rc > 0 && res.center_out == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
