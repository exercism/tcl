# Introduction

## Strings and Lists

Tcl provides dedicated commands for converting between strings and lists (`split` and `join`) and for performing multi-pattern string substitutions (`string map`).

### Splitting Strings into Lists (`split`)

`split string ?splitChars?` divides `string` into a list wherever any character from `splitChars` appears:

```tcl
set record "alice:admin:active"
set fields [split $record ":"]
puts $fields
# => alice admin active

puts [llength $fields]
# => 3
```

`splitChars` is a **character set**, not a multi-character delimiter.
Every character in `splitChars` acts as an independent separator, and adjacent separators produce empty `{}` elements:

```tcl
puts [split "a::b" ":"]
# => a {} b

puts [split "a, b; c" ",; "]
# => a {} b {} c
```

If you omit `splitChars`, `split` splits on any whitespace character.
Each whitespace character is a separator on its own, not a run of whitespace, so consecutive whitespace characters produce empty elements:

```tcl
puts [split "a   b"]
# => a {} {} b

puts [llength [split "a   b"]]
# => 4
```

If you pass an empty string `""` as `splitChars`, `split` splits `string` into a list of individual characters:

```tcl
puts [split "café" ""]
# => c a f é
```

### Joining Lists into Strings (`join`)

`join list ?joinString?` combines the elements of `list` into a single string separated by `joinString` (which defaults to a single space `" "`):

```tcl
set parts [list "2026" "04" "15"]
puts [join $parts "-"]
# => 2026-04-15

puts [join $parts]
# => 2026 04 15

puts [join [list "a" "b" "c"] ""]
# => abc
```

Unlike `split`, `joinString` can be any multi-character string (for example `", "` or `" -- "`).

### Single-Pass Substitution (`string map`)

`string map ?-nocase? mapping string` replaces substrings according to `mapping`, a key-value list of `{old1 new1 old2 new2 ...}` pairs:

```tcl
set raw "host=<USER>&role=<ROLE>"
set clean [string map {"<USER>" "alice" "<ROLE>" "admin"} $raw]
puts $clean
# => host=alice&role=admin
```

`string map` scans `string` in a **single pass** from left to right and never re-scans replacement text:

```tcl
puts [string map {"a" "b" "b" "c"} "abc"]
# => bcc
```

Pass `-nocase` to match keys case-insensitively:

```tcl
set map {"token" "token=REDACTED" "secret" "***"}
puts [string map -nocase $map "TOKEN SECRET"]
# => token=REDACTED ***
```
