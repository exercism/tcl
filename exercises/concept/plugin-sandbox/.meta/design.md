# Design

## Goal

The goal of this exercise is to teach isolating untrusted Tcl scripts inside `-safe` child interpreters with `interp alias` capability APIs, channel transfer, and command limits.

## Learning objectives

- Create, evaluate in, and clean up `-safe` child interpreters (`interp create -safe`, `interp eval`, `interp delete`).
- Enforce execution limits with `interp limit ... commands -value`.
- Expose controlled host commands to a child interpreter via `interp alias`.
- Transfer a pipe channel into a child interpreter using `interp transfer`.

## Out of scope

- Multi-level nested interpreter trees (`{parent child}`).
- Modifying Safe Base policies (`interp hide` / `interp expose`).

## Concepts

The Concepts this exercise unlocks are:

- `child-interpreters`

## Prerequisites

- `namespaces`
- `dynamic-evaluation`
