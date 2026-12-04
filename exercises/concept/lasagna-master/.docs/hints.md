# Hints

## General

- Review the [Tcl `proc` manual page][proc-man] and [Tcl `info` manual page][info-man] for syntax and edge cases.
- Use `return` early in guard clauses so the main case stays flat and easy to read.

## 1. Determine whether the lasagna is done

- Give `remainingTime` a sentinel default value such as `-1` using `{remainingTime -1}` in the parameter list.
- Check for the sentinel value first with `if`, then check `== 0`, and fall through to the remaining case.

## 2. Estimate the preparation time

- Place the required `layerCount` parameter first and `{avgPrepTime 2}` second.
- Multiply them inside braced `expr {...}`.

## 3. Compute the amounts of noodles and sauce needed

- Use `args` as the sole parameter so the procedure accepts zero or more layer names.
- Initialize `noodles` to `0` and `sauce` to `0.0`, then loop with `foreach layer $args`.
- Build the two-element return value with `list` (for example, `list $noodles $sauce`).

## 4. Scale the recipe

- Combine the required `portions` parameter with variadic `args`: `{portions args}`.
- Return `{}` early if `$portions <= 0` or `[llength $args] == 0` (`llength` returns the number of elements in a list).
- Compute the scaling factor as `expr {$portions / 2.0}` so Tcl performs floating-point division, then use `lappend` (which appends an element to a list variable) to build the scaled list.

## 5. Inspect optional parameters

- Loop over `[info args $procName]`.
- For each parameter, check `[info default $procName $param _]` (the third argument is a throwaway variable name) and `lappend` the parameter name when `info default` returns `1`.

[proc-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/proc.html
[info-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/info.html
