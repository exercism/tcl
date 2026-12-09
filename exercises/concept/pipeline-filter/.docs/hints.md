# Hints

## General

- A Tcl lambda is a two-element list `{argList body}` invoked via `apply $lambda arg1 ...`.
- See the [Tcl apply manual][apply-man], [Tcl lfilter manual][lfilter-man], and [Tcl lsort manual][lsort-man] for full details.

## 1. Filter elements with a predicate lambda

- Use `lfilter` with a body that invokes `$predicate` on the current element via `apply`.

## 2. Transform elements with a mapper lambda

- Use `lmap` with a body that invokes `$transform` on the current element via `apply`.

## 3. Sort elements with a comparator lambda

- Use `list` to build a two-element command prefix from `apply` and `$comparator`, and pass it to `lsort -command`.

## 4. Compose a filter-map-sort pipeline

- Call `filterBy` on `$items`, pass its result to `mapWith`, and pass that result to `sortWith`.

## 5. Select a preset pipeline stage

- Use `switch -- $mode` to return the corresponding lambda list for each valid mode, and `error` in the `default` branch for an unknown mode.

[apply-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/apply.html
[lfilter-man]: https://www.tcl-lang.org/man/tcl9.1/TclCmd/lfilter.html
[lsort-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/lsort.html
