# TclOO Inheritance and Mixins

TclOO composes behavior from three layers: **superclasses** (inheritance), **mixins** (composable wrappers), and **filters** (cross-cutting (applying across all methods) method interceptors).
The `next` command connects these layers by delegating to the next matching implementation in the method chain.

## Inheritance with `superclass` and `next`

Declare `superclass ?Class ...?` inside `oo::class create` to inherit methods and variables from one or more parent classes.
Inside an overridden method or constructor, call `next ?arg ...?` to invoke the superclass implementation:

```tcl
oo::class create Greeter {
    method greet {name} {
        return "Hello, $name"
    }
}

oo::class create ExcitedGreeter {
    superclass Greeter

    method greet {name} {
        return "[next $name]!"
    }
}

set g [ExcitedGreeter new]
puts [$g greet "Ada"]
# => Hello, Ada!
$g destroy
```

In a subclass constructor, call `next ?arg ...?` explicitly if you want the parent constructor to run.

## Composable Wrappers with `mixin`

A **mixin** is a class prepended to the front of the method resolution chain.
When an object calls a method, any matching method in its mixin classes runs *before* the class's own method and can wrap or transform it with `next`:

```tcl
oo::class create UpperMixin {
    method greet {name} {
        return [string toupper [next $name]]
    }
}

oo::class create LoudGreeter {
    superclass Greeter
    mixin UpperMixin
}

set lg [LoudGreeter new]
puts [$lg greet "Ada"]
# => HELLO, ADA
$lg destroy
```

You can also attach mixins to a single instance using `oo::objdefine $obj mixin ?Class ...?`.

Each `mixin` (or `superclass`) statement replaces the previous list.
Use `mixin -append` (or `superclass -append`) to add to it.

## Cross-Cutting Interception with `filter`

A **filter** intercepts *every* method call on an object, regardless of the method name.
Inside a filter method, forward the call with `next {*}$args` (where `{*}` expands the `args` list into individual arguments), and use `self target` (which returns `{definingClass methodName}`) when you need to inspect which method was invoked:

```tcl
oo::class create CallLogger {
    variable log

    constructor {} {
        set log [list]
    }

    method _trace {args} {
        lassign [self target] _ methodName
        lappend log $methodName
        return [next {*}$args]
    }

    method history {} {
        return $log
    }

    filter _trace
}
```

Unexporting or prefixing filter methods (such as `_trace`) keeps them out of the normal public API, and `next {*}$args` ensures the target method still runs.

## Tcl 9 `oo::abstract` and `oo::singleton`

Tcl 9 includes two built-in metaclasses for common design patterns:

- `oo::abstract create Base { ... }` defines a base class that cannot be instantiated directly (`Base new` raises an error), but can be inherited via `superclass` or mixed in.
- `oo::singleton create Config { ... }` defines a class whose `new` (and `create`) always returns the exact same single instance.
