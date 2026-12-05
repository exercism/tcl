# TclOO Inheritance and Mixins

TclOO separates *what an object is* (its class and superclasses) from *cross-cutting behaviors* (mixins and filters) using a single unified call chain navigated with `next`.

## Method Resolution Order (MRO)

When a method is invoked on an object, TclOO builds a linear chain of implementations in the following order:

1. **Filters** (instance filters, then class filters, then superclass filters).
2. **Mixins** (instance mixins, then class mixins, in left-to-right order).
3. **The object's own methods** (defined via `oo::objdefine`).
4. **The class's methods**, followed by its **superclasses** (depth-first, left-to-right, with shared diamond ancestors visited only once after all subclasses).

Calling `next ?arg ...?` advances one step down this chain.
If `next` is called at the end of the chain with no further implementation, TclOO raises an error (unless a `filter` is delegating to a method that exists further down).

## `superclass` and `next`

`superclass ?Class ...?` supports both single and multiple inheritance:

```tcl
oo::class create Base {
    variable tag
    constructor {t} {
        set tag $t
    }
    method tag {} {
        return $tag
    }
}

oo::class create Tagged {
    superclass Base
    constructor {t} {
        next [string trim $t]
    }
}
```

Unlike some languages, TclOO does **not** automatically call parent constructors -- you must invoke `next` explicitly in the subclass constructor if parent initialization is needed.
To jump directly to a specific ancestor's implementation (skipping intermediate classes), use `nextto ClassName ?arg ...?`.

## `mixin`

A mixin is an ordinary `oo::class` (or `oo::abstract`) attached with `mixin ?Class ...?` inside a class definition or via `oo::objdefine $obj mixin ?Class ...?`:

- Mixins run *before* the target class's own methods, making them ideal for decorators, caching, validation, and middleware pipelines.
- Passing `mixin` with no class names (`oo::objdefine $obj mixin`) removes all instance-level mixins.
- Mixin constructors do not run when attaching a mixin to an already-created object, so design mixins to rely on `variable` declarations or lazy initialization rather than mandatory constructors.

## `filter`

`filter ?methodName ...?` designates one or more methods on the class or object as filters that intercept *every* method invocation (including `my` calls inside the object):

```tcl
oo::class create Guarded {
    method _guard {args} {
        lassign [self target] _ methodName
        if {$methodName eq "secret"} {
            error "access denied"
        }
        return [next {*}$args]
    }

    method secret {} { return "42" }
    method public {} { return "ok" }

    filter _guard
}
```

Use `self target` to get `{definingClass methodName}` (or `self next` to inspect the next implementation in the chain).

## Tcl 9 `oo::abstract` and `oo::singleton`

### `oo::abstract`

`oo::abstract create Name { ... }` creates a class that cannot be instantiated directly with `new` or `create`:

```tcl
oo::abstract create PluginBase {
    method name {} {
        error "must override name"
    }
}
```

Subclasses inherit from `PluginBase` via `superclass PluginBase` and can be instantiated normally.

### `oo::singleton`

`oo::singleton create Name { ... }` ensures only one instance of `Name` exists; repeated calls to `Name new` return the exact same object command:

```tcl
oo::singleton create AppRegistry {
    variable count
    constructor {} {
        set count 0
    }
    method nextId {} {
        return [incr count]
    }
}

set a [AppRegistry new]
set b [AppRegistry new]
puts [expr {$a eq $b}]
# => 1
```
