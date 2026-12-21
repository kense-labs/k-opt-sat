namespace opt_sat;

import std;
import .internal.opt_sat_core;

struct SatResult {
    ok:         bool = false,
    rc:         i64  = 0,
    assignment: i64  = 0,
}

inline fn sat_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid clause dimensions or literal"; }
    return "unsatisfiable formula";
}

inline fn eval_lit_checked(lit: i64, assign: i64) -> bool {
    if lit == 0 { return false; }
    return opt_sat_core::eval_lit(lit, assign);
}

// Each clause has 2 literals in {-3,-2,-1,0,1,2,3}; 0 means empty literal slot
inline fn satisfy(c_a: const i64[:], c_b: const i64[:], num_vars: i64) -> SatResult {
    let m = c_a.len;
    if num_vars < 1 || num_vars > 4 || m < 1 || c_b.len != m {
        return SatResult { ok: false, rc: 1, .. };
    }
    for i in 0..m {
        let aa = if c_a[i] < 0 { -c_a[i] } else { c_a[i] };
        let bb = if c_b[i] < 0 { -c_b[i] } else { c_b[i] };
        if aa > num_vars || bb > num_vars {
            return SatResult { ok: false, rc: 1, .. };
        }
    }
    let limit: i64 = 1 << num_vars;
    for assign in 0..limit {
        var all_ok = true;
        for i in 0..m {
            let s1 = eval_lit_checked(c_a[i], assign);
            let s2 = eval_lit_checked(c_b[i], assign);
            if !(s1 || s2) {
                all_ok = false;
                break;
            }
        }
        if all_ok {
            return SatResult { ok: true, rc: 0, assignment: assign };
        }
    }
    return SatResult { ok: false, rc: 2, .. };
}
