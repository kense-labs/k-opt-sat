namespace opt_sat_core;

import std;

inline fn eval_lit(lit: i64, assign: i64) -> bool {
    let v = if lit < 0 { -lit } else { lit };
    let bit = (assign >> (v - 1)) & 1;
    return if lit > 0 { bit == 1 } else { bit == 0 };
}
