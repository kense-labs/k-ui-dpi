namespace ui_dpi_core;

inline fn round_scale(logical: i64, scale_pct: i64) -> i64 {
    return (logical * scale_pct + 50) / 100;
}

inline fn ceil_scale(logical: i64, scale_pct: i64) -> i64 {
    return (logical * scale_pct + 99) / 100;
}
