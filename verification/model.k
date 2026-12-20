import std;
import frontend_serviceworker from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for st_i in 0..2 {
        for u_i in 0..3 {
            for sz_i in 0..4 {
                let st = if st_i == 0 { 404 } else { 200 };
                let u = u_i * 40;
                let sz = if sz_i == 0 { 0 } else if sz_i == 1 { 30 } else if sz_i == 2 { 70 } else { 120 };
                var sw = frontend_serviceworker::SwCache { used: u, cap: 100, entries: 1, evictions: 0 };
                let exp = st == 200 && sz > 0 && sz <= 100;
                let r = frontend_serviceworker::cache_resource(sw, sz, st);
                let ev = u + sz > 100;
                let post = if exp {
                    r.rc == 0 && r.evicted == ev && sw.used <= 100 && sw.used == (if ev { sz } else { u + sz })
                } else {
                    r.rc > 0 && sw.used == u
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
