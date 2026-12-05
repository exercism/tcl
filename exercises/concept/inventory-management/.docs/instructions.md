# Instructions

In this exercise, you will manage the inventory of a warehouse using Tcl associative arrays.
Because a Tcl array is a variable rather than a value, each procedure will receive a flat `{item count item count ...}` list, load it into a local array with `array set`, perform the requested array operation, and export the result with `array get` (or an inspection subcommand).

## 1. Create an inventory from key-value pairs

Implement `createInventory pairs` to load `pairs` into a local array using `array set` and return the array's entries via `array get`:

```tcl
createInventory {apple 10 banana 25}
# => apple 10 banana 25 (in any key order)
```

## 2. Add or update an item in the inventory

Implement `setItem pairs item quantity` to load `pairs` into a local array, set `item` to `quantity`, and return the updated `array get` list:

```tcl
setItem {apple 10} banana 5
# => apple 10 banana 5 (in any key order)
```

## 3. Check whether an item exists

Implement `hasItem pairs item` to return `1` if `item` is present in the inventory and `0` otherwise:

```tcl
hasItem {apple 10 banana 5} banana
# => 1
hasItem {apple 10 banana 5} cherry
# => 0
```

## 4. Remove an item from the inventory

Implement `removeItem pairs item` to remove `item` from the inventory (without error if `item` is not present) and return the updated `array get` list:

```tcl
removeItem {apple 10 banana 5} banana
# => apple 10
```

## 5. List sorted item names and count items

Implement two inspection procedures:

- `sortedNames pairs` -- returns the item names from `pairs` sorted alphabetically using `lsort`.
- `inventorySize pairs` -- returns the number of distinct items in `pairs` using `array size`.

```tcl
sortedNames {cherry 15 apple 10 banana 25}
# => apple banana cherry
inventorySize {apple 10 banana 5}
# => 2
```
