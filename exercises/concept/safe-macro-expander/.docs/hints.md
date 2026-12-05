# Hints

## General

- Never build commands for `eval` or `uplevel` with string interpolation (`"set $k $v"`); use `list` to preserve exact word boundaries.
- See the [Tcl subst manual][subst-man], [Tcl eval manual][eval-man], and [Tcl list manual][list-man] for full details.

## 1. Expand a template safely

- Use `foreach {__k __v} $__bindings { set $__k $__v }` (with `__`-prefixed parameter names so binding keys like `template` or `k` do not collide with your locals).
- Return `[subst -nocommands -nobackslashes $__template]`.

## 2. Build a safe `set` command

- `list set $varName $value` quotes all three words safely for `eval` or `uplevel`.

## 3. Assign a variable in the caller's frame safely

- Pass `[buildSetter $varName $value]` (or `[list set $varName $value]`) to `uplevel 1`.

## 4. Invoke a callback prefix with safe arguments

- Expand both `cmdPrefix` and `args` directly: `[{*}$cmdPrefix {*}$args]`.

## 5. Build and evaluate a multi-step assignment script

- Append each `[buildSetter $k $v]` followed by `"\n"` to a script string, evaluate it with `uplevel 1`, and return `[expr {[llength $pairs] / 2}]`.

[subst-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/subst.html
[eval-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/eval.html
[list-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/list.html
