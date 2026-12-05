# Design

## Goal

The goal of this exercise is to introduce Tcl's regular expression commands (`regexp` and `regsub`) and Advanced Regular Expressions (ARE) syntax.

## Learning objectives

- Brace regex patterns `{...}` so Tcl does not interpret `[...]` or backslashes before the regex engine runs.
- Match anchored patterns with character classes, quantifiers, and non-capturing groups `(?:...)` using `regexp`.
- Count matches and match case-insensitively across lines with `regexp -all`, `-nocase`, and `-line`.
- Replace all occurrences of a pattern with `regsub -all`.
- Capture substrings with `(...)` and reference them in `regsub` replacements using `\1` and `\2`.

## Out of scope

- Lookahead assertions (`(?=...)`, `(?!...)`).
- Match index pairs (`-indices`) and `-start` offsets.
- Inline expanded mode (`-expanded`).

## Concepts

The Concepts this exercise unlocks are:

- `regular-expressions`

## Prerequisites

- `strings`
- `lists`
