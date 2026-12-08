# Introduction

## Booleans

Tcl does not have a separate boolean type.
Instead, boolean operations and checks always return the integer `1` for true and `0` for false, while accepting several human-readable boolean words as input.

### Boolean Literals

In boolean contexts, Tcl recognizes these case-insensitive literals:

- **True**: `1`, `true`, `yes`, `on`
- **False**: `0`, `false`, `no`, `off`

Inside a braced `expr {...}`, you can write boolean words directly without quotes, or pass them in variables:

```tcl
set active yes
set maintenance off

puts [expr {$active && !$maintenance}]
# => 1

puts [expr {true && false}]
# => 0
```

`expr` also treats `0` and `0.0` as false and any non-zero number (such as `42` or `-1.5`) as true.

### Logical Operators in `expr`

Use `expr {...}` to combine boolean values with `!` (NOT), `&&` (AND), and `||` (OR):

- `!x` returns `1` if `x` is false, and `0` if `x` is true.
- `x && y` returns `1` if both `x` and `y` are true, and `0` otherwise.
- `x || y` returns `1` if at least one of `x` or `y` is true, and `0` otherwise.

`!` has the highest precedence, followed by `&&`, then `||`.
Use parentheses `(...)` whenever you want to group conditions explicitly:

```tcl
set has_key false
set is_admin true
set locked false

puts [expr {($has_key || $is_admin) && !$locked}]
# => 1
```

Both `&&` and `||` **short-circuit** from left to right: `&&` skips its right operand as soon as the left operand is false, and `||` skips its right operand as soon as the left operand is true.

#### Returning Canonical `1` or `0`

When `expr` receives a single value with no operators, it returns that value unchanged (`expr {yes}` returns `"yes"`).
To normalize any valid boolean or numeric value to `1` or `0`, call the built-in `bool()` math function:

```tcl
set flag "yes"

puts [expr {$flag}]
# => yes

puts [expr {bool($flag)}]
# => 1
```

Avoid comparing boolean values with the `==` equality operator (such as `expr {$flag == true}` or `expr {$flag == 1}`).
In Tcl, `==` falls back to string comparison when either side is non-numeric, so `expr {"true" == 1}` and `expr {"yes" == "true"}` both evaluate to `0` (false)!
Instead, use the boolean values directly (as shown in the example above).

### Validating Booleans with `string is boolean`

Passing an invalid string like `"maybe"` to a logical operator or `bool()` raises an error.
To check safely whether a value is a valid boolean literal, use `string is boolean -strict`:

```tcl
puts [string is boolean -strict "true"]
# => 1

puts [string is boolean -strict "OFF"]
# => 1

puts [string is boolean -strict "maybe"]
# => 0

puts [string is boolean -strict 42]
# => 0
```

Always include `-strict`: without it, `string is boolean ""` returns `1` for an empty string.
Notice also that `string is boolean` checks strictly for boolean literals (`1`, `0`, `true`, `false`, `yes`, `no`, `on`, `off`, and unambiguous prefixes like `"t"` for `true`), so arbitrary numbers like `42` return `0`.

Tcl also provides `string is true -strict` and `string is false -strict` when you want to test for a specific boolean state without raising an error:

```tcl
puts [string is true -strict "on"]
# => 1

puts [string is false -strict "no"]
# => 1
```
