# Design

## Goal

The goal of this exercise is to introduce call-by-reference variable aliasing (`upvar`), global variable access (`global`), and interpreter introspection (`info exists`, `info commands`, `info level`).

## Learning objectives

- Mutate a caller's variable in place using `upvar 1`.
- Alias multiple caller variables in a single `upvar` call.
- Safely check and initialize optional caller variables using `upvar` and `info exists`.
- Access and initialize global variables inside procedures with `global`.
- Inspect interpreter commands and call-stack depth with `info commands` and `info level`.

## Out of scope

- Namespaces (`namespaces` concept) and `namespace eval`.
- Evaluating arbitrary scripts in another stack frame (`uplevel-and-control-structures`).
- Mutating lists or dictionaries (`lists`, `dictionaries`).

## Concepts

The Concepts this exercise unlocks are:

- `variable-scope`

## Prerequisites

- `procedures`
