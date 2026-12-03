# Introduction

## Conditionals

Tcl provides `if` for general boolean branching, `switch` for matching a value against multiple patterns, and the `?:` ternary operator inside `expr` for inline conditional values.

### `if`, `elseif`, and `else`

In Tcl, `if` is a command, not special syntax.
Its condition argument is evaluated using `expr` rules, and its body arguments are scripts wrapped in braces `{...}`:

```tcl
set speed 6

if {$speed == 0} {
    set status "stopped"
} elseif {$speed <= 4} {
    set status "slow"
} else {
    set status "fast"
}

puts $status
# => fast
```

Because `if` is a single command, its closing and opening braces must stay on the same line:

- Write `} elseif {...} {` and `} else {` on one line so Tcl does not treat the newline as the end of the `if` command.
- Always brace the condition (`if {$x > 0}` rather than `if $x > 0`) to prevent double substitution and enable bytecode compilation.
- Do not wrap subexpressions in `[expr {...}]` inside an `if` or `elseif` condition (`if {3 + 4 == 7}`, not `if {[expr {3 + 4}] == 7}`), because the condition is already evaluated just like `expr`.

`if` returns the value of whichever branch executes, or an empty string `""` if no branch runs.

### `switch`

Use `switch` when comparing a single value against multiple candidate patterns.
By default, `switch` performs exact string matching (`-exact`):

```tcl
set level 2

switch -- $level {
    1 {
        set label "low"
    }
    2 -
    3 {
        set label "medium"
    }
    default {
        set label "high"
    }
}

puts $label
# => medium
```

Key `switch` rules:

- **Use `--` before the value**: `--` marks the end of options so a value starting with `-` (such as `-1`) is not misinterpreted as a flag.
- **Fall-through with `-`**: A body of `-` shares the body of the next pattern (`2` falls through to `3` above).
- **`default` must be last**: A final `default` pattern matches anything not matched earlier.

Pass `-glob` for wildcard matching (`*`, `?`, `[abc]`) or `-regexp` for regular expressions:

```tcl
set code "ERR_404"

set category [switch -glob -- $code {
    OK_*    { string cat "success" }
    WARN_*  { string cat "warning" }
    ERR_*   { string cat "error" }
    default { string cat "unknown" }
}]

puts $category
# => error
```

Like `if`, `switch` returns the result of the executed body (or `""` if nothing matches and there is no `default`).

### Ternary Operator `?:` in `expr`

For short inline choices, `expr` supports the ternary operator `condition ? when_true : when_false`:

```tcl
set items 1
set suffix [expr {$items == 1 ? "" : "s"}]

puts "$items item$suffix"
# => 1 item
```

Only the selected branch is evaluated, and string literals inside `expr` must be quoted (`""`, `"s"`).
