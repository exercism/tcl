# Lambdas and `apply`

`apply` executes an anonymous procedure (a lambda expression) without binding a command name in any namespace.
Because a Tcl lambda is a plain list, it can be passed as an argument, stored in data structures, and compiled to bytecode just like a `proc`.

## Anatomy of a Lambda

A lambda expression is a 2-element or 3-element list:

```text
{argList body ?namespace?}
```

- `argList` -- parameter specification, identical to `proc` (supporting required parameters, `{name default}` pairs, and `args`).
- `body` -- Tcl script evaluated in a fresh local stack frame; the last command's result (or `return`) becomes the return value.
- `namespace` -- optional namespace in which `body` executes (defaults to the global namespace `::`).

```tcl
set greet {{name {greeting "Hello"}} {
    return "$greeting, $name!"
}}

puts [apply $greet "Tcl"]
# => Hello, Tcl!
```

Unlike closures in lexical-scoping languages, a Tcl lambda does **not** automatically capture variables from the surrounding procedure frame.
If a lambda needs extra configuration values, either pass them as parameters or build the lambda with `list` (for example, `list {x} [list expr [list \$x > $threshold]]`).

## Command Prefixes and `lsort -command`

Many Tcl commands accept a **command prefix** (such as `lsort -command`, `chan event`, or `after`) to which they append extra arguments before invoking it.
Because `apply` takes the lambda as its first argument, `[list apply $lambda]` forms a valid command prefix:

```tcl
set byLengthDesc {{a b} {
    expr {[llength $b] - [llength $a]}
}}

puts [lsort -command [list apply $byLengthDesc] {{1} {1 2 3} {1 2}}]
# => {1 2 3} {1 2} 1
```

## Functional Pipelines with `lmap` and `lfilter`

Combining `apply` with `lmap` and Tcl 9.1's `lfilter` lets you pass transformations and predicates as first-class values to generic pipeline helpers:

```tcl
proc applyAll {items pred xform} {
    set kept [lfilter x $items {apply $pred $x}]
    return [lmap x $kept {apply $xform $x}]
}

puts [applyAll {1 -2 3 -4 5} {{n} {expr {$n > 0}}} {{n} {expr {$n * 10}}}]
# => 10 30 50
```

## Prefix Matching with `tcl::prefix`

Tcl's built-in `tcl::prefix` ensemble provides standard prefix-matching utilities used by Tcl's own commands:

- `tcl::prefix match ?options? table string` -- returns the unique exact or unambiguous prefix match from `table`, or raises an error listing valid choices.
- `tcl::prefix all table string` -- returns a list of all elements in `table` that begin with `string`.
- `tcl::prefix longest table string` -- returns the longest common prefix of all matching elements in `table`.

Useful options for `tcl::prefix match` include `-exact` (disable prefix abbreviation), `-message type` (customize the error noun, default `"option"`), and `-error opts`.
