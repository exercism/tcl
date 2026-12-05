# Hints

## General

- Refer to the [Tcl `coroutine` manual page][coro-man] and the [Tcl `info` manual page][info-man] for details on `coroutine`, `yield`, `yieldto`, and `info coroutine`.
- Remember that `coroutine` immediately runs the body until the first `yield` (or `yieldto`), so place an initial suspension before your `while {1}` dispatch loop.

## 1. Start a ticket-dispenser machine

- Use `uplevel 1` with `list` and `coroutine` so the new coroutine command is created in the caller's namespace.
- Inside the loop, `switch -exact --` is a clean way to dispatch on the message returned by `yield`.
- Use `info coroutine` when handling `"who"`, and `return "stopped"` when handling `"stop"`.

## 2. Report state and dispense tickets

- A coroutine's name is a regular Tcl command, so you can invoke `$machine` directly with the message string.

## 3. Stop the machine

- Invoking `$machine` with `"stop"` causes the coroutine body to `return`, which automatically deletes the coroutine command.

## 4. Batch dispenser with `yieldto`

- Suspend with `yieldto return -level 0` (passing the current total on subsequent iterations) so any number of arguments passed to the coroutine are returned as a list.

[coro-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/coroutine.html
[info-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/info.html
