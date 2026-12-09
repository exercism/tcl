# File I/O

Tcl unifies file access, standard streams, pipes, and sockets behind a single **channel** abstraction.
Every I/O operation reads from or writes to a channel identifier returned by `open` or one of the three built-in standard channels: `stdin`, `stdout`, and `stderr`.

## Opening and Closing Channels

`open fileName ?access? ?permissions?` opens a file and returns a channel identifier.
Common `access` modes include:

- `r`: read-only; the file must exist (default).
- `w`: write-only; creates the file or truncates an existing one.
- `a`: write-only; appends to the end of the file, creating it if needed.
- `r+`, `w+`, `a+`: read/write variants of `r`, `w`, and `a`.
- `b` (such as `rb` or `wb`): opens the channel in binary mode, equivalent to `-translation binary`.

Always close channels in a `try ... finally` block to avoid leaking file descriptors when an error is raised:

```tcl
set fh [open "input.txt" "r"]
try {
    set text [read $fh]
} finally {
    close $fh
}
```

## Reading: `gets`, `read`, and `eof`

### Line-by-Line Reading with `gets`

`gets channel ?varName?` reads the next line from `channel`, discarding the trailing newline:

- With `varName`, `gets` stores the line in `varName` and returns the character count (`-1` at end-of-file).
- Without `varName`, `gets` returns the line itself (or `""` at end-of-file, which cannot be distinguished from a blank line without `eof`).

Prefer the two-argument form inside a `while` loop:

```tcl
while {[gets $fh line] >= 0} {
    # process $line
}
```

Avoid `while {![eof $fh]}` because `eof $fh` only becomes `1` *after* a read attempts to go past the end of the file, which causes one extra iteration with an empty line.

### Bulk Reading with `read`

`read ?-nonewline? channel` reads all remaining data from `channel`, while `read channel numChars` reads up to `numChars` characters (or bytes in binary mode):

```tcl
set all [read -nonewline $fh]
```

Passing `-nonewline` strips a single trailing newline if present.

## Writing: `puts` and `flush`

`puts ?-nonewline? ?channel? string` writes `string` to `channel` (defaulting to `stdout`).
Output is buffered by default; `flush channel` forces any buffered data out to the operating system immediately, and `close channel` flushes automatically before closing.

## The `chan` Command

`chan` is the modern umbrella command for channel operations.

### `chan configure`

`chan configure channel ?option ?value ...??` inspects or changes channel options:

- `-encoding name`: sets the character encoding (for example, `utf-8`, `iso8859-1`, `ascii`).
- `-profile mode`: controls how Tcl 9 handles invalid byte sequences or unencodable characters (`strict`, `tcl8`, or `replace`).
  Tcl 9 defaults to `-encoding utf-8 -profile strict`, so malformed UTF-8 raises an error rather than silently substituting characters.
- `-translation mode`: controls end-of-line translation (`auto`, `lf`, `crlf`, `cr`, or `binary`).
  Setting `-translation binary` also sets `-encoding iso8859-1` and disables EOF character handling, making the channel read and write raw bytes.

```tcl
chan configure $fh -encoding utf-8 -profile strict -translation lf
```

### `chan seek` and `chan tell`

`chan tell channel` returns the current byte offset in `channel`, and `chan seek channel offset ?origin?` moves the position relative to `start` (default), `current`, or `end`:

```tcl
set pos [chan tell $fh]
chan seek $fh 0 start
```

### `chan copy`

`chan copy inChan outChan ?-size size?` copies data directly between two channels without loading the entire stream into a Tcl string, returning the number of bytes or characters copied:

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

Use nested `try ... finally` blocks rather than opening both files before a single `try`:

- If opening `dest.bin` fails, the outer `finally` still closes `source.bin` instead of leaking it.
- If `close $out` raises an error while flushing, the outer `finally` still closes `source.bin`.
