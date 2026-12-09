# Introduction

## Dynamic Evaluation

Tcl makes it easy to construct templates and commands as data and evaluate them at runtime with `subst` and `eval`.
Because strings can contain `$var` and `[command]` syntax, dynamic evaluation must be controlled carefully to prevent unintended code execution (double substitution).

### Template Substitution (`subst`)

The `subst` command performs backslash, variable, and command substitutions on a string and returns the resulting string.
All substitutions happen in the current scope.
You can disable any of these substitutions with the `-nobackslashes`, `-novariables`, and `-nocommands` options.

When expanding untrusted or user-supplied templates, pass `-nocommands` (and optionally `-nobackslashes`) so `[...]` is treated as literal text instead of running commands:

```tcl
set user "Ada"
set template {Hello, $user! Note: [not run]}

puts [subst -nocommands $template]
# => Hello, Ada! Note: [not run]
```

Without `-nocommands`, `[not run]` would be executed as a Tcl command and fail (or worse, execute arbitrary code).

### Evaluating Scripts (`eval`)

`eval ?arg ...?` concatenates its arguments with spaces and evaluates the resulting string as a Tcl script in the current scope:

```tcl
set script {
    set total 0
    foreach n {10 20 30} {
        incr total $n
    }
    set total
}

puts [eval $script]
# => 60
```

### Safe Command Building with `list`

Never build a dynamic command for `eval` (or `uplevel`) using string interpolation such as `"set $name $val"` -- if `$val` contains spaces, `$`, or `[...]`, `eval` will split words or execute substitutions inside `$val`.

Instead, build the command as a proper Tcl list using `list` (or `lappend`), and prefer `{*}` when invoking it directly:

```tcl
set target "greeting"
set value {[puts INJECTED] world}

# Safe with list + {*}:
set cmd [list set $target $value]
{*}$cmd
puts $greeting
# => [puts INJECTED] world

# Also safe with list + eval:
eval [list set $target $value]
```

Because `list` quotes each element according to Tcl's list rules, `eval [list ...]` parses `set`, `$target`, and `$value` as three exact words without re-substituting `$value`.
