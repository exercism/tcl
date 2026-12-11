# TclOO Basics

Tcl 9 includes TclOO, a built-in object-oriented system (`oo::class`, `oo::object`) with no external packages required.
Every TclOO object is backed by its own namespace, so the `variable` command you already use in namespaces also stores per-object instance state.

## Defining a Class (`oo::class create`)

Use `oo::class create ClassName { ... }` to define a class, `constructor` to initialize a new object, and `method` to define operations on it:

```tcl
oo::class create Counter {
    constructor {{start 0}} {
        variable count $start
    }

    method increment {{step 1}} {
        variable count
        incr count $step
    }

    method value {} {
        variable count
        return $count
    }
}
```

Constructors and methods accept the same parameter features as `proc` (such as default values and `args`).
Inside any constructor or method, `variable count` links to the `count` variable in that object's own namespace, keeping each instance's state separate.

## Creating and Destroying Objects (`new`, `create`, `destroy`)

Every class is itself a command with `new` and `create` methods:

- `ClassName new ?arg ...?` creates an object with an automatically generated name and returns that command name.
- `ClassName create objName ?arg ...?` creates an object with the explicit command name `objName`.

In TclOO, an object is a command -- you invoke methods on it as subcommands, and delete it with `destroy`:

```tcl
set c [Counter new 10]
$c increment 5
puts [$c value]
# => 15
$c destroy

Counter create namedCounter
namedCounter increment
puts [namedCounter value]
# => 1
namedCounter destroy
```

You can also define a `destructor { ... }` block inside the class body; TclOO runs it automatically whenever an object is destroyed (via `destroy` or when its command is deleted).
Objects are not garbage collected, so destroy every object you create once you are done with it.

## Calling Sibling Methods (`my`) and Object Identity (`self`)

Inside a method or constructor, use `my methodName ?arg ...?` to call another method on the same object:

```tcl
oo::class create Greeter {
    constructor {who} {
        variable name $who
    }

    method salutation {} {
        variable name
        return "Hello, $name"
    }

    method greet {} {
        return "[my salutation]!"
    }
}

set g [Greeter new "Tcl"]
puts [$g greet]
# => Hello, Tcl!
$g destroy
```

Use `self` inside a method to inspect the current object or call context -- `self` (or `self object`) returns the current object's command name, `self class` returns the class that defined the currently running method, and `self namespace` returns the object's backing namespace.
