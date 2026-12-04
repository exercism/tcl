# Design

## Goal

The goal of this exercise is to teach flexible procedure definitions in Tcl: default parameter values, variadic `args`, early `return`, and runtime signature inspection with `info args` and `info default`.

## Learning objectives

- Define procedures with required positional parameters and default parameter values (`{param default}`).
- Define variadic procedures using `args` both alone and after required parameters.
- Use early `return` for guard clauses and edge cases.
- Inspect procedure parameter lists and defaults at runtime using `info args` and `info default`.

## Out of scope

- Variable scoping across call frames (`upvar`, `uplevel`, `global`, `variable`).
- Lambda expressions (`apply`) and argument expansion (`{*}`).
- Structured error signaling with `return -code error` or `try`/`trap`.
- Dynamic procedure inspection beyond signatures (`info body`, `info procs`).

## Concepts

The Concepts this exercise unlocks are:

- `procedures`

## Prerequisites

- `conditionals`
