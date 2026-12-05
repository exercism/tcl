# Hints

## General

- Load the incoming key-value list into a local array with `array set stock $pairs`.
- Export the array back to a flat list with `return [array get stock]`.
- See the [Tcl array manual][array-man] for all `array` subcommands.

## 1. Create an inventory from key-value pairs

- `array set stock {}` creates an empty array, so `array get stock` returns `{}` for empty input without special-casing.

## 2. Add or update an item in the inventory

- After `array set stock $pairs`, assign an element with `set stock($item) $quantity`.

## 3. Check whether an item exists

- Use `info exists stock($item)` after `array set stock $pairs`.

## 4. Remove an item from the inventory

- `array unset stock $item` removes `$item` if it exists and does nothing if it is absent.

## 5. List sorted item names and count items

- Combine `lsort` with `[array names stock]` for `sortedNames`.
- Return `[array size stock]` for `inventorySize`.

[array-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/array.html
