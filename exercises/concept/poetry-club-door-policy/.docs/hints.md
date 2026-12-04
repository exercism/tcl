# Hints

## General

- Tcl strings are immutable, so `string` subcommands always return a new string rather than modifying a variable in place.
- See the [Strings concept][strings-concept] and the official Tcl 9.0 manual page for [`string`][tcl-string].

## 1. Get the first letter of a sentence

- Strings in Tcl are zero-indexed by Unicode codepoint.
- Use `string index` with index `0` to retrieve the first character of a line.

## 2. Capitalize a word

- `string totitle` converts the first character of a string to uppercase (titlecase) and all remaining characters to lowercase in a single call.
- Alternatively, you can combine `string toupper`, `string tolower`, and `string range` to transform the first character and the `1`..`end` slice separately.

## 3. Get the last letter of a sentence

- Strip leading and trailing whitespace first with `string trim` before indexing.
- Pass `end` as the index to `string index` to get the last character of the trimmed string.

## 4. Be polite

- You can reuse `frontDoorPassword` to format the capitalized word.
- Use `string cat` (or double-quoted string interpolation) to append `", please"` to the capitalized word.

[strings-concept]: https://exercism.org/tracks/tcl/concepts/strings
[tcl-string]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html
