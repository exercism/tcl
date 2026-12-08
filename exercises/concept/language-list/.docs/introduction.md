# Introduction

## Lists

In Tcl, a list is an ordered sequence of elements.
Tcl lists are **value-based**.
Most list commands take a list value and return a new list without modifying any variable.
The list commands `lappend` and `lset` take a **variable name** (without `$`) and update that variable in place.

### Creating Lists (`list`)

Use the `list` command to build a list from arguments, especially when any element comes from a variable or command substitution:

```tcl
set lang "Tcl"
set langs [list $lang "Python" [string totitle "elixir"]]
puts $langs
# => Tcl Python Elixir
```

For purely literal elements with no substitutions, you can also write a braced list such as `{Python Tcl Elixir}` or `{}` for an empty list.
Remember that braces suppress `$var` and `[cmd]` substitution, so use `list` whenever you need evaluated values.

### Length, Indexing, and Slicing (`llength`, `lindex`, `lrange`)

Tcl lists are zero-indexed and support index expressions such as `0`, `end`, `end-1`, and `0+2` (with no spaces):

```tcl
set langs [list "Python" "Tcl" "Elixir" "Rust"]

puts [llength $langs]
# => 4

puts [lindex $langs 1]
# => Tcl

puts [lindex $langs end]
# => Rust

puts [lrange $langs 1 2]
# => Tcl Elixir
```

- `llength $list` returns the number of elements.
- `lindex $list $idx` returns the element at `$idx`, or `""` if `$idx` is out of bounds.
- `lrange $list $first $last` returns a new list containing elements from `$first` through `$last`, **inclusive** on both ends.

### Updating Lists (`lappend`, `linsert`, `lreplace`, `lset`)

`lappend` and `lset` mutate a variable in place, while `linsert` and `lreplace` return a new list:

```tcl
set langs [list "Python" "Tcl"]

# Append in place (pass the variable name, not $langs)
lappend langs "Elixir" "Rust"
puts $langs
# => Python Tcl Elixir Rust

# Insert before index 1 (returns a new list)
set langs [linsert $langs 1 "Go"]
puts $langs
# => Python Go Tcl Elixir Rust

# Replace or delete a range (returns a new list)
set langs [lreplace $langs 1 1]
puts $langs
# => Python Tcl Elixir Rust

# Overwrite an element in place (pass the variable name)
lset langs 0 "C"
puts $langs
# => C Tcl Elixir Rust
```

Passing zero replacement elements to `lreplace` removes the range from `$first` through `$last`.

### Searching, Sorting, and Reversing (`lsearch`, `lsort`, `lreverse`)

- `lsearch` finds matching elements and defaults to **glob** (wildcard) matching (use `-exact` for literal matching, `-all` for all matches, `-inline` to return values instead of indices, and `-not` to invert the match).
- `lsort` returns a sorted copy (alphabetically by default, or pass `-integer` for numbers and `-decreasing` to sort in reverse).
- `lreverse` returns a new list with the elements in reverse order.

```tcl
set langs [list "Tcl" "Python" "Elixir" "Rust"]

puts [lsearch -exact $langs "Elixir"]
# => 2

puts [lsearch -all -inline -not -exact $langs "Python"]
# => Tcl Elixir Rust

puts [lsort $langs]
# => Elixir Python Rust Tcl

puts [lreverse $langs]
# => Rust Elixir Python Tcl
```

### Destructuring (`lassign`)

`lassign` unpacks elements of a list into one or more variables and returns any remaining unassigned elements as a list:

```tcl
set langs [list "Tcl" "Elixir" "Rust" "Go"]
set rest [lassign $langs first second]

puts $first
# => Tcl

puts $second
# => Elixir

puts $rest
# => Rust Go
```

If the list has fewer elements than variables, the extra variables are set to `""`.
