# Introduction

## Procedures

In Tcl, procedures are commands created at runtime with `proc`:

```tcl
proc name {param1 param2} {
    # body
}
```

Beyond fixed positional parameters, `proc` supports default parameter values, variadic arguments via `args`, early `return` for guard clauses, and runtime inspection with `info`.

### Positional Parameters

By default, every name in the parameter list is a required positional parameter, matched left to right when the procedure is called:

```tcl
proc rectangle_area {width height} {
    return [expr {$width * $height}]
}

puts [rectangle_area 4 5]
# => 20
```

Calling `rectangle_area` with fewer or more than two arguments raises a `wrong # args` error.

### Default Parameter Values

To give a parameter a default value, wrap the parameter name and its default in braces as a two-element list `{paramName defaultValue}`:

```tcl
proc greet {name {greeting "Hello"}} {
    return "$greeting, $name!"
}

puts [greet "Ada"]
# => Hello, Ada!

puts [greet "Ada" "Welcome"]
# => Welcome, Ada!
```

Place parameters with defaults after all required parameters so callers can omit them from right to left.

### Variadic Procedures (`args`)

When the **last** parameter in the parameter list is literally named `args`, Tcl collects any remaining arguments into a list bound to `args`:

```tcl
proc sum_all {args} {
    set total 0
    # `foreach` visits each element in the list `$args` one by one
    foreach n $args {
        incr total $n
    }
    return $total
}

puts [sum_all]
# => 0

puts [sum_all 3 5 7]
# => 15
```

You can combine required parameters, default parameters, and `args` in the same signature:

```tcl
proc format_entry {label {sep ": "} args} {
    return "$label$sep$args"
}

puts [format_entry "Tags" " -> " tcl 9 procs]
# => Tags -> tcl 9 procs
```

If the caller passes no extra arguments, `args` is the empty list `{}`.

### Early `return`

A procedure implicitly returns the result of the last command executed in its body.
Use `return` to exit early -- for example, in guard clauses or as soon as a loop finds a match:

```tcl
proc safe_divide {a b} {
    if {$b == 0} {
        return "cannot divide by zero"
    }
    expr {double($a) / $b}
}

puts [safe_divide 10 0]
# => cannot divide by zero
```

Calling `return` with no value returns the empty string `""`.

### Inspecting Parameters (`info args` and `info default`)

Tcl lets you inspect a procedure's signature at runtime using the `info` command.
This is useful for tools that work on other procedures, such as generating usage messages or wrapping a command with logging.
The two subcommands for parameters are:

- `info args procName` returns a list of the procedure's parameter names in order.
- `info default procName argName varName` checks whether `argName` has a default value; if it does, it stores that value in the variable named `varName` (passed without `$`) and returns `1`, otherwise it stores `""` and returns `0`.

```tcl
proc connect {host {port 443} args} {
    return "$host:$port ($args)"
}

puts [info args connect]
# => host port args

if {[info default connect port default_port]} {
    puts "Default port is $default_port"
}
# => Default port is 443
```
