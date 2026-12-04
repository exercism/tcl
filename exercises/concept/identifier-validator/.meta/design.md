# Design

## Goal

The goal of this exercise is to introduce Tcl string comparison and character-class validation -- using `expr` string operators (`eq`, `ne`, `ge`, `le`), `string equal` and `string compare` (`-nocase`, `-length`), and `string is` character classes (`ascii`, `alpha`, `wordchar`, `-strict`, `-failindex`).

## Learning objectives

- Compare strings strictly as text with `eq` and `ne` inside `expr` rather than numeric `==` and `!=`.
- Check lexicographical codepoint ordering with `ge` and `le` inside `expr`.
- Perform case-insensitive prefix checks using `string equal` with `-nocase` and `-length`.
- Order strings case-insensitively with three-way `string compare -nocase`.
- Validate non-empty character classes with `string is ... -strict`, combining `ascii` with Unicode-aware classes (`alpha`, `wordchar`) when ASCII-only rules apply.
- Locate the index of the first invalid character using `string is` with `-failindex`.

## Out of scope

- Substring search and index-based splicing (`string first`, `string last`, `string replace`, `string insert` -- covered in `substrings`).
- Wildcard pattern matching (`string match` -- covered in `glob-matching`).
- Regular expression matching (`regexp`, `regsub` -- covered in `regular-expressions`).

## Concepts

The Concepts this exercise unlocks are:

- `string-comparison`

## Prerequisites

- `strings`
- `booleans`
