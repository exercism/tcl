# Hints

## General

- Most Tcl list commands return a new list without modifying any variable, whereas `lappend` and `lset` take a variable **name** (without `$`) and update that variable in place.
- See the [lists concept][lists-concept] and the official [Tcl 9.0 list manual pages][tcl-list] for details.

## 1. Create a new language list

- Calling `list` with no arguments returns an empty list `{}`.

## 2. Add a language to the list

- Inside `addLanguage`, `languages` is a local variable holding the list value.
- `lappend` takes a variable name (no `$`) and returns the updated list.

## 3. Remove a language from the list

- `lsearch` can return all matching elements directly when combined with `-all` and `-inline`.
- Add `-not` to keep elements that do **not** match, and `-exact` so characters like `*` are matched literally instead of as glob patterns.

## 4. Access languages by position

- `lindex` accepts `0` for the first element and `end` for the last element, and returns `""` when the list is empty.
- `lrange` returns an inclusive slice between two indices.

## 5. Insert and replace languages

- `linsert` returns a new list with the element inserted before the target index.
- `lset` (like `lappend`) takes a variable name without `$` and returns the updated list; `lreplace` can also replace a single-element range.

## 6. Count, sort, and reverse languages

- `llength` returns the element count.
- `lsort` sorts alphabetically (`-ascii`) by default.
- `lreverse` reverses the order of top-level elements.

## 7. Split the first language from the rest

- `lassign` assigns the first element into a variable and **returns** a list of the remaining unassigned elements.
- Combine the unpacked variable and the returned remainder using `list`.

[lists-concept]: https://exercism.org/tracks/tcl/concepts/lists
[tcl-list]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/list.html
