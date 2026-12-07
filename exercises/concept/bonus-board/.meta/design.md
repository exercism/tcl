# Design

## Goal

The goal of this exercise is to introduce iterating over and filtering Tcl dictionaries with `dict for`, `dict map` and `dict filter`.

## Learning objectives

- Visit each key-value pair of a dictionary in insertion order with `dict for` and a two-variable header.
- Build a new dictionary with transformed values using `dict map`.
- Skip a pair with `continue` and stop early with `break` inside `dict for`.
- Keep only the matching pairs of a dictionary with `dict filter ... script`.

## Out of scope

- `continue` and `break` inside `dict map` and `dict filter`, which are covered in `about.md`.
- The `key` and `value` forms of `dict filter`, which use glob patterns (covered in `glob-matching`).
- Walking `dict keys` or `dict values` with `foreach`.
- Creating and updating dictionaries (covered in `dictionaries`).

## Concepts

The Concepts this exercise unlocks are:

- `dictionary-iteration`

## Prerequisites

- `loops`
- `dictionaries`
