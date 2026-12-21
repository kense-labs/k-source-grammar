namespace source_grammar;

import std;
import .internal.source_grammar_core;

struct ParserTable {
    ok:                  bool = false,
    rc:                  i64  = 0,
    rules:               i64  = 0,
    left_recursive_rule: i64  = -1,
}

inline fn grammar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "undefined_nonterminal_reference"; }
    if rc == 2 { return "direct_left_recursion_detected"; }
    return "unknown_error";
}

// first_sym[i] = -1 (terminal) or 0..n-1 (nonterminal starting rule i)
inline fn build_parser(n: i64, first_sym: const i64[:]) -> ParserTable {
    if n <= 0 || n > 8 || first_sym.len < n {
        return ParserTable { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if !source_grammar_core::valid_sym(first_sym[i], n) {
            return ParserTable { ok: false, rc: 1, .. };
        }
        if first_sym[i] == i {
            return ParserTable { ok: false, rc: 2, rules: n, left_recursive_rule: i };
        }
    }
    return ParserTable { ok: true, rc: 0, rules: n, left_recursive_rule: -1 };
}
