# Hints

## General

- Always brace literal regex patterns with `{...}` so Tcl passes backslashes and square brackets straight to the regex engine.
- See the [Tcl `regexp` manual][regexp-man] and [Tcl `regsub` manual][regsub-man] for all available switches.

## 1. Check whether a log line is valid

- Anchor your pattern to the start of the string with `^`.
- Escape literal square brackets as `\[` and `\]`.
- Use a non-capturing group `(?:...)` with `|` to match any of the six prefixes.

## 2. Split a log line on custom separators

- `regsub -all` can replace every separator with a single character that does not appear in normal log text (such as `"\x00"`), which you can then pass to `split`.
- Use a character class `[~*=-]*` inside `<...>` to match zero or more of the allowed separator characters.
- Inside `[...]`, `-` defines a character range when placed between two characters (such as `=-~`), so put `-` at the start or end (or escape it as `\-`) to match a literal hyphen.

## 3. Count lines with quoted passwords

- You can `join` the list of lines with `"\n"` and count matches across the whole string in one `regexp` call.
- Pass `-nocase` for case-insensitive matching and `-line` so `^`, `$`, and `.` respect line boundaries.
- To match text inside double quotes without crossing onto another quote, use `[^"]*`.

## 4. Remove end-of-line markers

- Use `regsub -all` with `""` as the replacement string.
- `\d+` matches one or more digits.

## 5. Tag lines with user names

- `regsub` returns the original string unchanged when the pattern does not match, so you may not even need a conditional.
- Capture both the whole line and the username, then use `\1` and `\2` in a braced replacement specification `{[USR] \2 \1}`.
- Ensure `User` is not matched inside another word such as `SuperUser` (for example, by requiring whitespace or a word boundary before `User`).

[regexp-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/regexp.html
[regsub-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/regsub.html
