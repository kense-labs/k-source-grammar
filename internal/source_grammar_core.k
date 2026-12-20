namespace source_grammar_core;

import std;

fn valid_sym(s: i64, n: i64) -> bool {
    return s == -1 || (s >= 0 && s < n);
}
