# Introduction

## Numbers

In Tcl, numbers work like any other value and print as strings, while Tcl stores an internal numeric representation for fast arithmetic.
Tcl supports two primary numeric types: **arbitrary-precision integers** and **double-precision floating-point numbers**.

### Integers and Floating-Point Literals

Integers grow automatically to arbitrary precision, so integer arithmetic never silently overflows.
Floating-point numbers follow IEEE 754 double precision (`3.14`, `1.5e-3`).
In Tcl 9, you can use underscores (`_`) between digits for readability, and integer prefixes for binary (`0b`), octal (`0o`), decimal (`0d`), and hexadecimal (`0x`):

```tcl
set million 1_000_000
set mask 0b1111_0000
set rate 89.5
```

### Evaluating Arithmetic with `expr`

Tcl commands treat bare words like `2 + 3` as plain strings unless evaluated by an expression command.
Use `expr` with a **braced** expression (`expr {...}`) to perform arithmetic:

```tcl
set width 12
set height 5
set area [expr {$width * $height}]
puts $area
# => 60
```

Common arithmetic operators include `+`, `-`, `*`, `/` (division), `%` (modulo), and `**` (exponentiation).

Always wrap the expression in braces (`{...}`).
Braces stop the outer Tcl parser from substituting `$` and `[...]` before `expr` runs, and `expr` then performs those substitutions safely itself -- avoiding subtle bugs and letting `expr` run faster.

#### Integer vs. Floating-Point Division

If both operands to `/` are integers, Tcl performs integer division (rounding down toward negative infinity).
If either operand is a floating-point number (or converted with `double()`), Tcl performs floating-point division:

```tcl
puts [expr {7 / 2}]
# => 3

puts [expr {7.0 / 2}]
# => 3.5

puts [expr {double($width) / $height}]
# => 2.4
```

### Math Functions

Inside `expr`, Tcl provides built-in math functions such as `abs()`, `floor()`, `ceil()`, `round()`, `int()`, `double()`, `sqrt()`, `min()`, and `max()`:

```tcl
puts [expr {ceil(4.2)}]
# => 5.0

puts [expr {int(floor(4.9))}]
# => 4

puts [expr {round(4.5)}]
# => 5

puts [expr {max(10, 25, 18)}]
# => 25
```

Note that `floor()` and `ceil()` return floating-point values (such as `5.0`), whereas `int()` and `round()` return integers.

### Incrementing Variables In Place (`incr`)

To add an integer to a variable in place, use `incr` with the variable's **name** (not `$var`):

```tcl
set days 0
incr days
# => returns 1

incr days 5
# => returns 6

incr days -2
# => returns 4
```

`incr` defaults to adding `1`, updates the variable (initializing it from `0` if it does not yet exist), and returns the new integer value.
