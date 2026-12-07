proc createInventory {pairs} {
    array set stock $pairs
    return [array get stock]
}

proc setItem {pairs item quantity} {
    array set stock $pairs
    set stock($item) $quantity
    return [array get stock]
}

proc hasItem {pairs item} {
    array set stock $pairs
    return [info exists stock($item)]
}

proc getQuantity {pairs item} {
    array set stock $pairs
    if {[info exists stock($item)]} {
        return $stock($item)
    }
    return 0
}

proc removeItem {pairs item} {
    array set stock $pairs
    unset -nocomplain stock($item)
    return [array get stock]
}

proc sortedNames {pairs} {
    array set stock $pairs
    return [lsort [array names stock]]
}

proc inventorySize {pairs} {
    array set stock $pairs
    return [array size stock]
}
