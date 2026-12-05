# Introduction

## Namespaces

By default, procedures and top-level variables in Tcl live in the global namespace (`::`).
As programs grow, putting everything in `::` risks name collisions.
Namespaces group related commands and variables into separate scopes, much like modules or packages in other languages.

### Creating a Namespace (`namespace eval`)

Use `namespace eval name script` to create a namespace (if it does not already exist) and evaluate `script` inside it:

```tcl
namespace eval math {
    proc double {x} {
        return [expr {$x * 2}]
    }
}

puts [math::double 21]
# => 42
```

Inside `namespace eval`, `proc` defines commands in that namespace rather than in `::`.
Outside the namespace, you call the command by qualifying its name with `::`, such as `math::double` or `::math::double`.
If you call `namespace eval` again with the same name, Tcl reopens the existing namespace and evaluates the new script in it.

### Namespace Variables (`variable`)

Use `variable` inside `namespace eval` to declare a namespace-scoped variable, and use `variable` inside a `proc` to link to that namespace variable:

```tcl
namespace eval counter {
    variable value 0

    proc next {} {
        variable value
        incr value
        return $value
    }
}

puts [counter::next]
# => 1
puts [counter::next]
# => 2
```

Inside a `proc`, `variable value` links the local name `value` to `counter::value` -- the variable in the namespace where the procedure is defined, not the caller's namespace.

### Exporting Commands and Ensembles

Instead of forcing callers to type `math::double` or `counter::next`, you can expose a namespace as a single command with subcommands (just like `string` or `dict`) using `namespace export` and `namespace ensemble create`:

```tcl
namespace eval math {
    namespace export double square
    namespace ensemble create

    proc double {x} {
        return [expr {$x * 2}]
    }

    proc square {x} {
        return [expr {$x * $x}]
    }

    proc helper {x} {
        return [expr {$x + 1}]
    }
}

puts [math double 5]
# => 10
puts [math square 5]
# => 25
```

Only exported commands become subcommands of the `math` ensemble; `helper` stays private to the namespace (`math::helper`).
You can list multiple commands in `namespace export` or pass `*` to export all commands in the namespace.

### Importing and Current Namespace

You can also bring another namespace's exported commands directly into the current scope with `namespace import`:

```tcl
namespace import math::double
puts [double 7]
# => 14
```

Inside a namespace or procedure, `namespace current` returns the fully qualified name of the current namespace (for example, `::math` or `::`).
