# Introduction

## Variable Scope

In Tcl, each `proc` call creates its own local variable frame.
Variables defined outside a procedure are not visible inside it unless you explicitly link them using `global`, `variable`, or `upvar`.

### Accessing Global Variables (`global`)

`global varName ?varName ...?` links one or more variables in the current procedure to the global scope (`::` namespace):

```tcl
set total 100

proc addToTotal {n} {
    global total
    incr total $n
}

addToTotal 25
puts $total
# => 125
```

Without `global total`, `incr total $n` would create or update a separate local variable named `total` inside `addToTotal`.

### Namespace Variables (`variable`)

`variable name ?value? ...` declares or links a variable in the current namespace (which is the global namespace at the top level, or a named namespace once you use `namespace eval`).
Unlike `global`, `variable` can also assign an initial value in the same command:

```tcl
proc bumpCounter {} {
    variable counter
    if {![info exists counter]} {
        set counter 0
    }
    incr counter
}
```

### Call-by-Reference (`upvar`)

Tcl passes arguments by value, so a procedure cannot normally reassign a caller's variable.
`upvar ?level? otherVar myVar ?otherVar myVar ...?` creates a local alias `myVar` that points directly to `otherVar` in an enclosing stack frame (`level` defaults to `1`, the immediate caller):

```tcl
proc incrementBy {varName amount} {
    upvar 1 $varName target
    incr target $amount
}

set score 10
incrementBy score 5
puts $score
# => 15
```

Notice the pattern: the caller passes the variable **name** (`score`, without `$`), and the procedure binds `$varName` to a local alias (`target`).
You can link multiple variables in a single `upvar` call:

```tcl
proc swap {varA varB} {
    upvar 1 $varA a $varB b
    set tmp $a
    set a $b
    set b $tmp
}
```

Pass `#0` as the level (`upvar #0 $name local`) to link to a variable in the global frame regardless of call depth.

### Introspection (`info`)

Tcl's `info` command lets a procedure inspect variables, commands, and the call stack at runtime:

- `info exists varName` -- returns `1` if `varName` is defined in the current scope (including via `upvar` or `global`), or `0` otherwise.
- `info level` -- returns the current call stack depth (`0` at top level, `1` inside a top-level `proc`, `2` inside a nested call, and so on).
- `info vars ?pattern?` -- returns the names of variables visible in the current scope.
- `info commands ?pattern?` -- returns the names of commands visible in the interpreter.

Combining `upvar` with `info exists` lets you safely initialize missing caller variables:

```tcl
proc ensureDefault {varName defaultVal} {
    upvar 1 $varName v
    if {![info exists v]} {
        set v $defaultVal
    }
    return $v
}
```
