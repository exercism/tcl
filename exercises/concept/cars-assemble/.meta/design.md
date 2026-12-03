# Design

## Goal

The goal of this exercise is to introduce Tcl's conditional branching mechanisms: `if`/`elseif`/`else`, `switch` (with `--`, `-` fall-through, `default`, and `-glob`), and the `?:` ternary operator inside `expr`.

## Learning objectives

- Write multi-branch `if` / `elseif` / `else` commands with braced conditions and same-line `} elseif {...} {` / `} else {` formatting.
- Use `switch --` with `-` fall-through and a trailing `default` branch, understanding why `--` is required for values like `-1`.
- Use `switch -glob --` to match string prefixes with wildcard patterns.
- Use the `?:` ternary operator with quoted string results inside braced `expr {...}`.

## Out of scope

- `switch -regexp`, `-nocase`, `-matchvar`, and `-indexvar` (covered in `about.md` for reference).
- Separate-argument `switch` pattern substitution and `#` comment placement inside `switch` blocks (covered in `about.md`).
- Loops (`while`, `for`) and custom control structures (`uplevel`).

## Concepts

The Concepts this exercise unlocks are:

- `conditionals`

## Prerequisites

- `booleans`
