# Implement the Pipeline Filter procedures using lambdas (`apply`), `lfilter`,
# `lmap`, `lsort -command`, and `tcl::prefix`.

# 1. filterBy items predicate
#    Return elements from `items` for which `apply $predicate $item` is true.
proc filterBy {items predicate} {
    # use lfilter with apply
}

# 2. mapWith items transform
#    Transform each element of `items` using `apply $transform $item`.
proc mapWith {items transform} {
    # use lmap with apply
}

# 3. sortWith items comparator
#    Sort `items` using `lsort -command` and `comparator` lambda.
proc sortWith {items comparator} {
    # pass [list apply $comparator] to lsort -command
}

# 4. runPipeline items predicate transform comparator
#    Filter `items` with `predicate`, map with `transform`, and sort with
#    `comparator`.
proc runPipeline {items predicate transform comparator} {
    # compose filterBy, mapWith, and sortWith
}

# 5. selectStage mode
#    Match `mode` against {ascending descending positives evens} using
#    `tcl::prefix match` and return the corresponding lambda.
proc selectStage {mode} {
    # resolve mode with tcl::prefix match, then switch -- to return a lambda
}
