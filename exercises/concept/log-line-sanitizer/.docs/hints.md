# Hints

## General

- `split` and `join` convert between strings and lists without mutating any variable in place.
- `string map` performs all replacements in a single left-to-right pass.
- See the [Tcl `split`][tcl-split], [Tcl `join`][tcl-join], and [Tcl `string`][tcl-string] manual pages for full syntax details.

## 1. Split a pipe-delimited log line into fields

- Call `split` with `$line` and `"|"` as the separator character.

## 2. Split text using a character set

- Pass `$delimiters` directly as the second argument to `split`; `split` treats it as a set of characters, and handles `""` by splitting into individual characters.

## 3. Join fields into a delimited string

- Call `join` with `$fields` and `$separator`.

## 4. Redact secrets in a single pass

- Call `string map` with `$replacements` as the mapping list and `$text` as the target string.

## 5. Normalize severity labels case-insensitively

- Pass `-nocase` before the mapping list in `string map`.
- Put all three pairs (`"warning" "WARN" "error" "ERR" "debug" "DBG"`) in a single mapping list.

## 6. Sanitize and reformat a colon-delimited log line

- First mask `"secret"` with `string map -nocase`, then `split` on `":"` and `join` the resulting list with `" | "`.

[tcl-split]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/split.html
[tcl-join]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/join.html
[tcl-string]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html
