# Design

## Goal

The goal of this exercise is to introduce Tcl's boolean representation -- evaluating `!`, `&&`, and `||` inside braced `expr {...}` across Tcl's boolean literals (`true`, `false`, `1`, `0`, `yes`, `no`, `on`, `off`), returning canonical `1` or `0`, and validating raw strings with `string is boolean -strict`.

## Learning objectives

- Negate a boolean value with `!` inside braced `expr {...}` to return canonical `1` or `0`.
- Combine boolean operands using short-circuit logical OR (`||`) and logical AND (`&&`) with parentheses `(...)` for clarity.
- Handle all Tcl boolean literals (`true`, `false`, `1`, `0`, `yes`, `no`, `on`, `off`, case-insensitive) directly in `expr` without comparing against `true` or `1` with `==`.
- Validate untrusted input strings using `string is boolean -strict` so empty strings (`""`), unrecognized text, and non-boolean numbers (`42`) are rejected.

## Out of scope

- Branching control structures (`if`/`elseif`/`else`, `switch`) and the ternary operator `?:` (covered in `conditionals`).
- Bitwise operators (`&`, `|`, `^`, `~`).
- Prefix-matching ambiguity details (`"o"` vs. `"of"`).
- `string is true` and `string is false` subcommands beyond optional reference reading.

## Concepts

The Concepts this exercise unlocks are:

- `booleans`

## Prerequisites

- `numbers`
