proc filterBy {items predicate} {
    return [lfilter item $items {apply $predicate $item}]
}

proc mapWith {items transform} {
    return [lmap item $items {apply $transform $item}]
}

proc sortWith {items comparator} {
    return [lsort -command [list apply $comparator] $items]
}

proc runPipeline {items predicate transform comparator} {
    set filtered [filterBy $items $predicate]
    set mapped [mapWith $filtered $transform]
    return [sortWith $mapped $comparator]
}

proc selectStage {mode} {
    set canonical [tcl::prefix match {ascending descending positives evens} $mode]
    switch -- $canonical {
        ascending {
            return {{a b} {expr {$a - $b}}}
        }
        descending {
            return {{a b} {expr {$b - $a}}}
        }
        positives {
            return {{n} {expr {$n > 0}}}
        }
        evens {
            return {{n} {expr {$n % 2 == 0}}}
        }
    }
}
