# Introduction

## Arrays

In Tcl, an **array** is an associative map from string keys to values -- not a fixed-size integer-indexed sequence like in C or Java.
Lists and dictionaries are single values, but a Tcl array is a collection of variables.
Each element, such as `stock(apple)`, is a variable of its own.
You change its elements in place.
To return or pass its contents, convert it to a list with `array get`.

### Creating and Accessing Array Elements

You can create or update an array element directly with `set`, or populate multiple key-value pairs at once with `array set`:

```tcl
set stock(mango) 5
set stock(kiwi) 8

array set stock {
    apple  10
    banana 25
    cherry 15
}

puts $stock(apple)
# => 10
puts $stock(mango)
# => 5
```

Keys are arbitrary strings, so don't put quotes around them: the quotes would become part of the key.
Variables inside `(...)` are substituted, so for a key containing spaces, store it in a variable and use `$stock($item)`.

To remove a single element, use `unset`.
Adding `-nocomplain` avoids an error if the key does not exist:

```tcl
set item banana
unset -nocomplain stock($item)
```

### Inspecting and Exporting Arrays (`array`)

The `array` command provides subcommands to inspect, export, and update arrays:

- `array exists arrName` -- returns `1` if `arrName` is an array variable, `0` otherwise.
- `array size arrName` -- returns the number of elements in `arrName`.
- `array names arrName ?pattern?` -- returns a list of keys in `arrName` (optionally filtered by a pattern).
- `array get arrName ?pattern?` -- returns a flat alternating `{key value key value ...}` list of the array's entries.
- `array set arrName list` -- merges key-value pairs from `list` into `arrName` (creating `arrName` if it does not exist).
- `array unset arrName ?pattern?` -- removes elements whose keys match a glob pattern, where `*` matches any characters, such as `a*` (or the entire array if no pattern is given).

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

Both map string keys to values, so why does Tcl have both?
Arrays came first, and dictionaries were added in Tcl 8.5 to provide a key-value structure that behaves like any other value.

Reading `$arr` alone raises an error: `can't read "arr": variable is array`.
Use an array for a lookup table that you update in one place.
Use a dictionary when you need to pass the data to a procedure or return it.
