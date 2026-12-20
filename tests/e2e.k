import std;
import source_grammar from "..";

fn main() {
    let ok_g: i64[3] = [1, 2, -1];
    let p = source_grammar::build_parser(3, ok_g[..]);
    assert(p.ok && p.rules == 3 && p.left_recursive_rule == -1);

    let lr: i64[3] = [1, 1, -1]; // rule 1 -> rule 1 ...
    let e = source_grammar::build_parser(3, lr[..]);
    assert(!e.ok && e.rc == 2 && e.left_recursive_rule == 1);
    assert(source_grammar::grammar_diagnostic(e.rc) == "direct_left_recursion_detected");
    print("E2E OK");
}
