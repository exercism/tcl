# Basics

Tcl (Tool Command Language) has a remarkably uniform syntax: every statement is a command followed by zero or more space-separated arguments.

```tcl
command arg1 arg2
```

Commands are separated by newlines or semicolons (`;`).
Even variable assignment, procedure definitions, and control flow are just commands.

## Variables (`set`)

Use the `set` command to assign a value to a variable.
To read a variable's value, prefix its name with `$`.

```tcl
set name "Tcl"
puts "Hello, $name!"
```

In this snippet, `set` assigns `"Tcl"` to `name`, and `$name` substitutes that value into the argument passed to `puts`.

## Output (`puts`)

The `puts` command prints a string followed by a newline to standard output.

```tcl
puts "Hello, World!"
```

## Procedures (`proc` and `return`)

Tcl uses the term "procedure" where other languages use a term like function or subroutine.
Define reusable procedures with `proc`, which takes a name, a space-separated parameter list in braces (`{}` if there are no parameters), and a body in braces.

```tcl
proc greet {name} {
    return "Hello, $name!"
}

puts [greet "Ada"]
```

Square brackets `[...]` perform command substitution: Tcl runs `greet "Ada"` and substitutes its return value into the `puts` command.

Use `{}` for a procedure with no parameters, and separate multiple parameter names with spaces rather than commas:

```tcl
proc version {} {
    return "1.0"
}

proc full_name {first last} {
    return "$first $last"
}
```

A procedure automatically returns the result of its last executed command, so `return` is optional at the end of a procedure body.
Use `return` when you want to exit early or make the return value explicit.

## Arithmetic (`expr`)

Tcl does not evaluate mathematical expressions directly: as with everything else in Tcl, arithmetic is done by a command.
That command is `expr`.
Wrap the expression in braces (`{...}`) so Tcl evaluates it cleanly.

```tcl
set sum [expr {1 + 2 + 3}]
```

## Interactive Shell Versus Scripts

Running `tclsh` with no arguments starts an interactive shell: a prompt where you type one command at a time and see the result immediately.
It is a handy way to experiment with a command, check what a piece of syntax does, or look up a value before you put it into a script.

In an interactive `tclsh` session, the result of each command is echoed back to you.
In a script, nothing is printed unless you call `puts`:

```tcl
expr {6 * 7}         ;# interactive: prints 42; in a script: nothing
puts [expr {6 * 7}]  ;# prints 42 in both
```

## Comments (`#`)

A `#` starts a comment, but only where Tcl expects a command name -- at the start of a line or after a semicolon.

```tcl
# This is a valid comment.
set x 42 ;# This inline comment works because of the semicolon.
```
