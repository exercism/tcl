# Instructions

In this exercise, you will build a small data-processing pipeline that filters, transforms, and sorts lists using Tcl lambdas (`apply`).

## 1. Filter elements with a predicate lambda

Implement `filterBy items predicate` to return a list of all elements in `items` for which `apply $predicate $item` evaluates to true, using `lfilter`:

```tcl
filterBy {-3 0 4 -1 7} {{n} {expr {$n > 0}}}
# => 4 7
```

## 2. Transform elements with a mapper lambda

Implement `mapWith items transform` to apply `transform` to every element of `items` using `lmap`:

```tcl
mapWith {1 2 3 4} {{n} {expr {$n * $n}}}
# => 1 4 9 16
```

## 3. Sort elements with a comparator lambda

Implement `sortWith items comparator` to sort `items` using `lsort -command` with `comparator`:

```tcl
sortWith {3 1 4 1 5 9} {{a b} {expr {$b - $a}}}
# => 9 5 4 3 1 1
```

## 4. Compose a filter-map-sort pipeline

Implement `runPipeline items predicate transform comparator` to:

1. Filter `items` using `predicate`.
2. Transform the kept elements using `transform`.
3. Sort the transformed elements using `comparator`.

```tcl
runPipeline {-2 1 3 -4 2 5} \
    {{n} {expr {$n > 0}}} \
    {{n} {expr {$n * 10}}} \
    {{a b} {expr {$b - $a}}}
# => 50 30 20 10
```

## 5. Select a preset pipeline stage

Implement `selectStage mode` to match `mode` against `ascending`, `descending`, `positives`, or `evens` and return the corresponding lambda (raising an error on an unknown mode):

- `ascending` -- comparator lambda `{{a b} {expr {$a - $b}}}`
- `descending` -- comparator lambda `{{a b} {expr {$b - $a}}}`
- `positives` -- predicate lambda `{{n} {expr {$n > 0}}}`
- `evens` -- predicate lambda `{{n} {expr {$n % 2 == 0}}}`

```tcl
set pos [selectStage positives]
set desc [selectStage descending]
runPipeline {-3 4 1 -2 9} $pos {{n} {expr {$n + 1}}} $desc
# => 10 5 2
```
