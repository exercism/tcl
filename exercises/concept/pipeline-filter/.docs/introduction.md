# Introduction

## Lambdas and Apply

In Tcl, you do not always need to define a named `proc` for a short transformation or comparator.
You can represent an anonymous function (a **lambda**) as a list and invoke it with `apply`.

### Defining and Calling Lambdas (`apply`)

A lambda is a two-element list `{argList body}`, and `apply lambda ?arg ...?` runs it with the given arguments:

```tcl
set square {{x} {
    expr {$x * $x}
}}

puts [apply $square 6]
# => 36
```

Just like `proc`, `argList` supports multiple parameters, default values (`{x {step 1}}`), and variadic `args`:

```tcl
set add {{a {b 10}} {
    expr {$a + $b}
}}

puts [apply $add 5]
# => 15
puts [apply $add 5 3]
# => 8
```

### Using Lambdas with `lmap`, `lfilter`, and `lsort -command`

Because a lambda is just a list value, you can store it in a variable, pass it to a procedure, and apply it inside `lmap` or `lfilter`:

```tcl
set nums {1 2 3 4 5 6}
set isEven {{n} {expr {$n % 2 == 0}}}
set double {{n} {expr {$n * 2}}}

set evens [lfilter n $nums {apply $isEven $n}]
puts [lmap n $evens {apply $double $n}]
# => 4 8 12
```

To sort a list with custom ordering, `lsort` accepts a `-command cmdPrefix` option.
A **command prefix** is a command (and any leading arguments) to which `lsort` appends the two elements being compared as extra arguments.
Your comparison command must return a negative integer if the first element comes before the second, `0` if they are equal, or a positive integer if the first comes after the second.

Pass `[list apply $cmp]` as the command prefix to sort with a lambda:

```tcl
set byScoreDesc {{a b} {
    expr {[lindex $b 1] - [lindex $a 1]}
}}

set players {{alice 85} {bob 92} {carol 78}}
puts [lsort -command [list apply $byScoreDesc] $players]
# => {bob 92} {alice 85} {carol 78}
```

Notice `[list apply $byScoreDesc]` builds a two-element command prefix safely without string interpolation.
