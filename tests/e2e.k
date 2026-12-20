import std;
import collab_roles from "..";

fn main() {
    let ok = collab_roles::grant_role(4, 3);
    assert(ok.ok && ok.granted_role == 3);

    let same = collab_roles::grant_role(3, 3);
    assert(!same.ok && same.rc == 2);
    assert(collab_roles::roles_diagnostic(same.rc) == "privilege_escalation_denied");

    let b1 = collab_roles::grant_role(0, 1);
    assert(!b1.ok && b1.rc == 1);
    assert(collab_roles::roles_diagnostic(0) == "ok");
    assert(collab_roles::roles_diagnostic(1) == "invalid_role_code");
    print("E2E OK");
}
