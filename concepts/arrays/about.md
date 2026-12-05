# Arrays

Tcl arrays are associative hash tables (string key to value) implemented at the variable level.
Each element `arr(key)` behaves like an individual variable: you can `set`, `append`, `lappend`, `incr`, and `unset` it directly.

## Array Syntax and Key Substitution

Inside `$arr(key)` or `set arr(key) value`, Tcl performs variable and command substitution on `key`, but not word splitting:

```tcl
set fruit "red apple"
set qty($fruit) 4
puts $qty($fruit)
# => 4
```

Avoid quoting keys inside parentheses (`$qty("red apple")` looks up a key whose name literally includes the double-quote characters!).
If you want to interpolate an array element immediately before letters or digits, wrap the whole reference in braces: `${qty(red apple)}kg`.

## Core `array` Subcommands

- `array set arrName list` -- populates `arrName` from an even-length key-value list. Calling `array set arrName {}` creates an empty array if `arrName` does not exist yet.
- `array get arrName ?pattern?` -- exports matching entries as a flat key-value list (order is unspecified).
- `array names arrName ?mode? ?pattern?` -- returns matching keys (`-exact`, `-glob`, or `-regexp`; default `-glob`).
- `array size arrName` -- returns the number of elements (`0` if `arrName` does not exist).
- `array exists arrName` -- returns `1` if `arrName` is an array, `0` if it is a scalar or does not exist.
- `array unset arrName ?pattern?` -- deletes matching elements, or deletes the entire array variable when `pattern` is omitted.
- `array default set arrName value` (Tcl 9 / 8.7) -- sets a default value returned when reading a missing key via `$arrName(missing)`.

## Debugging with `parray` and the Global `env` Array

`parray arrName ?pattern?` prints each matching element of `arrName` sorted by key to standard output -- handy during interactive debugging in `tclsh`.

Tcl exposes process environment variables through the built-in global array `env`:

```tcl
global env
if {[info exists env(HOME)]} {
    puts $env(HOME)
}
```

Modifying `env(VAR)` updates the environment inherited by child processes launched from Tcl.

## Passing Arrays and Choosing Between `array` and `dict`

Because arrays are not values, you cannot write `return $myArray` or pass `$myArray` as a procedure argument.
Instead, you either:

1. Convert between array and list/dict with `array get` and `array set`, or
2. Pass the array's **name** and link it in the callee with `upvar`.

In modern Tcl (8.5+ and 9.x), prefer `dict` for structured data that flows through procedures by value or needs nesting, and use `array` for local mutable tables, `env`, or variable-backed bindings (such as `-textvariable` or `vwait`).
