# Design

## Goal

The goal of this exercise is to practice anonymous functions with `apply`, passing lambdas to `lfilter`, `lmap`, and `lsort -command`, and prefix matching with `tcl::prefix`.

## Learning objectives

- Invoke anonymous lambda expressions using `apply`.
- Filter and transform lists with lambdas inside `lfilter` and `lmap`.
- Build safe comparator command prefixes for `lsort -command` using `[list apply $comparator]`.
- Match abbreviated stage names with `tcl::prefix match`.

## Out of scope

- Three-element lambdas with explicit namespace binding.
- Constructing lambdas dynamically via `list` / `subst` (covered in `dynamic-evaluation`).

## Concepts

The Concepts this exercise unlocks are:

- `lambdas-and-apply`

## Prerequisites

- `procedures`
- `list-iteration`
