# Instructions

You are building an event-driven timer and async stream helper for a responsive CLI dashboard.
Your helpers must schedule and cancel timers with `after`, coordinate completion with `vwait`, and read non-blocking channels with `chan event`.

## 1. Run a delayed callback

Implement `runAfterDelay` taking `delayMs`, a single-argument lambda `lambdaArg` (for `apply`), and `arg`.
Schedule the callback to run after `delayMs` milliseconds, wait for it with `vwait`, and return the lambda's return value.

```tcl
runAfterDelay 10 {{x} {expr {$x * 2}}} 21
# => 42
```

## 2. Debounce rapid updates

Debouncing ignores rapid bursts of updates and acts only after the updates pause for `delayMs` milliseconds (for example, waiting for a user to stop typing in a search box).
Implement `debounceUpdates` taking a list of simulated rapid updates `values` and `delayMs`.
Loop through `values` and, for each value:

- Cancel the previous pending timer with `after cancel` (if one exists).
- Schedule a new `after` timer for `delayMs` milliseconds whose callback records that value in a global variable.

After the loop, wait with `vwait` until the final timer fires and return the recorded value.
If `values` is empty, return `""` without entering `vwait`.

```tcl
debounceUpdates [list "t" "tc" "tcl"] 15
# => "tcl"
```

## 3. Schedule an idle callback

Implement `scheduleIdle` taking a zero-argument lambda `lambdaArg`.
Schedule it with `after idle`, wait for it with `vwait`, and return its result.

## 4. Collect timed ticks

Implement `collectTicks` taking `intervalMs` and `maxTicks`.
Schedule a timer every `intervalMs` milliseconds to append sequential tick numbers (`1`, `2`, ..., `maxTicks`) and return the list once `maxTicks` ticks have been collected.
If `maxTicks` is less than or equal to `0`, return an empty list immediately.

```tcl
collectTicks 5 4
# => 1 2 3 4
```

## 5. Read a pipe asynchronously

Implement `readPipeAsync` taking a readable channel `readChan`.
Configure `readChan` for non-blocking I/O (`-blocking 0`) and attach a `chan event` `readable` handler that reads complete lines with `gets`.
When `eof $readChan` becomes `1`, remove the `readable` handler, close `readChan`, and signal completion to `vwait`, then return the list of lines read.
