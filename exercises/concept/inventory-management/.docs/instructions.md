# Instructions

In this exercise, you will manage a warehouse inventory using Tcl arrays.

Each procedure receives the inventory as `pairs`, a flat list of item names and quantities such as `{apple 10 banana 25}`.
Load that list into a local array with `array set`, then work with the array to complete the task.
When a task asks for the updated inventory, convert the array back to a list with `array get`.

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

## 3. Look up an item

Implement `hasItem pairs item` to return `1` if `item` is present in the inventory and `0` otherwise:

```tcl
hasItem {apple 10 banana 5} banana
# => 1
hasItem {apple 10 banana 5} cherry
# => 0
```

Implement `getQuantity pairs item` to return the quantity of `item`, or `0` if it is not present:

```tcl
getQuantity {apple 10 banana 5} banana
# => 5
getQuantity {apple 10 banana 5} cherry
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
