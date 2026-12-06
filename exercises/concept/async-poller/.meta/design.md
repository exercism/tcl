# Design

## Goal

The goal of this exercise is to teach how to combine Tcl coroutines with the event loop (`after`, `chan event`, and `vwait`) to write sequential-looking asynchronous code.

## Learning objectives

- Pause a coroutine with `after` and `yield` (or `yieldto`) without blocking the event loop.
- Use `info coroutine` to target the active coroutine and guard against calling async helpers outside a coroutine.
- Implement sequential retry/polling loops inside a coroutine.
- Await `chan event` `readable` events inside a coroutine and clear the handler upon resuming.
- Coordinate multiple concurrent coroutines in a single event loop using `vwait`.

## Out of scope

- Network sockets (`socket` is covered in `network-io`).
- Thread pools or OS-level threads.
- Canceling coroutines mid-flight with `rename` and `try ... finally` cleanup (covered in `about.md` after the exercise).

## Concepts

The Concepts this exercise unlocks are:

- `async-coroutines`

## Prerequisites

- `coroutines`
- `event-loop`
