# Introduction

## Arrays

In Tcl, an **array** is an associative map from string keys to values -- not a fixed-size integer-indexed sequence like in C or Java.
Unlike lists and dictionaries, a Tcl array is a collection of variables rather than a single value, so you mutate it in place and convert it to a list with `array get` when you want to return or pass its contents as a value.

### Creating and Accessing Array Elements

You can create or update an array element directly with `set`, or populate multiple key-value pairs at once with `array set`:

```tcl
set prices(apple) 120
set prices(banana) 80

array set stock {
    apple  10
    banana 25
    cherry 15
}

puts $stock(apple)
# => 10
```

Keys are arbitrary strings (no quotes needed inside `(...)` unless the key contains spaces or special characters, and variables inside `(...)` such as `$stock($item)` are substituted).

### Inspecting and Exporting Arrays (`array`)

The `array` command provides subcommands to inspect, export, and update arrays:

- `array exists arrName` -- returns `1` if `arrName` is an array variable, `0` otherwise.
- `array size arrName` -- returns the number of elements in `arrName`.
- `array names arrName ?pattern?` -- returns a list of keys in `arrName` (optionally filtered by a pattern).
- `array get arrName ?pattern?` -- returns a flat alternating `{key value key value ...}` list of the array's entries.
- `array set arrName list` -- merges key-value pairs from `list` into `arrName` (creating `arrName` if it does not exist).
- `array unset arrName ?pattern?` -- removes matching elements (or the entire array if no pattern is given).

```tcl
array set counts {b 2 a 1 c 3}
puts [lsort [array names counts]]
# => a b c
puts [array get counts a]
# => a 1
```

To check whether a single key exists, use `info exists arr(key)` -- it returns `1` if the key is present and `0` otherwise:

```tcl
puts [info exists counts(a)]
# => 1
puts [info exists counts(z)]
# => 0
```

### Array vs. Dict

Because a Tcl array is a variable rather than a value, `$arr` alone is a syntax error ("can't read ... variable is array").
Use `array` when you want a mutable, variable-backed lookup table (such as Tcl's built-in global `env` array), and use `dict` (or `array get` lists) when you need a first-class value that can be passed to and returned from procedures directly.
