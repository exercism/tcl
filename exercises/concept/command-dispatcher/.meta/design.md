# Design

## Goal

The goal of this exercise is to practice Tcl's `{*}` argument expansion operator for passing list elements as individual arguments and dispatching commands safely without `eval`.

## Learning objectives

- Expand one or more lists into separate arguments using `{*}`.
- Pass optional command flags cleanly, including empty option lists (`{}`).
- Invoke commands dynamically with `{*}` while avoiding `eval` injection and shimmering.

## Out of scope

- `subst` and `eval` dynamic evaluation patterns (covered in `dynamic-evaluation`).
- `apply` and anonymous lambda invocation (covered in `lambdas-and-apply`).

## Concepts

The Concepts this exercise unlocks are:

- `argument-expansion`

## Prerequisites

- `lists`
- `quoting-and-substitution`
