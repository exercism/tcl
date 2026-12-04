# Dictionaries

A Tcl dictionary (`dict`) is an ordered collection of key-value pairs.
Unlike Tcl's associative `array` (which is a variable-backed collection), a dictionary is a **first-class value** -- you can pass it to procedures, return it from procedures, and nest dictionaries inside other dictionaries or lists.

## Creating and Reading Dictionaries

Create a dictionary with `dict create`, or use any list with an even number of elements:

```tcl
set colors [dict create red #ff0000 green #00ff00]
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

## Updating Dictionaries (Value vs. Variable Name)

Subcommands that only read a dictionary take its **value** (`$d`).
Subcommands that modify a dictionary in place -- such as `dict set` and `dict unset` -- take the **variable name** (`d`, without `$`):

```tcl
set prefs [dict create theme light]

dict set prefs font_size 14
dict unset prefs theme

puts $prefs
# => font_size 14
```

You can also inspect all keys or values with `dict keys` and `dict values`:

```tcl
set ports [dict create http 80 https 443 ssh 22]

puts [dict keys $ports]
# => http https ssh
puts [dict values $ports]
# => 80 443 22
```

## Iterating and Transforming

Use `dict for` to iterate over key-value pairs, and `dict map` to build a new dictionary with transformed values:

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

## Scoped Updates (`dict update` and `dict with`)

`dict update` binds selected keys to local variables for the duration of a script block, then writes any changes (including `unset`) back into the dictionary variable:

```tcl
set stats [dict create hits 10 misses 2]

dict update stats hits h misses m {
    incr h
    set m 0
}
puts $stats
# => hits 11 misses 0
```

`dict with` binds **all** keys in the dictionary to local variables of the same name:

```tcl
set point [dict create x 3 y 4]

dict with point {
    set x [expr {$x * 2}]
    set y [expr {$y * 2}]
}
puts $point
# => x 6 y 8
```

## Nested Dictionaries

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
