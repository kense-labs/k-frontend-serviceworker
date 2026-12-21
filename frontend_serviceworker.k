namespace frontend_serviceworker;

import std;
import .internal.frontend_serviceworker_core;

struct SwCache {
    used:      i64 = 0,
    cap:       i64 = 100,
    entries:   i64 = 0,
    evictions: i64 = 0,
}

struct CacheResult {
    ok:      bool = false,
    rc:      i64  = 0,
    evicted: bool = false,
    used:    i64  = 0,
}

inline fn serviceworker_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "resource_exceeds_cache_cap"; }
    if rc == 2 { return "uncacheable_http_status"; }
    return "unknown_error";
}

inline fn cache_resource(sw: SwCache&, size: i64, status: i64) -> CacheResult {
    if status != 200 {
        return CacheResult { ok: false, rc: 2, used: sw.used, .. };
    }
    if sw.cap <= 0 || !frontend_serviceworker_core::fits_cache(size, sw.cap) {
        return CacheResult { ok: false, rc: 1, used: sw.used, .. };
    }
    var ev = false;
    if sw.used + size > sw.cap {
        sw.used = size;
        sw.entries = 1;
        sw.evictions += 1;
        ev = true;
    } else {
        sw.used += size;
        sw.entries += 1;
    }
    return CacheResult { ok: true, rc: 0, evicted: ev, used: sw.used };
}
