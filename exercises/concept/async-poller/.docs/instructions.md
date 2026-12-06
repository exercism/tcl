# Async Poller

You are building an asynchronous service poller in Tcl.
Instead of splitting retry logic and channel reads across nested `after` and `chan event` callbacks, you will combine coroutines with the event loop so each asynchronous workflow reads sequentially.

## 1. Pause a coroutine without blocking

Implement `asyncSleep ms` to pause the currently running coroutine for `ms` milliseconds without blocking the event loop.

- Schedule `[info coroutine]` with `after` and suspend the coroutine with `yield` (or `yieldto`).
- If `asyncSleep` is called outside a coroutine (`[info coroutine] eq ""`), raise an error.

```tcl
proc sleeper {} {
    lappend ::events "before"
    asyncSleep 20
    lappend ::events "after"
    set ::done 1
}

set ::events {}
set ::done 0
coroutine s sleeper
vwait ::done
# $::events => {before after}
```

## 2. Poll until ready

Implement `pollUntil checkCmd intervalMs maxAttempts` to poll `checkCmd` inside a coroutine until it returns a true value or `maxAttempts` attempts have been made.

- `checkCmd` is a command prefix (a list whose first element is a command name, followed by any fixed arguments) -- invoke it with `{*}`.
- If `maxAttempts <= 0`, return `0` immediately without invoking `checkCmd`.
- On each attempt, invoke `checkCmd`; if it returns true, return `1` immediately.
- Between failed attempts, pause for `intervalMs` milliseconds using `asyncSleep`.
- Do not sleep after the final failed attempt.
- Return `0` if all `maxAttempts` attempts return false.

```tcl
# Inside a coroutine:
pollUntil {isServiceReady api} 15 5
# => 1 (if ready within 5 attempts) or 0
```

## 3. Read a line asynchronously from a channel

Implement `asyncGets ch` to read one line from a non-blocking channel `ch` inside a coroutine.

- If `asyncGets` is called outside a coroutine, raise an error.
- Loop until a line is read or end-of-file is reached:
  - Call `gets $ch line`.
  - If `gets` returns `0` or greater, return `[list ok $line]`.
  - If `[eof $ch]` is true, return `[list eof ""]`.
  - Otherwise, register `[info coroutine]` as the `chan event $ch readable` handler, `yield`, and clear the `readable` handler (`{}`) once resumed.

```tcl
# Inside a coroutine, with non-blocking channel $ch:
asyncGets $ch
# => {ok "hello"} or {eof ""}
```

## 4. Run multiple async tasks concurrently

Implement `runAll tasks` to execute a list of command prefixes concurrently in separate coroutines and wait until all of them finish.

- Each element of `tasks` is a command prefix to invoke with `{*}` inside its own coroutine.
- Use `vwait` to drive the event loop until all coroutines have completed.
- Return a list of each task's return value in the same order as `tasks` (even if later tasks finish before earlier ones).
- If `tasks` is empty, return `{}` immediately without calling `vwait`.

```tcl
runAll [list {slowTask} {fastTask}]
# => {slowResult fastResult}
```
