# Hints

## General

- A Tcl lambda is a two-element list `{argList body}` invoked via `apply $lambda arg1 ...`.
- See the [Tcl apply manual][apply-man], [Tcl lfilter manual][lfilter-man], [Tcl lsort manual][lsort-man], and [Tcl prefix manual][prefix-man] for full details.

## 1. Filter elements with a predicate lambda

- Use `lfilter item $items {apply $predicate $item}`.

## 2. Transform elements with a mapper lambda

- Use `lmap item $items {apply $transform $item}`.

## 3. Sort elements with a comparator lambda

- Build the command prefix safely with `[list apply $comparator]` and pass it to `lsort -command`.

## 4. Compose a filter-map-sort pipeline

- Chain `filterBy`, `mapWith`, and `sortWith` in sequence.

## 5. Select a preset pipeline stage by prefix

- Call `tcl::prefix match {ascending descending positives evens} $mode`, which resolves unambiguous prefixes and raises a standard `"bad option"` error on invalid input.
- Use `switch --` on the matched name to return the corresponding lambda list.

[apply-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/apply.html
[lfilter-man]: https://www.tcl-lang.org/man/tcl9.1/TclCmd/lfilter.html
[lsort-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/lsort.html
[prefix-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/prefix.html
