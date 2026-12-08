# Introduction

## Dictionary Iteration

The [Loops][loops] concept introduced `foreach` for repeating a script.
The [Dictionaries][dictionaries] concept introduced key-value mappings.
Tcl has three commands for working through a dictionary pair by pair.
`dict for` runs a script for each pair.
`dict map` does the same and also builds a new dictionary from the results.
`dict filter` builds a new dictionary containing only the pairs you want to keep.

`dict for` and `dict map` take three arguments.
The first is a list of two variable names in braces.
The second is a dictionary value.
The third is a body script in braces.
For each pair, in insertion order, Tcl assigns the key to the first variable and the value to the second, then runs the body.
Unlike `dict for`, `dict map` uses what the body returns.
The value of the last command becomes the new value for that key in the returned dictionary:

```tcl
set prices [dict create apple 1.50 banana 0.80]

dict for {item price} $prices {
    puts "$item: $price"
}
# => apple: 1.50
# => banana: 0.80

set doubled [dict map {item price} $prices {
    expr {$price * 2}
}]
puts $doubled
# => apple 3.0 banana 1.6
```

### Skipping and Stopping

As in other loops, `continue` skips the rest of the current iteration and `break` stops the loop:

```tcl
set stock [dict create apples 5 oranges 0 pears 8]

dict for {item qty} $stock {
    if {$qty == 0} {
        continue
    }
    puts "$item: $qty"
}
# => apples: 5
# => pears: 8

dict for {item qty} $stock {
    if {$qty == 0} {
        break
    }
    puts "$item: $qty"
}
# => apples: 5
```

### Filtering (`dict filter`)

`dict filter dictionaryValue script {keyVar valueVar} body` runs the body for each pair and returns a new dictionary with only the pairs for which the body returns a true value (such as the `1` from a true `expr` comparison):

```tcl
set minimum 1
puts [dict filter $stock script {item qty} {expr {$qty >= $minimum}}]
# => apples 5 pears 8
```

The word `script` is literal: it selects this form of `dict filter`.
The body can use variables from the surrounding code, such as `minimum`.

`dict filter` also has `key` and `value` forms (`dict filter dictionaryValue key pattern ...` and `dict filter dictionaryValue value pattern ...`).
Rather than running a loop body, those forms select pairs by matching keys or values against a glob (wildcard) pattern.

[loops]: https://exercism.org/tracks/tcl/concepts/loops
[dictionaries]: https://exercism.org/tracks/tcl/concepts/dictionaries
