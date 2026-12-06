# Hints

## General

- Refer to the [Tcl `coroutine` manual page][coroutine-man], the [Tcl `after` manual page][after-man], the [Tcl `chan` manual page][chan-man], and the [Tcl `vwait` manual page][vwait-man].
- Remember that `after` and `chan event` callbacks execute at the global scope, so store shared state for `vwait` in `::`-prefixed global variables.

## 1. Pause a coroutine without blocking

- Call `info coroutine` to get the current coroutine's command name, and check whether it is `""` before scheduling `after`.
- Either `after $ms [list $coro]` followed by `yield`, or `yieldto after $ms [list $coro]`, pauses the coroutine until the timer fires.

## 2. Poll until ready

- Use `{*}$checkCmd` inside `if` to invoke the command prefix and test its boolean result.
- Only call `asyncSleep $intervalMs` when the attempt fails and another attempt remains (`$attempt < $maxAttempts`).

## 3. Read a line asynchronously from a channel

- Check `info coroutine` first so calling `asyncGets` outside a coroutine raises an error immediately.
- Clear the `readable` handler with `chan event $ch readable {}` right after `yield` returns so the channel does not trigger extra resumes later.

## 4. Run multiple async tasks concurrently

- If `[llength $tasks] == 0`, return `{}` right away.
- Wrap each task in a helper procedure started with `coroutine` that stores the task's return value by index (for example in a global `dict`) and decrements a global remaining-count variable.
- Loop `while {$::remaining > 0} { vwait ::remaining }` so `runAll` waits until every coroutine has finished, then collect the results in index order `0` through `count - 1`.

[coroutine-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/coroutine.html
[after-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/after.html
[chan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/chan.html
[vwait-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/vwait.html
