namespace mem_mapped;

import std;
import .internal.mem_mapped_core;

struct MappedRegion {
    size:     i64  = 64,
    mapped:   bool = true,
    readonly: bool = false,
}

struct MovePlan {
    ok:       bool = false,
    rc:       i64  = 0,
    src:      i64  = 0,
    dst:      i64  = 0,
    len:      i64  = 0,
    backward: bool = false,
}

inline fn mapped_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "mapping unmapped or readonly"; }
    return "move span out of mapped bounds";
}

inline fn plan_move(m: const MappedRegion&, src: i64, dst: i64, len: i64) -> MovePlan {
    if !m.mapped || m.readonly {
        return MovePlan { ok: false, rc: 1, .. };
    }
    if !mem_mapped_core::span_valid(m.size, src, len) || !mem_mapped_core::span_valid(m.size, dst, len) {
        return MovePlan { ok: false, rc: 2, .. };
    }
    let backward = dst > src && dst < src + len;
    return MovePlan { ok: true, rc: 0, src: src, dst: dst, len: len, backward: backward };
}
