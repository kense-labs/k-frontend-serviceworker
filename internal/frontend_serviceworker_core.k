namespace frontend_serviceworker_core;

inline fn fits_cache(size: i64, cap: i64) -> bool { return size > 0 && size <= cap; }
