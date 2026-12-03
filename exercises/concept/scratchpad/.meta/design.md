# Design

## Goal

The goal of this exercise is to introduce Tcl variables as untyped bindings -- distinguishing between passing a variable name (`var`) and passing a value (`$var`) while using `set`, `append`, `unset`, and Tcl 9 `const`.

## Learning objectives

- Create read-only local bindings with `const`.
- Distinguish passing a variable name (`var`) from passing a variable value (`$var`).
- Concatenate strings onto a variable in place with `append` (including creating an uninitialized variable).
- Perform indirect variable lookups using 1-argument `set`.
- Delete variables with `unset` and suppress errors on missing variables with `-nocomplain`.

## Out of scope

- Checking variable existence with `info exists` (covered in `variable-scope`).
- Cross-frame or namespace variable access (`global`, `variable`, `upvar`).
- Associative array elements (`arr(key)`).
- Deleting variables whose names start with `-` (`unset --`).

## Concepts

The Concepts this exercise unlocks are:

- `variables`

## Prerequisites

- `quoting-and-substitution`
