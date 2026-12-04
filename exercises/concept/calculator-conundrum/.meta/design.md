# Design

## Goal

The goal of this exercise is to teach structured error handling in Tcl: signaling errors with `throw` and `-errorcode`, intercepting specific error categories with `try`/`trap`/`on error`, and guaranteeing cleanup with `finally`.

## Learning objectives

- Signal structured errors with `throw` (or `return -code error -errorcode ...`) using hierarchical error codes.
- Intercept specific `-errorcode` categories using `try` and `trap` prefix matching (both built-in `{ARITH DIVZERO}` and custom `{CALCULATOR ...}` codes).
- Catch remaining errors using `on error` with a message variable.
- Guarantee finalization logic with `finally` across both normal `return` and error propagation.

## Out of scope

- Low-level `catch` usage and `::errorCode`/`::errorInfo` globals (covered in `about.md`).
- Re-throwing errors with `return -options`.
- Inspecting `-errorcode` via `dict get` (`dictionaries` is on a separate branch).
- File channel cleanup (`channels-and-io` is downstream).

## Concepts

The Concepts this exercise unlocks are:

- `error-handling`

## Prerequisites

- `procedures`
