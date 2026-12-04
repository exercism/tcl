# Introduction

## String Comparison

Tcl provides dedicated string operators inside `expr` as well as subcommands under `string` for case-insensitive matching, prefix checks, and character-class validation.

### String Operators in `expr`

Inside braced expressions (`expr {...}`, `if {...}`, `while {...}`), always use Tcl's string comparison operators (`eq`, `ne`, `lt`, `gt`, `le`, `ge`) rather than numeric operators (`==`, `!=`, `<`, `>`, `<=`, `>=`) when comparing text:

```tcl
set role "admin"

puts [expr {$role eq "admin"}]
# => 1

puts [expr {"08" eq "8"}]
# => 0

puts [expr {"apple" lt "banana"}]
# => 1
```

Numeric operators like `==` attempt numeric comparison first, so `expr {"08" == "8"}` evaluates to `1`, whereas `eq` compares exact character sequences.
Ordering operators (`lt`, `gt`, `le`, `ge`) compare strings lexicographically by Unicode codepoint value.

### Comparing Strings (`string equal`, `string compare`)

When you need case-insensitive comparison or prefix comparison up to a fixed character count, use `string equal` or `string compare`:

- `string equal ?-nocase? ?-length n? s1 s2` returns `1` if the strings match and `0` otherwise.
- `string compare ?-nocase? ?-length n? s1 s2` returns `-1` if `s1` is lexicographically less than `s2`, `0` if they are equal, and `1` if `s1` is lexicographically greater than `s2` (by Unicode codepoint order unless `-nocase` is given).

```tcl
puts [string equal -nocase "TclSH" "tclsh"]
# => 1

puts [string equal -length 4 "env_prod" "env_dev"]
# => 1

puts [string compare "Beta" "alpha"]
# => -1

puts [string compare -nocase "Beta" "alpha"]
# => 1
```

### Validating Character Classes (`string is`)

`string is <class> ?-strict? ?-failindex varName? $str` returns `1` if every character in `$str` belongs to `<class>`, and `0` otherwise.
Always pass `-strict` when empty strings (`""`) should return `0`:

- `alpha`: Unicode letters
- `digit`: Unicode decimal digits
- `alnum`: Unicode letters or digits
- `wordchar`: Unicode letters, digits, or connector punctuation such as `_`
- `space`: Unicode whitespace characters
- `ascii`: 7-bit ASCII characters (`U+0000` through `U+007F`)

If you pass `-failindex varName`, Tcl stores the zero-based index of the first invalid character in `varName` whenever `string is` returns `0`:

```tcl
puts [string is wordchar -strict "user_id_2"]
# => 1

if {![string is alnum -strict -failindex badIdx "id-42"]} {
    puts "Invalid character at index $badIdx"
}
# => Invalid character at index 2
```
