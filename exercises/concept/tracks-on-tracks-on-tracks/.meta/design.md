# Design

## Goal

The goal of this exercise is to introduce Tcl's list iteration and generation commands: multi-variable and multi-list `foreach`, `lmap`, `lfilter` (Tcl 9.1), and `lseq` (Tcl 9.0).

## Learning objectives

- Generate numeric sequences as lists using `lseq` and handle non-positive bounds explicitly.
- Transform every element of a list into a new list using `lmap`.
- Filter elements of a list using `lfilter` with a Tcl script body (wrapping expressions in `expr {...}`), including parallel multi-list filtering.
- Unpack multiple consecutive elements per iteration using multi-variable `foreach`.
- Iterate over multiple lists in parallel using `lmap` and `lfilter`.

## Out of scope

- Floating-point `lseq` ranges and step-sign edge cases (`lseq 1 to 5 by -1`).
- Custom `break` / `continue` control flow inside `lmap` and `lfilter`.
- Anonymous functions with `apply` passed to list commands (taught in `lambdas-and-apply`).

## Concepts

The Concepts this exercise unlocks are:

- `list-iteration`

## Prerequisites

- `lists`
- `loops`
