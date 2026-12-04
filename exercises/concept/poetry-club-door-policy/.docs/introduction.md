# Introduction

## Strings

In Tcl, strings are immutable sequences of Unicode codepoints.
Most string operations live under the `string` command and return a new string without modifying any variable in place.

### Unicode and String Length (`string length`)

Tcl 9 represents every character -- including accented letters, symbols, and emoji -- as a single Unicode codepoint.
You can write Unicode characters directly in UTF-8 source files, or escape them with `\uXXXX` (up to 4 hex digits) and `\UXXXXXXXX` (up to 8 hex digits) inside double quotes or unbraced words:

```tcl
set word "caf\u00e9"
puts $word
# => café

puts [string length $word]
# => 4

puts [string length "🎵"]
# => 1
```

### Indexing and Slicing (`string index`, `string range`)

Tcl strings use zero-based codepoint indices:

- `string index $str $idx` returns the single character at `$idx` (or `""` if `$idx` is out of bounds).
- `string range $str $first $last` returns the substring from `$first` through `$last`, **inclusive** on both ends.

In addition to plain integers, indices can use `end` for the last character and simple `+` or `-` offsets such as `end-1` or `0+2` (with **no spaces** inside the index expression):

```tcl
set tag "release-v9"

puts [string index $tag 0]
# => r

puts [string index $tag end]
# => 9

puts [string range $tag 0 6]
# => release

puts [string range $tag end-1 end]
# => v9
```

### Trimming Characters (`string trim`, `trimleft`, `trimright`)

Use `string trim` to strip leading and trailing whitespace, or `string trimleft` and `string trimright` to strip from one side only.
If you pass an optional `chars` argument, Tcl removes any leading or trailing character that appears in `chars`:

```tcl
set raw "   hello world  \n"
puts [string trim $raw]
# => hello world

puts [string trim "---title---" "-"]
# => title
```

### Changing Case (`string toupper`, `tolower`, `totitle`)

`string toupper`, `string tolower`, and `string totitle` convert case across the entire string, or within an optional `first` and `last` index range:

```tcl
puts [string toupper "café"]
# => CAFÉ

puts [string tolower "QUIET PLEASE"]
# => quiet please

puts [string totitle "hELLO wORLD"]
# => Hello world

puts [string toupper "tcllang" 0 2]
# => TCLlang
```

Notice that `string totitle` capitalizes only the first character of the target range and lowercases all remaining characters in that range.

### Concatenating Strings (`string cat`)

In addition to double-quoted interpolation (`"$a$b"`) and in-place `append`, `string cat` concatenates any number of values directly and returns the combined string:

```tcl
set host "localhost"
set port 8080

puts [string cat "http://" $host ":" $port]
# => http://localhost:8080
```
