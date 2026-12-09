# Introduction

## Uplevel and Control Structures

In Tcl, control structures like `if`, `while`, and `foreach` are ordinary commands that take script blocks as arguments.
Using `uplevel`, you can write your own control-flow commands -- such as resource wrappers, retry helpers, and custom loops -- that evaluate caller-supplied scripts directly in the caller's stack frame.

### Evaluating Scripts in an Enclosing Frame (`uplevel`)

`uplevel ?level? arg ?arg ...?` evaluates a script in an enclosing call frame rather than the current procedure's local frame.
Any variables read or written by the script belong to that target frame:

```tcl
proc run_twice {body} {
    uplevel 1 $body
    uplevel 1 $body
}

set count 0
run_twice {
    incr count
}
puts $count
# => 2
```

Because `run_twice` passes `1`, `$body` runs in the caller's frame where `count` lives.
Always specify an explicit level (usually `1` for the immediate caller, or `#0` for the global frame) so a script starting with a number is not misinterpreted as a level.

### Building Resource Wrappers

Combining `uplevel` with `try ... finally` lets you build `with`-style resource wrappers that guarantee cleanup even when the body raises an error or returns early:

```tcl
proc with_env {varName tempValue body} {
    upvar 1 $varName target
    set hadOld [info exists target]
    if {$hadOld} {
        set oldValue $target
    }
    set target $tempValue
    try {
        uplevel 1 $body
    } finally {
        if {$hadOld} {
            set target $oldValue
        } else {
            unset target
        }
    }
}

set mode "production"
with_env mode "test" {
    puts "inside: $mode"
}
puts "outside: $mode"
# => inside: test
# => outside: production
```

### Handling `break`, `continue`, and `return`

Every Tcl script exits with a numeric return code: `0` (`ok`), `1` (`error`), `2` (`return`), `3` (`break`), or `4` (`continue`).
When a caller puts `return`, `break`, or `continue` inside a script passed to `uplevel`, your custom command may need to decide whether to handle that code locally or propagate it outward.

Use `catch {uplevel 1 $body} result opts` to capture both the result and the return options dictionary (`-code`, `-level`, `-errorinfo`, and so on):

```tcl
proc repeat {n body} {
    for {set i 0} {$i < $n} {incr i} {
        set code [catch {uplevel 1 $body} result opts]
        switch -- $code {
            0 - 4 {
                # 0 = ok, 4 = continue: proceed to next iteration
            }
            3 {
                # 3 = break: exit this custom loop cleanly
                break
            }
            default {
                # 1 = error, 2 = return, or other codes: propagate to caller
                dict incr opts -level
                return -options $opts $result
            }
        }
    }
}
```

Because `opts` is a key-value dictionary (covered in detail in the dictionaries concept), `dict incr opts -level` adds `1` to its `-level` entry.
You need to increment `-level` whenever `$code` is non-zero (`1`, `2`, `3`, `4`, or a custom code) and you want that signal to take effect in the caller's frame rather than inside your wrapper procedure:

- For `return` (`2`), `catch` captures `-code 0 -level 1`; without incrementing `-level`, `return -options $opts $result` would only return from `repeat`, not from `repeat`'s caller.
- For `break` (`3`), `continue` (`4`), and `error` (`1`), `catch` captures `-level 0`; incrementing `-level` to `1` tells `return -options $opts $result` to exit the wrapper cleanly and trigger the `break`, `continue`, or `error` in the caller's scope.
- For `0` (`ok`), do **not** increment `-level`, so the wrapper returns `$result` normally.

### Tail-Call Optimization (`tailcall`)

`tailcall command ?arg ...?` replaces the current procedure's stack frame with a call to `command` and returns immediately from the enclosing procedure.
Because it reuses the current stack frame instead of pushing a new one, `tailcall` prevents stack overflow in tail-recursive procedures and keeps wrapper commands transparent to `upvar 1` and `uplevel 1`:

```tcl
proc countdown {n {acc {}}} {
    if {$n <= 0} {
        return $acc
    }
    lappend acc $n
    tailcall countdown [expr {$n - 1}] $acc
}

puts [countdown 5]
# => 5 4 3 2 1
```
