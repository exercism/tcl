# Hints

## General

- In Tcl, braces (`{}`) and double quotes (`""`) both group words into a single argument, but only double quotes perform substitution.
- See the [Tcl Dodekalogue](https://www.tcl-lang.org/man/tcl9.0/TclCmd/Tcl.html) for the complete syntax rules.

## 1. Return a literal placeholder template

- Wrap the string in braces (`{...}`) so Tcl does not try to substitute `$user` or execute `[status]`.

## 2. Format a personalized greeting

- Wrap the template in double quotes (`"..."`) so `$name` and `[...]` are substituted.
- Use [`string length`](https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html) inside square brackets (`[string length $name]`) to compute the character count.

## 3. Build a backup filename

- Writing `$prefix_backup.txt` looks for a variable named `prefix_backup`, which does not exist.
- Wrap the variable name in braces (`${prefix}_backup.txt`) to separate it from `_backup.txt`.

## 4. Format a two-line receipt

- Inside double quotes, escape literal double quotes with `\"`, a literal dollar sign with `\$`, and literal brackets with `\[` and `\]`.
- Use `\n` for a newline and `\t` for a tab character.

## 5. Format an uppercase badge

- Use [`string toupper`](https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html) inside `[...]` to convert `$label` to uppercase.
- Escape the outer square brackets with `\[` and `\]` inside double quotes so Tcl treats them as literal characters rather than command substitution.
