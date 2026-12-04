# Hints

## General

- All `string` subcommands return a new string without mutating variables in place.
- Remember that `string first` and `string last` return `-1` when the substring is not found, and `0` when it matches at the very start of the string.
- See the [Tcl `string` manual page][tcl-string] for full syntax and edge-case details.

## 1. Locate the scheme separator

- Use `string first` with `"://"` as the needle and `$uri` as the haystack.

## 2. Find a delimiter from a starting offset

- Pass the starting index as the optional fourth argument to `string first` (`string first needle haystack startIndex`).

## 3. Find the last slash within a bound

- Use `string last` with `"/"` as the needle, `$uri` as the haystack, and `$lastIndex` as the upper bound.

## 4. Replace a span in a URI

- Pass all four arguments to `string replace` (`string replace str first last newstring`).
- Both `first` and `last` are inclusive, and `end`-relative indices work automatically.

## 5. Remove a span from a URI

- Omit the replacement argument when calling `string replace` (`string replace str first last`).

## 6. Insert a fragment at an offset

- Use Tcl 9's `string insert` (`string insert str index insertString`).
- In `string insert`, `end` refers to the position after the last character, so passing `end` appends the inserted text.

[tcl-string]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html
