# Hints

## General

- All `string` subcommands return a new string without mutating variables in place.
- Remember that `string first` and `string last` return `-1` when the substring is not found, and `0` when it matches at the very start of the string.
- See the [Tcl `string` manual page][tcl-string] for full syntax and edge-case details.

## 1. Locate the scheme separator

- `string first` searches forward through a string for a substring.

## 2. Find a delimiter from a starting offset

- `string first` accepts an optional argument that says where to start searching.

## 3. Find the last slash within a bound

- `string last` searches backward through a string, and accepts an optional argument that limits how far into the string it looks.

## 4. Replace a span in a URI

- `string replace` works on an inclusive range of indices, and `end`-relative indices work automatically.
- Check the manual page for the order of its arguments.

## 5. Remove a span from a URI

- Look at which arguments of `string replace` are optional.

## 6. Insert a fragment at an offset

- Tcl 9 added a `string insert` subcommand.
- In `string insert`, `end` refers to the position after the last character, so passing `end` appends the inserted text.

[tcl-string]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/string.html
