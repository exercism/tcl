# Design

## Goal

The goal of this exercise is to introduce formatting text with `format`, parsing structured text with `scan`, and packing or unpacking raw byte sequences with `binary format` and `binary scan`.

## Learning objectives

- Format strings, padded integers, and fixed-precision floats with `format` (`%s`, `%-7s`, `%04d`, `%0.2f`).
- Reorder arguments in `format` using positional specifiers (`%1$s`, `%2$0.2f`, `%3$d`).
- Parse structured text into variables using `scan` with `%d`, `%f`, `%s`, and `%[^]]` scansets.
- Pack compact binary headers with `binary format` (`cu`, `S`, `a4`).
- Unpack unsigned integers and trimmed strings from binary data with `binary scan` (`cu`, `Su`, `A4`).

## Out of scope

- Branching, validation, or error handling on malformed inputs (`conditionals`, `error-handling`).
- List-returning mode of `scan` (`lists`).
- Dynamic width/precision (`*`), bit-level (`b`/`B`), or floating-point binary specifiers.
- Regular-expression log parsing (`regular-expressions`).

## Concepts

The Concepts this exercise unlocks are:

- `string-formatting`

## Prerequisites

- `strings`
- `numbers`
