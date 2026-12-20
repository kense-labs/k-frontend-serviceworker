import std;
import frontend_serviceworker from "..";

fn main() {
    var sw = frontend_serviceworker::SwCache { used: 60, cap: 100, entries: 2, evictions: 0 };
    let r = frontend_serviceworker::cache_resource(sw, 50, 200);
    assert(r.ok && r.evicted && sw.used == 50 && sw.evictions == 1);

    let st = frontend_serviceworker::cache_resource(sw, 10, 500);
    assert(!st.ok && st.rc == 2);
    assert(frontend_serviceworker::serviceworker_diagnostic(st.rc) == "uncacheable_http_status");
    print("E2E OK");
}
