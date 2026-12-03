# Hints

## General

- Procedures are defined with [`proc`](https://www.tcl-lang.org/man/tcl9.0/TclCmd/proc.html).
- Use [`set`](https://www.tcl-lang.org/man/tcl9.0/TclCmd/set.html) to bind a value to a variable, and `$name` to read it.
- Arithmetic in Tcl is performed with [`expr`](https://www.tcl-lang.org/man/tcl9.0/TclCmd/expr.html), e.g., `expr {$a + $b}`.
- Use square brackets `[...]` to substitute the return value of one command into another.

## 1. Define the expected oven time in minutes

- Use `proc` with an empty parameter list `{}` to define a procedure with no arguments.
- Use [`return`](https://www.tcl-lang.org/man/tcl9.0/TclCmd/return.html) (or let the last command's value be returned) to return `40`.

## 2. Calculate the remaining oven time in minutes

- Call `[expectedMinutesInOven]` inside `remainingMinutesInOven` instead of duplicating `40`.
- Subtract `$actualMinutes` from `[expectedMinutesInOven]` using `expr`.

## 3. Calculate the preparation time in minutes

- Multiply `$layers` by `2` using `expr`.

## 4. Calculate the total working time in minutes

- Call `[preparationTimeInMinutes $layers]` to compute the preparation time.
- Add `$actualMinutes` to that result using `expr`.
