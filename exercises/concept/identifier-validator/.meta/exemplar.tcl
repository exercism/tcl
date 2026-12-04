# Check whether candidate is non-empty and matches expected character for character.
proc isExactToken {candidate expected} {
    expr {$candidate ne "" && $candidate eq $expected}
}

# Check whether ident falls inclusively between lowerBound and upperBound by codepoint order.
proc inRange {ident lowerBound upperBound} {
    expr {$ident ge $lowerBound && $ident le $upperBound}
}

# Check whether ident begins with a non-empty prefix, ignoring case.
proc hasReservedPrefix {ident prefix} {
    expr {
        $prefix ne ""
        && [string equal -nocase -length [string length $prefix] $ident $prefix]
    }
}

# Compare two identifiers case-insensitively, returning -1, 0, or 1.
proc compareIdentifiers {first second} {
    string compare -nocase $first $second
}

# Validate a non-empty 7-bit ASCII identifier starting with a letter followed by word characters.
proc isValidIdentifier {ident} {
    expr {
        [string is ascii -strict $ident]
        && [string is alpha -strict [string index $ident 0]]
        && [string is wordchar -strict $ident]
    }
}

# Return -1 if text is a non-empty sequence of Unicode word characters, or the failing index.
proc firstNonWordIndex {text} {
    set idx -1
    string is wordchar -strict -failindex idx $text
    return $idx
}
