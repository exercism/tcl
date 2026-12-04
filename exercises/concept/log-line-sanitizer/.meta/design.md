# Design

## Goal

The goal of this exercise is to introduce converting between strings and lists (`split` and `join`) and performing single-pass multi-pattern substitutions (`string map`).

## Learning objectives

- Split a delimited string into a list with `split`, including preserving empty fields.
- Understand `split`'s character-set delimiter behavior and `split $str ""` for splitting into individual characters.
- Combine a list of strings into a single string with `join`, including multi-character and empty separators.
- Apply single-pass key-value substitutions with `string map`.
- Perform case-insensitive substitutions with `string map -nocase`.

## Out of scope

- Branching or filtering empty elements with `if` or `foreach` (`conditionals`, `loops`, `list-iteration`).
- Glob-style wildcard matching (`glob-matching`) and regular-expression matching (`regular-expressions`).
- Formatting and scanning structured fields (`string-formatting`).

## Concepts

The Concepts this exercise unlocks are:

- `strings-and-lists`

## Prerequisites

- `strings`
- `lists`
