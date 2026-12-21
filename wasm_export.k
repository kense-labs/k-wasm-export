namespace wasm_export;

import std;
import .internal.wasm_export_core;

struct ExportTable {
    alive:   bool   = true,
    count:   i64    = 2,
    ids:     i64[8] = [1, 2, 0, 0, 0, 0, 0, 0],
    arities: i64[8] = [2, 1, 0, 0, 0, 0, 0, 0],
    calls:   i64    = 0,
}

struct CallResult {
    ok:      bool = false,
    rc:      i64  = 0,
    ret_val: i64  = 0,
}

inline fn export_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "instance trapped or terminated"; }
    if rc == 2 { return "export function not found"; }
    return "export argument arity mismatch";
}

inline fn call_export(t: ExportTable&, export_id: i64, argc: i64, arg0: i64, arg1: i64) -> CallResult {
    if !t.alive {
        return CallResult { ok: false, rc: 1, ret_val: 0 };
    }
    let idx = wasm_export_core::find_export(t.ids[..], t.count, export_id);
    if idx < 0 {
        return CallResult { ok: false, rc: 2, ret_val: 0 };
    }
    let exp_arity = t.arities[(idx) & 7];
    if exp_arity != argc {
        return CallResult { ok: false, rc: 3, ret_val: 0 };
    }
    t.calls += 1;
    let out = if export_id == 1 { arg0 + arg1 } else { arg0 * 2 };
    return CallResult { ok: true, rc: 0, ret_val: out };
}
