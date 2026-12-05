proc mergeLists {first second} {
    return [list {*}$first {*}$second]
}

proc appendItems {baseList items} {
    lappend baseList {*}$items
    return $baseList
}

proc sortWithOptions {options items} {
    return [lsort {*}$options $items]
}

proc dispatch {cmd argList} {
    return [$cmd {*}$argList]
}

proc runCommandList {cmdSpec} {
    return [{*}$cmdSpec]
}
