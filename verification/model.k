import std;
import collab_roles from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for g in 1..5 {
        for t in 1..5 {
            let exp = g > t;
            let r = collab_roles::grant_role(g, t);
            let post = if exp { r.rc == 0 && r.granted_role == t } else { r.rc == 2 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
