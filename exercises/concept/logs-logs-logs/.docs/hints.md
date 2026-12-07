# Hints

## General

- Brace format strings whenever they contain `$` (positional specifiers) or `[` (character sets) so Tcl does not interpret them before `format` or `scan` runs.
- See the [Tcl `format` manual][format-man], [Tcl `scan` manual][scan-man], and [Tcl `binary` manual][binary-man] for full specifier details.

## 1. Format a normalized log entry

- Use `format` with `%-7s` to left-align a string in a 7-character field.
- Use `%04d` to zero-pad an integer to at least 4 digits.

## 2. Format a latency measurement

- Convert milliseconds to seconds with `expr {$ms / 1000.0}` (use `1000.0` so Tcl performs floating-point division).
- Use `%0.2f` (or `%.2f`) to format a floating-point number with 2 decimal places.
- Positional specifiers such as `%1$s` and `%2$0.2f` let you place arguments in any order inside a braced format string.
- Do not mix positional specifiers (`%1$s`) with non-positional ones (`%s`) in the same format string: use one style or the other.

## 3. Parse and normalize a structured log record

- Use `scan` with variable names (without `$`) to extract the four fields.
- A negated scanset `%[^]]` matches everything up to the closing `]` bracket.
- Pass the extracted variables to `format` to produce the normalized `"LEVEL | CODE | PATH | LATENCY ms"` output.

## 4. Pack a compact binary log header

- Use `binary format` with `cu` for unsigned 8-bit integers, `S` for 16-bit big-endian integers, and `a4` for a 4-byte NUL-padded string.

## 5. Unpack a compact binary log header

- Use `binary scan` with `cu` and `Su` so the 8-bit and 16-bit integers are read as unsigned values.
- Use `A4` when scanning the 4-byte tag so trailing NUL bytes (and spaces) are automatically stripped.
- Pass the unpacked variables to `format` to build the `"v%d sev=%d code=%d tag=%s"` summary.

[format-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/format.html
[scan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/scan.html
[binary-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/binary.html
