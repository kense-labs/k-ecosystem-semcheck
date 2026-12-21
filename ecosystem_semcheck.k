namespace ecosystem_semcheck;

import std;
import .internal.ecosystem_semcheck_core;

struct VersionBump {
    ok:    bool = false,
    rc:    i64  = 0,
    major: i64  = 0,
    minor: i64  = 0,
    patch: i64  = 0,
}

inline fn semcheck_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "negative_version_or_change_count";
}

inline fn suggest_version(maj: i64, min: i64, pat: i64, breaking: i64, added: i64) -> VersionBump {
    if !ecosystem_semcheck_core::non_neg_ver(maj, min, pat) || breaking < 0 || added < 0 {
        return VersionBump { ok: false, rc: 1, .. };
    }
    if breaking > 0 { return VersionBump { ok: true, rc: 0, major: maj + 1, minor: 0, patch: 0 }; }
    if added > 0 { return VersionBump { ok: true, rc: 0, major: maj, minor: min + 1, patch: 0 }; }
    return VersionBump { ok: true, rc: 0, major: maj, minor: min, patch: pat + 1 };
}
