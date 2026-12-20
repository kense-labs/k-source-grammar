import std;
import source_grammar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for f0 in -1..3 {
        for f1 in -1..3 {
            for f2 in -1..3 {
                let g: i64[3] = [f0, f1, f2];
                let exp = f0 != 0 && f1 != 1 && f2 != 2;
                let r = source_grammar::build_parser(3, g[..]);
                let post = if exp { r.rc == 0 && r.rules == 3 && r.left_recursive_rule == -1 } else { r.rc == 2 && r.left_recursive_rule >= 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
