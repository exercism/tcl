# Design

## Goal

The goal of this exercise is to introduce Tcl's core looping commands: `foreach` (single-list iteration), `for`, `while`, `break`, and `continue`.

## Learning objectives

- Iterate over all elements of a list in order using `foreach varName list body`, passing a variable name (`varName`) and a list value (`$list`).
- Iterate over numeric index ranges using `for {start} {test} {next} {body}`, distinguishing script clauses (`start`, `next`, `body`) from the braced `expr` `test` clause.
- Use custom loop bounds and step sizes (`incr i 2`) in a `for` loop when numeric indices are needed.
- Write condition-driven `while` loops with braced boolean conditions.
- Control loop execution using `break` for early termination and `continue` to skip iterations.
- Accumulate results in variables outside the loop, since `foreach`, `for`, and `while` evaluate to `""`.

## Out of scope

- Multi-variable (`foreach {a b} $list`) and parallel multi-list (`foreach x $xs y $ys`) `foreach` forms, as well as `lmap`, `lfilter`, and `lseq`, which are taught in `list-iteration`.
- Custom loop control structures implemented via `uplevel` and return codes (`-code break` / `-code continue`).

## Concepts

The Concepts this exercise unlocks are:

- `loops`

## Prerequisites

- `conditionals`
- `lists`
