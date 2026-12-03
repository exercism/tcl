# Design

## Goal

The goal of this exercise is to introduce Tcl's quoting and substitution rules -- choosing intentionally between braces (`{}`) for literal grouping and double quotes (`""`) for grouping with variable, command, and backslash substitution.

## Learning objectives

- Group words literally with braces (`{}`) to prevent variable, command, and backslash substitution.
- Group words with double quotes (`""`) to allow variable (`$`), command (`[...]`), and backslash (`\`) substitution.
- Disambiguate variable names from adjacent identifier characters using `${name}`.
- Embed command return values inside double-quoted strings using `[...]`.
- Escape special characters (`\$`, `\[`, `\]`, `\"`) and insert control characters (`\n`, `\t`) using backslashes.

## Out of scope

- Argument expansion (`{*}`), which is covered in `argument-expansion`.
- Associative array element substitution (`$arr(key)`).
- Hexadecimal and Unicode backslash escapes (`\xHH`, `\uHHHH`, `\UHHHHHHHH`).
- Backslash-newline line continuation.
- Single-pass evaluation and mid-word quoting edge cases.

## Concepts

The Concepts this exercise unlocks are:

- `quoting-and-substitution`

## Prerequisites

- `basics`
