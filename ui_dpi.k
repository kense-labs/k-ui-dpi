namespace ui_dpi;

import std;
import .internal.ui_dpi_core;

struct DpiResult {
    ok:           bool = false,
    rc:           i64  = 0,
    physical_px:  i64  = 0,
    roundtrip_dp: i64  = 0,
}

inline fn dpi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_logical_size"; }
    if rc == 2 { return "unsupported_scale_factor"; }
    return "unknown_error";
}

inline fn to_pixels(logical_dp: i64, scale_pct: i64, snap_ceil: bool) -> DpiResult {
    if logical_dp < 0 {
        return DpiResult { ok: false, rc: 1, .. };
    }
    if scale_pct < 50 || scale_pct > 400 {
        return DpiResult { ok: false, rc: 2, .. };
    }
    let px = if snap_ceil {
        ui_dpi_core::ceil_scale(logical_dp, scale_pct)
    } else {
        ui_dpi_core::round_scale(logical_dp, scale_pct)
    };
    let back = (px * 100) / scale_pct;
    return DpiResult { ok: true, rc: 0, physical_px: px, roundtrip_dp: back };
}
