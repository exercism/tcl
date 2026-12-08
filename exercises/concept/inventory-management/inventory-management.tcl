# Implement the Inventory Management procedures using Tcl associative arrays.

# 1. createInventory pairs
#    Load the flat key-value list `pairs` into a local array using `array set`
#    and return `[array get ...]`.
proc createInventory {pairs} {
    # initialize an array with `array set` and return `array get`
}

# 2. setItem pairs item quantity
#    Load `pairs` into an array, set `item` to `quantity`, and return the
#    updated `[array get ...]` list.
proc setItem {pairs item quantity} {
    # load pairs, set stock($item) to $quantity, return array get
}

# 3. hasItem pairs item / getQuantity pairs item
#    Return 1 if `item` exists in the inventory, 0 otherwise.
proc hasItem {pairs item} {
    # load pairs and check with `info exists`
}

#    getQuantity returns the quantity of `item`, or 0 if it is absent.
proc getQuantity {pairs item} {
    # load pairs and read the element if it exists
}

# 4. removeItem pairs item
#    Remove `item` from the inventory (no-op if absent) and return the
#    updated `[array get ...]` list.
proc removeItem {pairs item} {
    # load pairs, remove the one element, return array get
}

# 5. sortedNames pairs / inventorySize pairs
#    Return the sorted list of item names, or the number of distinct items.
proc sortedNames {pairs} {
    # load pairs and return sorted `array names`
}

proc inventorySize {pairs} {
    # load pairs and return `array size`
}
