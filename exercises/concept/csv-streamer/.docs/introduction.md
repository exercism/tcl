# Introduction

## File I/O

In Tcl, files, standard streams, and other I/O endpoints are represented as **channels**.
The three standard channels -- `stdin`, `stdout`, and `stderr` -- are always open, and `open` creates a new channel for a file on disk.

### Opening and Closing Files

Use `open path ?access?` to open a file and `close channel` when you are finished:

- `"r"` opens an existing file for reading (the default).
- `"w"` opens a file for writing, creating it or truncating it if it already exists.
- `"a"` opens a file for appending at the end.

Always pair `open` with `try ... finally` so the channel is closed even if an error occurs while reading or writing:

```tcl
set fh [open "notes.txt" "r"]
try {
    set content [read $fh]
} finally {
    close $fh
}
```

### Reading and Writing Text

`read $fh` reads the remaining contents of a channel as a single string, while `gets $fh varName` reads one line (stripping the trailing newline) and stores it in `varName`.
`gets $fh line` returns the number of characters read, or `-1` at end-of-file.

Use `while` (which repeats its body as long as the braced condition is true) with `gets` to process a file line by line:

```tcl
set fh [open "data.csv" "r"]
try {
    while {[gets $fh line] >= 0} {
        puts "Read: $line"
    }
} finally {
    close $fh
}
```

Use `puts $fh $text` to write a line with a trailing newline, or `puts -nonewline $fh $text` to write without adding a newline.
Call `flush $fh` when you need buffered output written to disk immediately before closing.

### Channel Configuration and Encoding

In Tcl 9, file channels default to UTF-8 encoding and `-profile strict`, which raises an error on invalid byte sequences instead of silently corrupting data.
Use `chan configure` (or `fconfigure`) to set encoding, line-ending translation, or error-handling profiles explicitly:

```tcl
set fh [open "report.csv" "w"]
try {
    chan configure $fh -encoding utf-8 -translation lf -profile strict
    puts $fh "name,score"
    puts $fh "Ada,100"
} finally {
    close $fh
}
```

Common `-translation` values are `auto` (the default on input), `lf` (Unix `\n`), `crlf` (Windows `\r\n`), and `binary` (no newline or encoding translation).

### Copying Between Channels

Use `chan copy inChan outChan` to stream data directly from one channel to another without loading the entire file into a string, returning the number of bytes or characters copied.
For binary files, open the channels with `"rb"` and `"wb"` so no encoding or newline translation occurs:

```tcl
set in [open "source.bin" "rb"]
try {
    set out [open "dest.bin" "wb"]
    try {
        set bytes [chan copy $in $out]
    } finally {
        close $out
    }
} finally {
    close $in
}
```
