# Hints

## General

- Review the [List Iteration concept](https://exercism.org/tracks/tcl/concepts/list-iteration) for examples of `lseq`, `lmap`, `lfilter`, and multi-variable/multi-list `foreach`.
- Tcl 9 list iteration commands return new lists without modifying the input lists.

## 1. Generate a sequence of track IDs

- Use `lseq` with `to` to generate an inclusive range starting at `1`.
- Guard against `count <= 0` first, because `lseq 1 to 0` counts downward (`1 0`) rather than returning an empty list.
- See the [`lseq` manual page](https://www.tcl-lang.org/man/tcl9.0/TclCmd/lseq.html).

## 2. Format track titles

- Use `lmap` to apply `string totitle` to each element of `tracks` and return the resulting list.
- See the [`lmap` manual page](https://www.tcl-lang.org/man/tcl9.0/TclCmd/lmap.html).

## 3. Filter active tracks

- Use `lfilter` with two parallel list arguments (`track $tracks count $counts`).
- Remember that `lfilter`'s body is a Tcl script, so wrap the comparison in `expr {...}`.
- When iterating over multiple lists, `lfilter` collects values from the first variable of the first list (`track`).
- See the [`lfilter` manual page](https://www.tcl-lang.org/man/tcl9.1/TclCmd/lfilter.html).

## 4. Summarize track pairs

- Pass a two-element variable list (`{track count}`) to `foreach` to unpack two consecutive elements per iteration.
- Initialize an empty list and append each formatted string with `lappend` (or use `lmap` with `{track count}`).
- See the [`foreach` manual page](https://www.tcl-lang.org/man/tcl9.0/TclCmd/foreach.html).

## 5. Pair tracks with ranks

- If `tracks` is empty, return `{}` immediately so `lseq` is not called with `0`.
- Otherwise, generate `1` through `[llength $tracks]` with `lseq`, then combine the rank list and `tracks` in parallel using `lmap`.
