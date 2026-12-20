import std;
import ecosystem_semcheck from "..";

fn main() {
    let b1 = ecosystem_semcheck::suggest_version(1, 2, 3, 1, 2);
    assert(b1.ok && b1.major == 2 && b1.minor == 0 && b1.patch == 0);
    let b2 = ecosystem_semcheck::suggest_version(1, 2, 3, 0, 1);
    assert(b2.ok && b2.major == 1 && b2.minor == 3 && b2.patch == 0);
    let b3 = ecosystem_semcheck::suggest_version(1, 2, 3, 0, 0);
    assert(b3.ok && b3.major == 1 && b3.minor == 2 && b3.patch == 4);

    let bad = ecosystem_semcheck::suggest_version(-1, 0, 0, 0, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(ecosystem_semcheck::semcheck_diagnostic(bad.rc) == "negative_version_or_change_count");
    print("E2E OK");
}
