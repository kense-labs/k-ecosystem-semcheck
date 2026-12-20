import std;
import ecosystem_semcheck from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let brks: const i64[4] = [-1, 0, 1, 2];
    let adds: const i64[4] = [-1, 0, 1, 2];
    for bi in 0..4 {
        for ai in 0..4 {
            let exp = brks[bi] >= 0 && adds[ai] >= 0;
            let r = ecosystem_semcheck::suggest_version(1, 2, 3, brks[bi], adds[ai]);
            var wmaj: i64 = 1; var wmin: i64 = 2; var wpat: i64 = 4;
            if brks[bi] > 0 { wmaj = 2; wmin = 0; wpat = 0; }
            else if adds[ai] > 0 { wmaj = 1; wmin = 3; wpat = 0; }
            let post = if exp { r.rc == 0 && r.major == wmaj && r.minor == wmin && r.patch == wpat } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
