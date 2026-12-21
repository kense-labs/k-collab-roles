namespace collab_roles;

import std;
import .internal.collab_roles_core;

struct RoleGrant {
    ok:           bool = false,
    rc:           i64  = 0,
    granted_role: i64  = 0,
}

inline fn roles_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_role_code"; }
    return "privilege_escalation_denied";
}

inline fn grant_role(grantor_role: i64, target_role: i64) -> RoleGrant {
    if !collab_roles_core::valid_role(grantor_role) || !collab_roles_core::valid_role(target_role) {
        return RoleGrant { ok: false, rc: 1, .. };
    }
    if grantor_role <= target_role {
        return RoleGrant { ok: false, rc: 2, .. };
    }
    return RoleGrant { ok: true, rc: 0, granted_role: target_role };
}
