# Introduction

## Basics

Tcl (Tool Command Language) has a remarkably uniform syntax: every statement is a command followed by zero or more space-separated arguments.

```tcl
command arg1 arg2
```

Commands are separated by newlines or semicolons (`;`).
Even variable assignment, procedure definitions, and control flow are just commands.

### Variables (`set`)

Use the `set` command to assign a value to a variable.
To read a variable's value, prefix its name with `$`.

```tcl
set name "Tcl"
puts "Hello, $name!"
```

In this snippet, `set` assigns `"Tcl"` to `name`, and `$name` substitutes that value into the argument passed to `puts`.

### Output (`puts`)

The `puts` command prints a string followed by a newline to standard output.

```tcl
puts "Hello, World!"
```

### Procedures (`proc` and `return`)

Define reusable procedures with `proc`, which takes a name, a parameter list in braces, and a body in braces.

```tcl
proc greet {name} {
    return "Hello, $name!"
}

puts [greet "Ada"]
```

Square brackets `[...]` perform command substitution: Tcl runs `greet "Ada"` and substitutes its return value into the `puts` command.

A procedure automatically returns the result of its last executed command, so `return` is optional at the end of a procedure body.
Use `return` when you want to exit early or make the return value explicit.

### Comments (`#`)

A `#` starts a comment, but only where Tcl expects a command name -- at the start of a line or immediately after a semicolon.

```tcl
# This is a valid comment.
set x 42 ;# This inline comment works because of the semicolon.
```

## Arithmetic (`expr`)

Tcl does not evaluate math expressions automatically -- use the `expr` command with braces `{...}` to perform arithmetic.
The usual C-style operators (`+`, `-`, `*`, `/`, etc.) are available, and variables can be used directly as operands inside the expression:

```tcl
set x 2
set sum [expr {$x + 3}]
```

We will learn more about `expr` in later chapters.
