# Instructions

You are building validation helpers for an internal schema registry.
Before field and service names are stored, the registry checks exact revision tokens, verifies namespace sort bounds, flags reserved prefixes, orders identifiers case-insensitively, and validates character rules.

You have six tasks to implement.

## 1. Match an exact token

Define the `isExactToken` procedure that takes `candidate` and `expected` strings.
Return `1` if `candidate` is non-empty and matches `expected` character for character, or `0` otherwise.

Numeric-looking strings with different text representations (such as `"08"` and `"8"`) must be treated as distinct tokens.

```tcl
isExactToken "schema_v2" "schema_v2"
# => 1

isExactToken "08" "8"
# => 0

isExactToken "" ""
# => 0
```

## 2. Check lexicographical bounds

Define the `inRange` procedure that takes `ident`, `lowerBound`, and `upperBound`.
Return `1` if `ident` falls inclusively between `lowerBound` and `upperBound` in Unicode codepoint order, or `0` otherwise.

```tcl
inRange "field_m" "field_a" "field_z"
# => 1

inRange "Field_m" "field_a" "field_z"
# => 0
```

## 3. Detect a reserved prefix

Define the `hasReservedPrefix` procedure that takes `ident` and `prefix`.
Return `1` if `prefix` is non-empty and `ident` begins with `prefix` (ignoring case), or `0` otherwise.

```tcl
hasReservedPrefix "SYS_Config" "sys_"
# => 1

hasReservedPrefix "app_sys_table" "sys_"
# => 0

hasReservedPrefix "sys_table" ""
# => 0
```

## 4. Order two identifiers case-insensitively

Define the `compareIdentifiers` procedure that takes `first` and `second`.
Compare them case-insensitively and return `-1` if `first` precedes `second`, `0` if they match, and `1` if `first` follows `second`.

```tcl
compareIdentifiers "User_Profile" "user_profile"
# => 0

compareIdentifiers "Alpha" "beta"
# => -1

compareIdentifiers "Beta" "alpha"
# => 1
```

## 5. Validate an ASCII identifier

Define the `isValidIdentifier` procedure that takes `ident` and returns `1` if it satisfies all of the following rules, or `0` otherwise:

- It is not empty.
- Every character is 7-bit ASCII.
- Its first character is an alphabetic letter.
- Every character is a word character (a letter, digit, or underscore).

```tcl
isValidIdentifier "user_id_2"
# => 1

isValidIdentifier "2nd_field"
# => 0

isValidIdentifier "caf\u00e9_id"
# => 0
```

## 6. Locate the first invalid word character

Define the `firstNonWordIndex` procedure that takes `text` and checks whether it is a non-empty sequence of Unicode word characters.
Return `-1` if `text` is valid, or the zero-based codepoint index of the first character that fails validation (returning `0` when `text` is empty).

```tcl
firstNonWordIndex "na\u00efve_2"
# => -1

firstNonWordIndex "user-name_1"
# => 4

firstNonWordIndex ""
# => 0
```
