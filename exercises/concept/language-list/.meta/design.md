# Design

## Goal

The goal of this exercise is to introduce Tcl's value-based lists and core list manipulation commands (`list`, `lappend`, `lsearch`, `lindex`, `lrange`, `linsert`, `lset`, `llength`, `lsort`, `lreverse`, and `lassign`).

## Learning objectives

- Create empty and multi-element lists with `list` while preserving elements containing whitespace.
- Append elements to a list variable in place using `lappend`.
- Filter elements from a list using `lsearch` with `-all`, `-inline`, `-not`, and `-exact`.
- Read individual elements and inclusive slices with `lindex` (including `0` and `end`) and `lrange`.
- Insert and replace elements at an index with `linsert` and `lset` (or `lreplace`).
- Measure, sort, and reverse lists using `llength`, `lsort`, and `lreverse`.
- Destructure a list's head and tail using `lassign`.

## Out of scope

- List iteration and comprehension (`foreach`, `lmap`, `lseq` -- covered in `list-iteration`).
- Argument expansion (`{*}` -- covered in `argument-expansion`).
- Splitting and joining strings (`split`, `join` -- covered in `strings-and-lists`).
- Conditionals (`if`, `switch`) and loops (`for`, `while`), which are not prerequisites for `lists`.

## Concepts

The Concepts this exercise unlocks are:

- `lists`

## Prerequisites

- `variables`
