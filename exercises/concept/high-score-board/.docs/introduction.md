# Introduction

## Dictionaries

A Tcl dictionary (`dict`) is an ordered collection of key-value pairs.
Unlike a plain list, a dictionary maps named keys to values.
Like a list, a dictionary is a **value**.
You can pass it to procedures, return it from procedures, and nest it inside other dictionaries or lists.

### Creating and Reading Dictionaries

Create a dictionary with `dict create`, or use any list with an even number of alternating key-value elements:

```tcl
set colors [dict create "red" "#ff0000" "green" "#00ff00"]
set colors_from_list {"red" 255 "green" 128}
set empty [dict create]
```

Read values with `dict get` and check for keys with `dict exists`:

```tcl
puts [dict get $colors "red"]
# => #ff0000

puts [dict exists $colors "blue"]
# => 0
```

Calling `dict get` on a missing key raises an error:

```tcl
dict get $colors "blue"
# => key "blue" not known in dictionary
```

In Tcl 9.0+, use `dict getwithdefault` (or its alias `dict getdef`) to provide a fallback value when a key is absent:

```tcl
puts [dict getwithdefault $colors "blue" "#0000ff"]
# => #0000ff
```

### Updating Dictionaries (Value vs. Variable Name)

Subcommands that only read a dictionary take its **value** (`$d`).
Subcommands that modify a dictionary in place take the **variable name** (`d`, without `$`).
Examples are `dict set`, `dict unset` and `dict incr`:

```tcl
set prefs [dict create "theme" "light" "count" 1]

dict set prefs "font_size" 14
dict unset prefs "theme"
dict incr prefs "count" 2

puts $prefs
# => count 3 font_size 14
```

Unlike the `unset` command for variables, `dict unset` does nothing (without raising an error) if the key does not exist.
`dict incr` adds an integer amount (default `1`) to a key's value, initializing a missing key to `0`.

You can also inspect all keys or values with `dict keys` and `dict values`:

```tcl
set ports [dict create "http" 80 "https" 443 "ssh" 22]

puts [dict keys $ports]
# => http https ssh
puts [dict values $ports]
# => 80 443 22
```

Later in the learning path you will learn `dict for` and `dict map`, which visit each key-value pair.

### Nested Dictionaries

Many `dict` subcommands accept a path of multiple keys to reach nested dictionaries directly.
These include `get`, `getwithdefault`, `exists`, `set` and `unset`:

```tcl
set config [dict create]
dict set config "server" "host" "localhost"
dict set config "server" "port" 8080

puts [dict get $config "server" "port"]
# => 8080

puts [dict getwithdefault $config "server" "timeout" 30]
# => 30
```

If an intermediate key (like `server` above) does not exist yet, `dict set` creates the nested dictionary automatically.
