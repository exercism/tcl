# Introduction

## List Iteration

Tcl's [Loops][loops] concept introduced single-variable `foreach` for visiting each element of a list.
Beyond basic `foreach`, Tcl provides multi-variable and multi-list iteration, `lmap` for transforming lists, `lfilter` (Tcl 9.1) for selecting elements, and `lseq` (Tcl 9.0) for generating numeric sequences.

### Multi-Variable and Multi-List `foreach`

A single `foreach` loop can unpack multiple consecutive elements per iteration by passing a **list of variable names** as the first argument:

```tcl
set pairs {Tcl 1988 Python 1991 Elixir 2012}

foreach {lang year} $pairs {
    puts "$lang ($year)"
}
# => Tcl (1988)
# => Python (1991)
# => Elixir (2012)
```

You can also iterate over **multiple lists in parallel** by alternating variable-list and value-list arguments:

```tcl
set langs {Tcl Python Elixir}
set levels {core track track}

foreach lang $langs level $levels {
    puts "$lang: $level"
}
# => Tcl: core
# => Python: track
# => Elixir: track
```

If one list is shorter than another, `foreach` continues until the longest list is exhausted and assigns `""` to variables from the shorter lists.

### Transforming Lists (`lmap`)

`lmap` has the same iteration syntax as `foreach`, but instead of returning `""`, it collects the result of evaluating the body on each iteration into a new list:

```tcl
set nums {1 2 3 4}
set squares [lmap n $nums {expr {$n * $n}}]
puts $squares
# => 1 4 9 16
```

Like `foreach`, `lmap` supports multiple variables per list and parallel iteration over multiple lists:

```tcl
set langs {Tcl Python Elixir}
set counts {12 45 30}

set labels [lmap lang $langs count $counts {
    set label "$lang ($count)"
}]
puts $labels
# => {Tcl (12)} {Python (45)} {Elixir (30)}
```

### Filtering Lists (`lfilter`, Tcl 9.1)

`lfilter` (added in Tcl 9.1) shares the same loop structure as `foreach` and `lmap`, but keeps only the elements for which the body script evaluates to a boolean true value:

```tcl
set nums {1 2 3 4 5 6}
set evens [lfilter n $nums {expr {$n % 2 == 0}}]
puts $evens
# => 2 4 6
```

Like `foreach` and `lmap`, `lfilter` supports multiple variables and parallel lists, always collecting values from the **first** variable:

```tcl
set tracks {tcl python elixir}
set counts {85 140 120}
puts [lfilter track $tracks count $counts {expr {$count >= 100}}]
# => python elixir
```

Notice that the body of `lfilter` is a **Tcl script**, not a bare `expr` expression, so arithmetic or comparison conditions must use `expr {...}` (or a command returning a boolean such as `string is integer`).

### Generating Numeric Sequences (`lseq`, Tcl 9.0)

`lseq` (added in Tcl 9.0) builds a list of numbers directly, replacing many `for`-loop + `lappend` patterns:

```tcl
puts [lseq 5]
# => 0 1 2 3 4

puts [lseq 1 to 5]
# => 1 2 3 4 5

puts [lseq 10 .. 2 by -2]
# => 10 8 6 4 2
```

Because `lseq` returns an ordinary Tcl list, you can pass its result directly to `foreach`, `lmap`, or `lfilter`.

[loops]: https://exercism.org/tracks/tcl/concepts/loops
