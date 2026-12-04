# Introduction

## Substrings

Tcl provides `string` subcommands to locate substrings by codepoint index and to build modified strings by replacing or inserting text at specific positions.
Because Tcl strings are immutable, these commands return a new string without modifying any variable in place.

### Finding Substrings (`string first`, `string last`)

`string first` and `string last` search for an exact substring (`needle`) inside another string (`haystack`) and return a zero-based index, or `-1` if `needle` is not found:

- `string first needle haystack ?startIndex?` searches forward from `startIndex` (default `0`).
- `string last needle haystack ?lastIndex?` searches backward from `lastIndex` (default `end`) and returns the starting index of the last complete match.

```tcl
set path "/var/log/app/server.log"

puts [string first "/" $path]
# => 0

puts [string first "/" $path 1]
# => 4

puts [string last "/" $path]
# => 12

puts [string first ".tmp" $path]
# => -1
```

### Replacing Ranges (`string replace`)

`string replace string first last ?newstring?` returns a new string with the **inclusive** range from `first` through `last` replaced by `newstring`.
If you omit `newstring`, Tcl deletes the characters in that range:

```tcl
set version "release-v1-beta"

puts [string replace $version 8 9 "v2"]  ;# replaces "v1"
# => release-v2-beta

puts [string replace $version 10 end]    ;# deletes "-beta"
# => release-v1
```

### Inserting Text (`string insert`)

Introduced in Tcl 9.0, `string insert string index insertString` returns a new string with `insertString` inserted immediately **before** `index`:

```tcl
set host "example.com"

puts [string insert $host 0 "api."]
# => api.example.com

puts [string insert $host end ":8080"]
# => example.com:8080

puts [string insert "v10" 2 "."]
# => v1.0
```

Notice that in `string insert`, `end` refers to the position **after** the last character, so `string insert $str end $suffix` appends `$suffix` to the end of `$str`.
