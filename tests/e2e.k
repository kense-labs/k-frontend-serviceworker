import std;
import frontend_serviceworker from "..";

fn main() {
    var sw = frontend_serviceworker::SwCache { used: 60, cap: 100, entries: 2, evictions: 0 };
    let r = frontend_serviceworker::cache_resource(sw, 50, 200);
    assert(r.ok && r.evicted && sw.used == 50 && sw.evictions == 1);

    let st = frontend_serviceworker::cache_resource(sw, 10, 500);
    assert(!st.ok && st.rc == 2);
    assert(frontend_serviceworker::serviceworker_diagnostic(st.rc) == "uncacheable_http_status");
    assert(frontend_serviceworker::serviceworker_diagnostic(0) == "ok");
    assert(frontend_serviceworker::serviceworker_diagnostic(1) == "resource_exceeds_cache_cap");
    assert(frontend_serviceworker::serviceworker_diagnostic(2) == "uncacheable_http_status");
    assert(frontend_serviceworker::serviceworker_diagnostic(99) == "unknown_error");
    var cov_s_1 = frontend_serviceworker::SwCache { used: 60, cap: 0, entries: 2, evictions: 0 };
    let cov_r_1 = frontend_serviceworker::cache_resource(cov_s_1, 50, 200);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_sw = frontend_serviceworker::SwCache { used: 10, cap: 100, entries: 1, evictions: 0 };
    let cov_ok = frontend_serviceworker::cache_resource(cov_sw, 20, 200);
    assert(cov_ok.ok && !cov_ok.evicted && cov_sw.used == 30 && cov_sw.entries == 2);
    print("E2E OK");
}
