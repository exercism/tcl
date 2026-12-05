# Hints

## General

- Always pass an explicit level (`upvar 1 $varName local`) so Tcl does not confuse a variable name with a stack level.
- See the [Tcl `upvar` manual][upvar-man], [Tcl `global` manual][global-man], and [Tcl `info` manual][info-man] for full details.

## 1. Increment a caller's variable in place

- Use `upvar 1 $varName target` to create a local alias to the caller's variable, then update it with `incr`.

## 2. Swap two caller variables

- `upvar` accepts multiple `otherVar myVar` pairs in a single call: `upvar 1 $varA a $varB b`.
- Use a temporary local variable to swap `a` and `b`.

## 3. Ensure a default value for a caller variable

- Link `varName` with `upvar 1 $varName target`, then check `info exists target` before setting `target`.

## 4. Update a global counter

- Use `global callCounter` to link to the global variable.
- Check `![info exists callCounter]` to initialize it to `0` on first use, then `incr callCounter $step`.

## 5. Check whether a command exists

- `info commands $cmdName` returns a non-empty value if the command exists, or `""` if it does not.
- Compare the result against `""` with `expr {... ne ""}`.

## 6. Inspect the current call stack depth

- Call `info level` with no arguments.

[upvar-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/upvar.html
[global-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/global.html
[info-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/info.html
