# Introduction

## Event Loop

Tcl has a built-in, single-threaded **event loop** for coordinating timers and non-blocking I/O without threads.
Instead of running callbacks concurrently in the background, Tcl dispatches pending timer and I/O events only while waiting in the event loop (most commonly via the `vwait` command).

### Scheduling Timers with `after`

`after ms script` schedules `script` to run after at least `ms` milliseconds and immediately returns a timer ID:

```tcl
set timerId [after 50 {puts "tick"}]
```

Two other forms of `after` are essential for event-driven code:

- `after idle script` runs `script` once the event loop has no higher-priority events waiting.
- `after cancel id` cancels a pending timer before it fires (canceling an already-fired or unknown ID is a safe no-op).

Because `after` callbacks always execute at the global scope, reference global variables with a leading `::` (such as `::done`).

### Waiting for Events with `vwait`

`vwait varName` enters the event loop and processes events until the global variable `varName` is modified:

```tcl
set started  [clock milliseconds]
set ::done 0
after 1000 {set ::done 1}
vwait ::done
set finished [clock milliseconds]
puts "Finished after [expr {$finished - $started}] milliseconds"
# => Finished after 1003 milliseconds
```

In a `tclsh` script, scheduled `after` callbacks will not run unless you enter the event loop with `vwait` -- otherwise, the script exits before they can fire.

### Channel Events and Non-Blocking I/O

With `chan event channel readable script` (or `writable`), Tcl invokes `script` whenever `channel` is ready for reading or writing without blocking.
Pair `chan event` with non-blocking mode (`chan configure $ch -blocking 0`) so `read` or `gets` returns immediately instead of stalling the event loop:

```tcl
chan configure $ch -blocking 0
chan event $ch readable [list onReadable $ch]
```

When `gets` returns `-1` on a non-blocking channel, check `eof $ch` and `chan blocked $ch`:

- If `eof $ch` is `1`, the stream has ended -- remove the handler with `chan event $ch readable {}` and close the channel.
- If `chan blocked $ch` is `1`, a complete line has not arrived yet; wait for the next `readable` event.
