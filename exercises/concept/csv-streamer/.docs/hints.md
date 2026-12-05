# Hints

## General

- Refer to the [Tcl `open` manual page][open-man] and the [Tcl `chan` manual page][chan-man] for channel modes and configuration options.
- Always wrap channel usage in `try { ... } finally { close $fh }` so channels are closed even when an error occurs.

## 1. Read a file with explicit encoding

- Open with `[open $path "r"]`, then call `chan configure $fh -encoding $encoding -profile strict` before calling `read $fh`.

## 2. Write CSV lines with line-ending translation

- Open with `[open $path "w"]` and configure `-encoding utf-8 -profile strict -translation $translation`.
- You can iterate through `lines` with a `while` loop and `lindex`, calling `puts $fh ...` for each line and `flush $fh` before returning.

## 3. Count non-empty data lines

- Use `while {[gets $fh line] >= 0}` to read one line at a time until end-of-file.
- Use `string trim $line` and compare with `ne ""` to skip blank or whitespace-only lines.

## 4. Filter and stream CSV rows

- Read the first line with `if {[gets $in header] >= 0}` before starting the `while {[gets $in line] >= 0}` loop for data rows.
- Use `string equal -length [string length $prefix] $prefix $line` to check whether a row starts with `prefix`.

## 5. Copy a binary stream

- Open the input with `"rb"` and the output with `"wb"`, then return `[chan copy $in $out]`.

[open-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/open.html
[chan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/chan.html
