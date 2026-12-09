# Design

## Goal

The goal of this exercise is to practice anonymous functions with `apply` and passing lambdas to `lfilter`, `lmap`, and `lsort -command`.

## Learning objectives

- Invoke anonymous lambda expressions using `apply`.
- Filter and transform lists with lambdas inside `lfilter` and `lmap`.
- Build safe comparator command prefixes for `lsort -command` using `[list apply $comparator]`.
- Return reusable lambdas from a selector procedure.

## Out of scope

- Three-element lambdas with explicit namespace binding.
- Constructing lambdas dynamically via `list` / `subst` (covered in `dynamic-evaluation`).

## Concepts

The Concepts this exercise unlocks are:

- `lambdas-and-apply`

## Prerequisites

- `procedures`
- `list-iteration`
