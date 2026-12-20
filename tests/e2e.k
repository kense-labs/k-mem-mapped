import std;
import mem_mapped from "..";

fn main() {
    let m = mem_mapped::MappedRegion { size: 64, mapped: true, readonly: false };
    let p1 = mem_mapped::plan_move(m, 8, 12, 16);
    assert(p1.ok && p1.backward);
    let p2 = mem_mapped::plan_move(m, 8, 32, 16);
    assert(p2.ok && !p2.backward);

    let ro = mem_mapped::MappedRegion { size: 64, mapped: true, readonly: true };
    let bad = mem_mapped::plan_move(ro, 0, 8, 8);
    assert(!bad.ok && bad.rc == 1);
    assert(mem_mapped::mapped_diagnostic(bad.rc) == "mapping unmapped or readonly");
    assert(mem_mapped::mapped_diagnostic(99) == "move span out of mapped bounds");
    let oob = mem_mapped::plan_move(m, 60, 0, 16);
    assert(!oob.ok && oob.rc == 2);
    print("E2E OK");
}
