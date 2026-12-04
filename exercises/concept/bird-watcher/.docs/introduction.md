# Introduction

## Loops

Tcl provides `while` for condition-driven loops, `for` for counter-driven loops, and `foreach` for iterating over list elements, along with `break` and `continue` to control iteration flow.
Like `if`, loops in Tcl are ordinary commands whose condition expressions and script bodies are passed as braced arguments.

### `while`

The `while` command repeatedly evaluates a script body as long as its boolean condition evaluates to true:

```tcl
set n 1
set power 0

while {$n < 100} {
    set n [expr {$n * 2}]
    incr power
}

puts "$n (2^$power)"
# => 128 (2^7)
```

Key rules for `while`:

- **Always brace the condition**: Write `while {$n < 100}`, never `while $n < 100` or `while "$n < 100"`.
  If the condition is not braced, Tcl substitutes `$n` once before `while` runs, turning the condition into a constant expression and creating an infinite loop.
- **No `[expr {...}]` wrapper needed**: `while` already evaluates its condition using `expr` rules, just like `if`.

### `for`

The `for` command implements a C-style loop using four braced arguments -- `for start test next body`:

```tcl
set sum 0

for {set i 1} {$i <= 5} {incr i} {
    incr sum $i
}

puts $sum
# => 15
```

Pay attention to how each argument is evaluated:

- `start` (`{set i 1}`) is a **Tcl script** executed once before the loop begins.
- `test` (`{$i <= 5}`) is an **`expr` boolean expression** checked before each iteration.
- `next` (`{incr i}`) is a **Tcl script** executed after each iteration.
- `body` is a **Tcl script** executed whenever `test` is true.

### `foreach`

To iterate directly over the elements of a list in order, use `foreach varName list body`:

```tcl
set scores {10 20 15}
set total 0

foreach score $scores {
    incr total $score
}

puts $total
# => 45
```

Key rules for `foreach`:

- The first argument (`score`) is a **variable name** (no `$`), while the second argument (`$scores`) is the **list value**.
- Prefer `foreach` over an index-based `for` loop whenever you simply want to visit every element of a list.
  (`foreach` also supports multi-variable and multi-list iteration, which will be covered in a later concept.)

### `break` and `continue`

Inside any loop body, `continue` skips the rest of the current iteration, and `break` exits the innermost loop immediately:

```tcl
set total 0

foreach n {3 4 6 5 8 2} {
    if {$n % 2 == 0} {
        continue
    }
    if {$total + $n > 10} {
        break
    }
    incr total $n
}

puts $total
# => 8
```

In a `for` loop, `continue` still executes the `next` script before re-evaluating `test`; in `foreach`, it advances directly to the next element.
`while`, `for`, and `foreach` always return the empty string `""`.
