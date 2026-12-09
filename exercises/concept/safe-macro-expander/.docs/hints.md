# Hints

## General

- Never build commands for `eval` or `uplevel` with string interpolation (`"set $k $v"`); use `list` to preserve exact word boundaries.
- See the [Tcl subst manual][subst-man], [Tcl eval manual][eval-man], and [Tcl list manual][list-man] for full details.

## 1. Expand a template safely

- Iterate over the key-value pairs in `__bindings` and use `set` to create local variables for each binding.
- Use `__`-prefixed loop variables (matching `__template` and `__bindings`) so binding keys like `template` or `k` do not overwrite your locals.
- Expand `__template` with `subst`, disabling command and backslash substitution so only variable substitution runs.

## 2. Build a safe `set` command

- Use `list` to assemble the command name (`set`), the variable name, and the value as three separate list elements so `eval` or `uplevel` will not re-substitute the value.

## 3. Assign a variable in the caller's frame safely

- Reuse `buildSetter` to construct the `set` command, then evaluate it in the caller's stack frame with `uplevel 1`.

## 4. Invoke a callback prefix with safe arguments

- Use the argument expansion operator `{*}` on both `cmdPrefix` and `args` so the command prefix and its arguments are expanded at the word level without re-parsing.

## 5. Build and evaluate a multi-step assignment script

- Iterate over the key-value pairs in `pairs`, build a safe `set` command for each with `buildSetter`, and join them into a multi-line script separated by newlines (`"\n"`).
- Evaluate the script in the caller's frame with `uplevel 1` (skipping evaluation if the script is empty) and return the count of assigned variables.

[subst-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/subst.html
[eval-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/eval.html
[list-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/list.html
