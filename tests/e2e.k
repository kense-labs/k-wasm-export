import std;
import wasm_export from "..";

fn main() {
    var t = wasm_export::ExportTable { .. };
    let r = wasm_export::call_export(t, 1, 2, 10, 32);
    assert(r.ok && r.ret_val == 42 && t.calls == 1);

    let bad_a = wasm_export::call_export(t, 1, 1, 10, 0);
    assert(!bad_a.ok && bad_a.rc == 3);
    assert(wasm_export::export_diagnostic(bad_a.rc) == "export argument arity mismatch");

    t.alive = false;
    assert(!wasm_export::call_export(t, 1, 2, 1, 2).ok);
    t.alive = true;
    let nf = wasm_export::call_export(t, 99, 1, 0, 0);
    assert(!nf.ok && nf.rc == 2);
    print("E2E OK");
}
