import std;
import ui_dpi from "..";

fn main() {
    let r = ui_dpi::to_pixels(12, 200, false);
    assert(r.ok && r.physical_px == 24 && r.roundtrip_dp == 12);

    let e = ui_dpi::to_pixels(12, 25, false);
    assert(!e.ok && e.rc == 2);
    assert(ui_dpi::dpi_diagnostic(e.rc) == "unsupported_scale_factor");

    let r2 = ui_dpi::to_pixels(5, 125, true);
    assert(r2.ok && r2.physical_px == 7);
    print("E2E OK");
}
