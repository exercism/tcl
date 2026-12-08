# Introduction

## Quoting and Substitution

In Tcl, braces (`{}`) and double quotes (`""`) are not string-literal delimiters like in many other languages -- they are **grouping** mechanisms.
Both group multiple words (including spaces and newlines) into a single argument, but they differ in whether Tcl performs **substitution** on the contents.

### Braces (`{}`): Literal Grouping

Braces prevent all variable, command, and backslash substitutions inside them.
Use braces when you want text to be passed literally, or when passing code blocks and expressions whose evaluation should be deferred.

```tcl
set name "Ada"
puts {Hello, $name! [string length $name]}
# => Hello, $name! [string length $name]
```

### Double Quotes (`""`): Grouping with Substitution

Double quotes group words into a single argument while allowing variable (`$`), command (`[...]`), and backslash (`\`) substitutions.

```tcl
set name "Ada"
puts "Hello, $name! Your name has [string length $name] letters."
# => Hello, Ada! Your name has 3 letters.
```

Here, `string length` returns the number of characters in `$name`.

### Variable Substitution (`$`)

A `$` followed by a variable name substitutes the variable's value.
Wrap the variable name in braces (`${name}`) when it is immediately followed by letters, digits, or underscores that would otherwise be parsed as part of the name.

```tcl
set item "file"
puts "$item_backup.txt"
# => can't read "item_backup": no such variable
puts "${item}_backup.txt"
# => file_backup.txt
```

### Command Substitution (`[...]`)

Square brackets `[...]` execute the enclosed Tcl script and substitute its return value into the surrounding word.

```tcl
set greeting "hello"
puts "Upper: [string toupper $greeting]"
# => Upper: HELLO
```

Here, `string toupper` returns an uppercase copy of `$greeting`.

### Backslash Escaping (`\`)

Use a backslash `\` to treat special characters (`$`, `[`, `"`, `\`) literally inside double quotes or unquoted words, or to insert control characters such as `\n` (newline) and `\t` (tab).

```tcl
set price 10
puts "Cost: \$$price\nStatus: \[ok\]"
# => Cost: $10
# => Status: [ok]
```
