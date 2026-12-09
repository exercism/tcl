# Hints

## General

- Refer to the [Tcl `after` manual page][after-man], the [Tcl `vwait` manual page][vwait-man], and the [Tcl `chan` manual page][chan-man].
- Remember that `after` and `chan event` callbacks run at the global scope, so use `::`-prefixed global variables for `vwait` and shared callback state.
- Use `list` (or `apply`) when building callback scripts so arguments are passed safely without double substitution.

## 1. Run a delayed callback

- Initialize global variables for the result and a completion flag before calling `after`, and call `vwait` on the flag.
- Pass a wrapper lambda to `after` via `list apply` that accepts `lambdaArg` and `arg`, invokes `apply` on them, stores the return value in the global result variable, and updates the completion flag.

## 2. Debounce rapid updates

- Keep track of the most recent timer ID returned by `after`.
- Before scheduling each new timer, call `after cancel` on the previous timer ID if one is pending.
- Return `""` early when `values` is empty so `vwait` does not hang forever.

## 3. Schedule an idle callback

- Use `after idle` with a callback that invokes `apply` on `lambdaArg` and updates a global `vwait` variable.

## 4. Collect timed ticks

- A small helper procedure can append the next tick number to a global list and either set the `vwait` flag (when `maxTicks` is reached) or schedule itself again with `after`.

## 5. Read a pipe asynchronously

- Configure `-blocking 0` with `chan configure` before attaching the `readable` handler via `chan event`.
- Inside the `readable` handler, loop with `gets` while it returns `>= 0` (if a partial line is waiting, `gets` returns `-1` and `eof` remains `0`, so the handler simply returns and waits for the next `readable` event).
- When `eof` is `1`, clear the `readable` handler with `{}`, close the channel, and update the `vwait` variable.

[after-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/after.html
[vwait-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/vwait.html
[chan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/chan.html
