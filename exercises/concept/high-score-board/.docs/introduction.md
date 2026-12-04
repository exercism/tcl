# Introduction

## Dictionaries

A Tcl dictionary (`dict`) is an ordered collection of key-value pairs.
Unlike a plain list, a dictionary maps named keys to values.
Like a list, a dictionary is a **value** -- you can pass it to procedures, return it from procedures, and nest dictionaries inside other dictionaries or lists.

### Creating and Reading Dictionaries

Create a dictionary with `dict create`, or use any list with an even number of alternating key-value elements:

```tcl
set colors [dict create red #ff0000 green #00ff00]
set colors_from_list {red #ff0000 green #00ff00}
set empty [dict create]
```

Read values with `dict get` and check for keys with `dict exists`:

```tcl
puts [dict get $colors red]
# => #ff0000

puts [dict exists $colors blue]
# => 0
```

Calling `dict get` on a missing key raises an error.
In Tcl 9.0+, use `dict getwithdefault` (or its alias `dict getdef`) to provide a fallback value when a key is absent:

```tcl
puts [dict getwithdefault $colors blue #0000ff]
# => #0000ff
```

### Updating Dictionaries (Value vs. Variable Name)

Subcommands that only read a dictionary take its **value** (`$d`).
Subcommands that modify a dictionary in place -- such as `dict set`, `dict unset`, and `dict incr` -- take the **variable name** (`d`, without `$`):

```tcl
set prefs [dict create theme light count 1]

dict set prefs font_size 14
dict unset prefs theme
dict incr prefs count 2

puts $prefs
# => count 3 font_size 14
```

Unlike the `unset` command for variables, `dict unset` does nothing (without raising an error) if the key does not exist.
`dict incr` adds an integer amount (default `1`) to a key's value, initializing a missing key to `0`.

You can also inspect all keys or values with `dict keys` and `dict values`:

```tcl
set ports [dict create http 80 https 443 ssh 22]

puts [dict keys $ports]
# => http https ssh
puts [dict values $ports]
# => 80 443 22
```

### Iterating and Transforming

Use `dict for` to iterate over key-value pairs, and `dict map` to build a new dictionary with transformed values.
Both take a two-variable list `{keyVar valueVar}`, a dictionary value, and a body script in braces.
On each pair, Tcl assigns the key and value to those variables and runs the body.
For `dict map`, the result of the last command in the body becomes the new value for that key in the returned dictionary:

```tcl
set prices [dict create apple 1.50 banana 0.80]

dict for {item price} $prices {
    puts "$item: $price"
}
# => apple: 1.50
# => banana: 0.80

set discounted [dict map {item price} $prices {
    expr {$price * 0.9}
}]
puts $discounted
# => apple 1.35 banana 0.72
```

### Nested Dictionaries

Many `dict` subcommands -- including `get`, `getwithdefault`, `exists`, `set`, and `unset` -- accept a path of multiple keys to access nested dictionaries directly:

```tcl
set config [dict create]
dict set config server host localhost
dict set config server port 8080

puts [dict get $config server port]
# => 8080

puts [dict getwithdefault $config server timeout 30]
# => 30
```

If an intermediate key (like `server` above) does not exist yet, `dict set` creates the nested dictionary automatically.
