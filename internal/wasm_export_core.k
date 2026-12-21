namespace wasm_export_core;

import std;

inline fn find_export(ids: const i64[:], count: i64, id: i64) -> i64 {
    for i in 0..count {
        if ids[(i) & 7] == id { return i; }
    }
    return -1;
}
