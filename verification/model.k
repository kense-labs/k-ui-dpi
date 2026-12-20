import std;
import ui_dpi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dp_i in 0..4 {
        for sc_i in 0..6 {
            for mode in 0..2 {
                let dp = if dp_i == 0 { -2 } else if dp_i == 1 { 0 } else if dp_i == 2 { 7 } else { 20 };
                let sc = if sc_i == 0 { 0 } else if sc_i == 1 { 25 } else if sc_i == 2 { 100 } else if sc_i == 3 { 150 } else if sc_i == 4 { 200 } else { 500 };
                let snap = mode == 1;
                let exp = dp >= 0 && sc >= 50 && sc <= 400;
                let r = ui_dpi::to_pixels(dp, sc, snap);
                let exp_px = if !exp { 0 } else if snap { (dp * sc + 99) / 100 } else { (dp * sc + 50) / 100 };
                let post = if exp {
                    r.rc == 0 && r.physical_px == exp_px && r.physical_px >= 0
                } else {
                    r.rc > 0 && r.physical_px == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
