import std;
import wasm_export from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for alive in 0..2 {
        for eid in 1..4 {
            for argc in 0..4 {
                var t = wasm_export::ExportTable { alive: alive == 1, .. };
                let exp = alive == 1 && ((eid == 1 && argc == 2) || (eid == 2 && argc == 1));
                let want_v = if eid == 1 { 7 } else { 6 };
                let r = wasm_export::call_export(t, eid, argc, 3, 4);
                let post = if exp { r.rc == 0 && r.ret_val == want_v && t.calls == 1 } else { r.rc > 0 && t.calls == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
