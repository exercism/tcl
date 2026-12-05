# Design

## Goal

The goal of this exercise is to introduce `uplevel`, custom control structures, return-code propagation with `return -options`, and tail-call optimization with `tailcall`.

## Learning objectives

- Evaluate caller-supplied scripts in the caller's stack frame using `uplevel 1`.
- Combine `upvar 1` and `uplevel 1` to build resource-style state wrappers that clean up on both success and failure.
- Capture return codes and options with `catch {uplevel 1 $body} result opts` and propagate `return`, `break`, `continue`, and `error` across procedure boundaries using `dict incr opts -level` and `return -options $opts $result`.
- Handle `break` (`3`) and `continue` (`4`) inside custom loop commands while propagating `return` (`2`) and `error` (`1`).
- Use `tailcall` to write constant-stack tail-recursive procedures that exceed the default recursion limit without overflowing.

## Out of scope

- Building command strings dynamically with `subst` or `eval` (covered in `dynamic-evaluation`).
- Coroutines (`coroutine`, `yield`) and event-loop callbacks.
- TclOO method forwarding or `namespace` ensemble dispatch.

## Concepts

The Concepts this exercise unlocks are:

- `uplevel-and-control-structures`

## Prerequisites

- `variable-scope`
- `error-handling`
