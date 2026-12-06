# Hints

## General

- Refer to the [Tcl `interp` manual page][interp-man] for `create`, `eval`, `alias`, `transfer`, `limit`, and `delete`.
- Always delete child interpreters in `finally` so errors in untrusted scripts never leak interpreters.

## 1. Sandboxed evaluation

- Use `interp create -safe`, conditionally apply `interp limit $box commands -value $commandLimit`, and wrap `interp eval` in `try ... finally { interp delete $box }`.

## 2. Controlled alias API

- Use `interp alias $box cmd {} hostHelper ...` (where `{}` targets the parent interpreter) to wire `config_get` and `emit`.
- Any extra arguments after `hostHelper` in `interp alias` are automatically prepended when the child invokes the alias.

## 3. Channel transfer into sandbox

- `lassign [chan pipe] readEnd writeEnd` creates an in-process pipe.
- After `interp transfer {} $writeEnd $box`, use `interp eval $box [list set out $writeEnd]` so `script` can write to `$out`.
- Deleting `$box` automatically closes `$writeEnd`, allowing `read -nonewline $readEnd` to reach EOF cleanly.

[interp-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/interp.html
