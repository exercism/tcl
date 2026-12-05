# Hints

## General

- Use `string match ?-nocase? pattern string` for all tasks.
- Always brace `{...}` literal glob patterns so Tcl does not interpret `[...]` or `\` before `string match` runs.
- See the [Tcl `string` manual page][tcl-string] for full `string match` and glob syntax details.

## 1. Match a path against a glob pattern

- Pass `$pattern` and `$path` directly to `string match`.

## 2. Match a path case-insensitively

- Pass the `-nocase` option before `$pattern` and `$path` in `string match`.

## 3. Check for a versioned API path

- Combine the literal prefix `/api/v`, a single-digit character class `[0-9]`, a literal `/`, and `*` for any trailing path.

## 4. Detect a wildcard route

- Escape the literal asterisk with `\*`, and surround it with `*` wildcards on both sides to match anywhere in `$route`.

## 5. Validate a bracketed tag

- Escape the opening and closing brackets as `\[` and `\]`.
- Combine `?` (one character) with `*` (zero or more characters) between the brackets to require at least one character inside.

[tcl-string]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html
