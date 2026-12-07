# Design

## Goal

The goal of this exercise is to practice Tcl's associative arrays (`array set`, `array get`, `array names`, `array size`, `unset -nocomplain`, `$arr(key)`, and `info exists arr(key)`).

## Learning objectives

- Populate and export associative arrays with `array set` and `array get`.
- Read and write individual elements with `set arr($key) $val`.
- Check key existence with `info exists arr($key)`.
- Remove a single entry safely with `unset -nocomplain`.
- Inspect keys and counts with `array names` and `array size`.

## Out of scope

- `parray` interactive stdout printing and global `env` mutations (covered in `about.md`).
- Passing arrays by reference with `upvar` (covered in `variable-scope`).

## Concepts

The Concepts this exercise unlocks are:

- `arrays`

## Prerequisites

- `dictionaries`
