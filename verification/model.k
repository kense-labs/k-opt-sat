import std;
import opt_sat from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lits = [-2, -1, 0, 1, 2];
    for i in 0..5 {
        for j in 0..5 {
            // Formula: (x1) ^ (lits[i] v lits[j])
            let ca = [1, lits[i]];
            let cb = [0, lits[j]];
            let res = opt_sat::satisfy(ca[..], cb[..], 2);
            // x1 is forced true (bit0=1), so second clause fails iff neither lit can be true with x1=true
            let c2_ok = (lits[i] == 1 || lits[i] == 2 || lits[i] == -2 || lits[j] == 1 || lits[j] == 2 || lits[j] == -2);
            let post = if c2_ok {
                res.rc == 0 && (res.assignment & 1) == 1
            } else {
                res.rc == 2
            };
            law(idx, c2_ok, res.ok, post);
            idx += 1;
        }
    }
}
