# Design

## Goal

The goal of this exercise is to introduce Tcl dictionaries (`dict`) as ordered, value-based key-value collections and to practice the core `dict` subcommands.

## Learning objectives

- Create dictionaries with `dict create`.
- Add, overwrite, increment, and remove entries in place using `dict set`, `dict incr`, and `dict unset`.
- Read values safely with `dict getwithdefault` and check key presence with `dict exists`.
- Inspect all keys and values with `dict keys` and `dict values`.
- Transform and iterate over dictionaries using `dict map` and `dict for`.
- Store and look up values in nested dictionaries using multi-key paths.

## Out of scope

- Scoped variable-binding subcommands (`dict update` and `dict with`), which are covered in `about.md` rather than the exercise.
- Associative arrays (`array` -- covered in `arrays`).
- Conditionals (`if`, `switch`) and loops (`for`, `while`), which are not prerequisites for `dictionaries`.
- Glob filtering on `dict keys` / `dict values` and convenience mutators (`dict append`, `dict lappend`).

## Concepts

The Concepts this exercise unlocks are:

- `dictionaries`

## Prerequisites

- `lists`
