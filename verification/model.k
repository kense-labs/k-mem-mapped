import std;
import mem_mapped from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dsts = [0, 4, 12, 24, 56];
    for active in 0..2 {
        for ro in 0..2 {
            for di in 0..5 {
                let dst = dsts[di];
                let m = mem_mapped::MappedRegion { size: 64, mapped: active == 1, readonly: ro == 1 };
                let exp = active == 1 && ro == 0 && dst + 16 <= 64;
                let want_bw = dst > 8 && dst < 24;
                let r = mem_mapped::plan_move(m, 8, dst, 16);
                let post = if exp {
                    r.rc == 0 && r.backward == want_bw && r.len == 16
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
