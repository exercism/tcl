# Design

## Goal

The goal of this exercise is to introduce Tcl's string manipulation primitives -- indexing Unicode codepoints with `string index` (`0` and `end`), stripping whitespace with `string trim`, converting case with `string totitle` (or `string toupper`/`string tolower` with `string range`), and combining strings with `string cat`.

## Learning objectives

- Index the first and last Unicode codepoints of a string using `string index` with `0` and `end` (including non-ASCII and supplementary-plane characters in Tcl 9).
- Strip leading and trailing whitespace from a string with `string trim`.
- Normalize word capitalization (uppercase first character, lowercase remainder) using `string totitle` (or `string toupper`, `string tolower`, and `string range`).
- Concatenate strings cleanly with `string cat`.

## Out of scope

- `string equal`, `string compare`, `string first`, `string last`, and `string is` (covered in `string-comparison`).
- `split`, `join`, and `string map` (covered in `strings-and-lists`).
- `format` and `scan` (covered in `string-formatting`).
- Glob and regular expression pattern matching (covered in `glob-matching` and `regular-expressions`).

## Concepts

The Concepts this exercise unlocks are:

- `strings`

## Prerequisites

- `variables`
