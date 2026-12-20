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

    let b1 = opt_sat::satisfy(a[..], b[..], 0);
    assert(!b1.ok && b1.rc == 1);
    let oob_a = [5];
    let oob_b = [0];
    let b1b = opt_sat::satisfy(oob_a[..], oob_b[..], 2);
    assert(!b1b.ok && b1b.rc == 1);
    assert(opt_sat::sat_diagnostic(0) == "ok");
    assert(opt_sat::sat_diagnostic(1) == "invalid clause dimensions or literal");
    print("E2E OK");
}
