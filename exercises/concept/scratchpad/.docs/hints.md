# Hints

## General

- Write `var` (without `$`) when a command needs the **name** of a variable (`set`, `append`, `unset`, `const`), and `$var` when it needs the **value**.
- See the [Variables concept][concept-variables] and the official Tcl 9.0 manual pages for [`set`][man-set], [`append`][man-append], [`unset`][man-unset], and [`const`][man-const].

## 1. Format a labeled note

- Use `const` to bind the read-only `tag` variable instead of `set`.
- Remember that square brackets `[...]` in double quotes trigger command substitution, so escape literal brackets with `\[` and `\]`.

## 2. Build a summary line in place

- Pass the variable name (not `$var`) as the first argument to `append`.
- `append` initializes the variable automatically if it does not exist yet and concatenates all remaining arguments in order without inserting spaces, updating the variable and returning the new string.

## 3. Look up a display preset

- Define `preset_short`, `preset_medium`, and `preset_long` using `const`.
- Build the dynamic variable name from `"preset_"` and `$name`, and pass that name to 1-argument `set` inside command substitution (`[...]`).

## 4. Clean up temporary scratch variables

- Pass the variable name (not `$scratch`) to `unset` to delete the existing binding.
- Because `scratch` no longer exists and `stale_cache` was never created, calling plain `unset` raises an error -- pass the `-nocomplain` option before the variable names to suppress missing-variable errors.

[concept-variables]: https://exercism.org/tracks/tcl/concepts/variables
[man-set]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/set.html
[man-append]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/append.html
[man-unset]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/unset.html
[man-const]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/const.html
