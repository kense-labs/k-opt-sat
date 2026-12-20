import std;
import opt_sat from "..";

fn main() {
    // (x1 v x2) ^ (~x1 v x2) -> x2 must be true
    let a = [1, -1];
    let b = [2, 2];
    let r = opt_sat::satisfy(a[..], b[..], 2);
    assert(r.ok && ((r.assignment >> 1) & 1) == 1);

    // (x1) ^ (~x1) -> UNSAT
    let ua = [1, -1];
    let ub = [0, 0];
    let bad = opt_sat::satisfy(ua[..], ub[..], 2);
    assert(!bad.ok && bad.rc == 2);
    assert(opt_sat::sat_diagnostic(bad.rc) == "unsatisfiable formula");
    print("E2E OK");
}
