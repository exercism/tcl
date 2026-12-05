# Design

## Goal

The goal of this exercise is to introduce Tcl namespaces, namespace variables, command exporting, and namespace ensembles.

## Learning objectives

- Group related procedures and state inside a namespace using `namespace eval`.
- Declare and link namespace-scoped variables using `variable`.
- Export public commands with `namespace export` while keeping internal helpers unexported.
- Expose a subcommand API using `namespace ensemble create`.
- Query the active namespace name with `namespace current`.

## Out of scope

- `namespace path` and `namespace import` (covered in `about.md` and practiced when composing multiple namespaces).
- Custom `-map`, `-unknown`, and `-prefixes` ensemble options.
- `namespace delete`, `namespace children`, and `namespace which`.

## Concepts

The Concepts this exercise unlocks are:

- `namespaces`

## Prerequisites

- `variable-scope`
