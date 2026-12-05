# Introduction

## Argument Expansion

In Tcl, every word in a command is passed as a single argument, even if that word holds a list.
When you have a list of values or optional flags that you want to pass as **separate** arguments to a command, prefix the word with `{*}`.

### Expanding a List with `{*}`

The `{*}` syntax (Rule 5 of the Dodekalogue) tells Tcl to split the word into its list elements and pass each element as its own argument:

```tcl
set items {b c d}
puts [list a $items e]
# => a {b c d} e
puts [list a {*}$items e]
# => a b c d e
```

Without `{*}`, `$items` is a single argument `{b c d}`.
With `{*}`, Tcl expands `$items` into three separate arguments `b`, `c`, and `d`.

### Common Uses of `{*}`

#### Appending or Inserting Multiple Elements

Commands like `lappend` and `linsert` accept multiple element arguments at the end:

```tcl
set colors {red green}
set more {blue "sky blue"}
lappend colors {*}$more
puts $colors
# => red green blue {sky blue}
```

Notice that `"sky blue"` stays a single element because `{*}` expands by list structure, not by splitting on spaces.

#### Passing Optional Flags Dynamically

When a list is empty (`{}`), `{*}` expands to **zero** arguments:

```tcl
set nums {3 1 4 2}
set flags {}
puts [lsort {*}$flags $nums]
# => 1 2 3 4

set flags {-decreasing}
puts [lsort {*}$flags $nums]
# => 4 3 2 1
```

If you wrote `lsort $flags $nums` without `{*}` when `flags` is empty, `lsort` would receive an empty string `""` as an invalid option and raise an error.

#### Dispatching Commands

You can also use `{*}` on the command word itself when the command and its arguments are stored in a list:

```tcl
set cmd {lrange {10 20 30 40} 1 2}
puts [{*}$cmd]
# => 20 30
```

### Avoiding `eval`

Before `{*}` was added to Tcl, programmers often used `eval` to flatten lists into arguments (`eval lappend colors $more`).
That pattern breaks whenever an element contains spaces, `$`, or `[...]` because `eval` re-parses strings as Tcl scripts, creating subtle bugs and injection risks.
Always prefer `{*}` over `eval` for passing list elements as arguments.
