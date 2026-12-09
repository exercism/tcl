# Implement the Pipeline Filter procedures using lambdas (`apply`), `lfilter`,
# `lmap`, and `lsort -command`.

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
    # use lsort -command with a command prefix for comparator
}

# 4. runPipeline items predicate transform comparator
#    Filter `items` with `predicate`, map with `transform`, and sort with
#    `comparator`.
proc runPipeline {items predicate transform comparator} {
    # compose filterBy, mapWith, and sortWith
}

# 5. selectStage mode
#    Return the corresponding lambda for `mode` (ascending, descending,
#    positives, or evens), or raise an error on an unknown mode.
proc selectStage {mode} {
    # switch -- on mode to return a lambda, or error on unknown mode
}
