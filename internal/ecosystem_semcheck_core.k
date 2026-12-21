namespace ecosystem_semcheck_core;

import std;

inline fn non_neg_ver(maj: i64, min: i64, pat: i64) -> bool {
    return maj >= 0 && min >= 0 && pat >= 0;
}
