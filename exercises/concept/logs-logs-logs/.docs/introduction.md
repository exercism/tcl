# Introduction

## String Formatting

Tcl provides `format` and `scan` for C-style text formatting and parsing, as well as `binary format` and `binary scan` for packing and unpacking raw byte sequences.

### Formatting Strings with `format`

`format formatString ?arg arg ...?` builds a formatted string by substituting each conversion specifier in `formatString` with the corresponding argument:

```tcl
puts [format "%-8s | %04d | %0.2f" "alice" 7 3.14159]
# => alice    | 0007 | 3.14

puts [format "0x%04X" 255]
# => 0x00FF
```

Common conversion specifiers include:

- `%s` -- string value
- `%d` -- signed decimal integer
- `%f` -- floating-point number
- `%x` and `%X` -- lowercase and uppercase hexadecimal integer

Flags and width modifiers control padding and alignment:

- `-` left-aligns within the field width (`%-8s`).
- `0` pads numeric fields with leading zeros (`%04d`).
- `.precision` sets decimal places for `%f` (`%0.2f`) or maximum characters for `%s` (`%.5s`).

Positional specifiers (`%1$s`, `%2$d`) let you reorder or reuse arguments.
Brace the format string so Tcl does not treat `$1` as a variable substitution:

```tcl
puts [format {%2$s %1$s (%1$d)} 42 "Answer:"]
# => Answer: 42 (42)
```

### Parsing Strings with `scan`

`scan string formatString ?varName varName ...?` extracts values from `string` according to `formatString` and stores them into the named variables (passed without `$`).
It returns the number of conversions performed, or `-1` if the input ends before any conversion succeeds:

```tcl
set count [scan "2026-04-15 14:30" "%d-%d-%d %d:%d" y m d hh mm]
puts "count=$count y=$y m=$m d=$d hh=$hh mm=$mm"
# => count=5 y=2026 m=4 d=15 hh=14 mm=30
```

In addition to `%d`, `%f`, and `%s` (which reads non-whitespace characters), `scan` supports character-set specifiers:

- `%[chars]` matches one or more characters from `chars`.
- `%[^chars]` matches one or more characters **not** in `chars`.

Always brace format strings containing `%[...]` so Tcl does not evaluate `[...]` as command substitution:

```tcl
set line {[WARN] 404 /api/v1/items}
set n [scan $line {[%[^]]] %d %s} level code path]
puts "n=$n level=$level code=$code path=$path"
# => n=3 level=WARN code=404 path=/api/v1/items
```

Use `%*` (such as `%*s` or `%*d`) to match and discard a field without assigning it to a variable.

### Packing Binary Data with `binary format`

`binary format formatString ?arg arg ...?` packs Tcl values into a raw byte sequence according to `formatString`:

```tcl
set pkt [binary format "cu S a4" 1 512 "LOG"]
puts [string length $pkt]
# => 7
```

Here, `cu` takes 1 byte, `S` takes 2 bytes, and `a4` NUL-pads `"LOG"` to 4 bytes, producing 7 bytes in total.

Common binary format specifiers include:

- `c` / `cu` -- 8-bit integer (signed / unsigned)
- `s` / `S` -- 16-bit integer (little-endian / big-endian)
- `i` / `I` -- 32-bit integer (little-endian / big-endian)
- `w` / `W` -- 64-bit integer (little-endian / big-endian)
- `a` / `A` -- fixed-length byte string (padded with NUL bytes for `a`, or spaces for `A`)
- `H` / `h` -- hexadecimal digits (high-nibble first / low-nibble first)

Follow a specifier with a count (such as `a4` or `cu2`) or `*` to consume multiple elements.

### Unpacking Binary Data with `binary scan`

`binary scan string formatString ?varName varName ...?` extracts binary fields from `string` into the named variables and returns the number of fields converted:

```tcl
set bcount [binary scan $pkt "cu Su A4" ver port tag]
puts "bcount=$bcount ver=$ver port=$port tag=$tag"
# => bcount=3 ver=1 port=512 tag=LOG
```

Append `u` to integer specifiers (`cu`, `su`, `Su`, `iu`, `Iu`, `wu`, `Wu`) when unpacking unsigned values; otherwise Tcl sign-extends them.
When unpacking strings, `A` strips trailing spaces and NUL bytes, whereas `a` preserves the exact byte length.
