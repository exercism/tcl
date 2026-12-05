# Design

## Goal

The goal of this exercise is to introduce Tcl reflected channels (`chan create`) and stacked channel transforms (`chan push` / `chan pop`) using TclOO handler objects.

## Learning objectives

- Implement a reflected channel handler (`initialize`, `finalize`, `watch`, `read`, `write`, `seek`) backed by in-memory state.
- Create a standard `{read write}` channel with `chan create`.
- Implement and attach a stacked channel transform (`initialize`, `finalize`, `read`, `write`) with `chan push`.
- Remove a stacked transform cleanly without closing the underlying channel using `chan pop`.

## Out of scope

- Non-blocking `watch` event timers on reflected channels.
- Custom `configure` / `cget` / `cgetall` option handlers.

## Concepts

The Concepts this exercise unlocks are:

- `virtual-channels`

## Prerequisites

- `file-io`
- `tcloo-basics`
