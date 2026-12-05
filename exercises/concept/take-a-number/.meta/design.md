# Design

## Goal

The goal of this exercise is to introduce Tcl coroutines as lightweight, stateful command generators and cooperative state machines using `coroutine`, `yield`, `yieldto`, and `info coroutine`.

## Learning objectives

- Create and resume coroutines with `coroutine` and `yield`.
- Maintain local state across suspensions inside a `while {1}` dispatch loop.
- Terminate coroutines cleanly by returning from the coroutine body.
- Inspect the active coroutine name with `info coroutine`.
- Accept variable numbers of resume arguments using `yieldto`.

## Out of scope

- Event-loop integration with `after` and `chan event` (covered in `async-coroutines`).
- Child interpreters and `-safe` sandboxing.

## Concepts

The Concepts this exercise unlocks are:

- `coroutines`

## Prerequisites

- `procedures`
- `uplevel-and-control-structures`
