# Design

## Goal

The goal of this exercise is to introduce Tcl's single-threaded event loop, timer scheduling and cancellation, `vwait` synchronization, and non-blocking channel events.

## Learning objectives

- Schedule delayed and idle callbacks with `after ms script` and `after idle script`.
- Cancel pending timers with `after cancel`.
- Enter the event loop and synchronize on global state with `vwait`.
- Configure non-blocking channels (`-blocking 0`) and handle `chan event ... readable` callbacks cleanly through EOF.

## Out of scope

- TCP sockets (`socket`, `-server`).
- Coroutines (`coroutine`, `yield`, `async-coroutines`).
- Stacked or reflected virtual channels (`chan create`, `chan push`).

## Concepts

The Concepts this exercise unlocks are:

- `event-loop`

## Prerequisites

- `file-io`
- `lambdas-and-apply`
