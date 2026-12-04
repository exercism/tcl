# Design

## Goal

The goal of this exercise is to introduce Tcl substring search and index-based editing -- locating delimiters with `string first` and `string last`, replacing or removing character ranges with `string replace`, and inserting text at offsets with Tcl 9's `string insert`.

## Learning objectives

- Find the first occurrence of a substring with `string first`, including handling `-1` when not found.
- Resume a forward search from an offset using `string first`'s optional `startIndex` argument.
- Search backward within an upper bound using `string last` and its optional `lastIndex` argument.
- Replace an inclusive character range with `string replace`, including `end`-relative indices.
- Delete an inclusive character range by omitting the replacement argument to `string replace`.
- Insert text before an index -- including `0` to prepend and `end` to append -- using Tcl 9's `string insert`.

## Out of scope

- Branching on `-1` with `if` or relational operators (`conditionals`, `booleans`).
- Splitting strings into lists and multi-pair `string map` replacements (`strings-and-lists`).
- Wildcard pattern matching (`glob-matching`) and regular expressions (`regular-expressions`).

## Concepts

The Concepts this exercise unlocks are:

- `substrings`

## Prerequisites

- `strings`
