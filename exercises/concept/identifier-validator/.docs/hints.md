# Hints

## General

- Use string comparison operators (`eq`, `ne`, `lt`, `gt`, `le`, `ge`) inside braced `expr {...}` rather than numeric operators (`==`, `!=`, `<`, `>`).
- Pass `-strict` to `string is` whenever an empty string should be rejected.
- See the [String Comparison concept][concept-string-comparison] and the official Tcl 9.0 manual pages for [`string`][tcl-string] and [`expr`][tcl-expr].

## 1. Match an exact token

- Combine a non-empty check (`ne`) and an exact string equality check (`eq`) with `&&` inside `expr {...}`.
- Avoid `==`, which compares `"08"` and `"8"` numerically as equal and treats `"NaN"` as unequal to itself.

## 2. Check lexicographical bounds

- Use the `ge` and `le` string ordering operators with `&&` inside `expr {...}` to check both bounds inclusively.

## 3. Detect a reserved prefix

- Guard against an empty prefix first (`ne ""`), because `-length 0` treats any two strings as equal.
- Use `string length` to determine the prefix length, and pass both `-nocase` and `-length` to `string equal` so you can check the prefix without slicing.

## 4. Order two identifiers case-insensitively

- `string compare` accepts `-nocase` and directly returns `-1`, `0`, or `1`.

## 5. Validate an ASCII identifier

- Because `alpha` and `wordchar` match non-ASCII Unicode letters and digits as well, include a `string is ascii -strict` check alongside them.
- Extract the initial character with `string index` at index `0` and check it with `string is alpha -strict`, then check the full string with `string is wordchar -strict`.

## 6. Locate the first invalid word character

- `string is wordchar -strict -failindex` accepts a variable **name** (without `$`) and stores the failing index there only when validation returns `0`.
- If you initialize that variable to `-1` beforehand, `string is` leaves it at `-1` when `text` is valid and overwrites it with the zero-based failure index (including `0` for `""`) when `text` is invalid.

[concept-string-comparison]: https://exercism.org/tracks/tcl/concepts/string-comparison
[tcl-string]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html
[tcl-expr]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/expr.html
