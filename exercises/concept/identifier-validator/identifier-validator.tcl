# Implement the procedures for Identifier Validator below.
#
# Practice comparing strings with `expr` operators (`eq`, `ne`, `lt`, `gt`,
# `le`, `ge`), matching prefixes and ordering text case-insensitively with
# `string equal` and `string compare`, and validating character classes with
# `string is`.

# 1. isExactToken candidate expected
#    Return 1 if candidate is non-empty and matches expected character for
#    character, or 0 otherwise.
proc isExactToken {candidate expected} {
    # compare candidate and expected strictly as strings
}

# 2. inRange ident lowerBound upperBound
#    Return 1 if ident lies inclusively between lowerBound and upperBound in
#    Unicode codepoint order, or 0 otherwise.
proc inRange {ident lowerBound upperBound} {
    # check lexicographical lower and upper bounds
}

# 3. hasReservedPrefix ident prefix
#    Return 1 if prefix is non-empty and ident starts with prefix (ignoring
#    case), or 0 otherwise.
proc hasReservedPrefix {ident prefix} {
    # check prefix non-emptiness and case-insensitive prefix equality
}

# 4. compareIdentifiers first second
#    Compare first and second case-insensitively, returning -1, 0, or 1.
proc compareIdentifiers {first second} {
    # perform a three-way case-insensitive comparison
}

# 5. isValidIdentifier ident
#    Return 1 if ident is non-empty, consists solely of 7-bit ASCII characters,
#    starts with a letter, and contains only word characters, or 0 otherwise.
proc isValidIdentifier {ident} {
    # validate ASCII, initial letter, and wordchar rules
}

# 6. firstNonWordIndex text
#    Return -1 if text is non-empty and consists entirely of Unicode word
#    characters, or the zero-based index of the first invalid character (0 if
#    empty).
proc firstNonWordIndex {text} {
    # inspect text with string is and track the failure index
}
