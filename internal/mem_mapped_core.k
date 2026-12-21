namespace mem_mapped_core;

import std;

inline fn span_valid(total: i64, off: i64, len: i64) -> bool {
    return off >= 0 && len > 0 && off <= total && len <= total - off;
}
