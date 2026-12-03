# Design

## Goal

The goal of this exercise is to introduce Tcl's numeric types and arithmetic tools -- using braced `expr {...}` for integer and floating-point calculations, `tcl::mathfunc` rounding functions, and `incr` for in-place integer updates.

## Learning objectives

- Perform integer and floating-point arithmetic using braced `expr {...}`.
- Force floating-point arithmetic (such as `8.0` or `100.0`) so division and rates do not accidentally truncate as integer division.
- Use `tcl::mathfunc` functions (`ceil`, `floor`, and `int`) inside `expr` to round floating-point results to integers.
- Handle Tcl 9 underscore-separated integer literals (`1_000_000`) seamlessly in numeric calculations.
- Update an integer variable in place with `incr` (including negative deltas).

## Out of scope

- Bitwise operators (`<<`, `>>`, `&`, `|`, `^`, `~`).
- Defining custom functions in `::tcl::mathfunc`.
- Formatting numeric output strings with `format` (covered in `string-formatting`).
- Arbitrary-precision bignum edge cases beyond standard project budgets.

## Concepts

The Concepts this exercise unlocks are:

- `numbers`

## Prerequisites

- `variables`
