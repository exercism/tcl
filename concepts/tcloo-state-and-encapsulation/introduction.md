# TclOO State and Encapsulation

In [TclOO Basics][tcloo-basics], each method linked to object state by repeating `variable name` inside its body.
TclOO lets you declare instance variables once at the class level, control which methods are public or private, customize classes and individual objects after creation, and intercept unknown method calls.

## Class-Level Instance Variables (`variable`)

Declare `variable ?name ...?` directly inside `oo::class create` (outside any method) to automatically make those instance variables available in the class's constructor and every method:

```tcl
oo::class create Wallet {
    variable balance

    constructor {{initial 0}} {
        set balance $initial
    }

    method deposit {amount} {
        incr balance $amount
    }

    method balance {} {
        return $balance
    }
}

set w [Wallet new 50]
$w deposit 25
puts [$w balance]
# => 75
$w destroy
```

Each instance still gets its own separate `balance` variable in its private namespace, without repeating `variable balance` in every method.

## Exported vs. Unexported Methods (`export`, `unexport`)

By default, TclOO exports methods whose names begin with a lowercase letter (`a`--`z`) and leaves all other methods unexported.
Unexported methods cannot be called from outside via `$obj methodName`, but can still be called internally via `my methodName`.

Use `export` and `unexport` inside the class body to override these defaults:

```tcl
oo::class create Account {
    variable balance

    constructor {initial} {
        set balance $initial
    }

    method validate {amount} {
        return [expr {$amount > 0}]
    }

    method deposit {amount} {
        if {[my validate $amount]} {
            incr balance $amount
        }
        return $balance
    }

    unexport validate
}

set acc [Account new 100]
puts [$acc deposit 20]
# => 120
$acc destroy
```

Calling `$acc validate 10` from outside now fails because `validate` is unexported.

## Modifying Classes and Objects (`oo::define`, `oo::objdefine`)

Use `oo::define ClassName { ... }` to add or replace methods, variables, or exports on an existing class after it is created.
Objects that already exist see the new methods immediately, but a new constructor does not run for them.
Use `oo::objdefine objName { ... }` to customize a single object instance without affecting other instances of its class:

```tcl
set special [Account new 100]
oo::objdefine $special {
    method deposit {amount} {
        variable balance
        incr balance [expr {$amount * 2}]
        return $balance
    }
}

puts [$special deposit 10]
# => 120
$special destroy
```

Notice that a method added directly to an object via `oo::objdefine` is not part of the class's `variable` declaration list, so it uses `variable balance` inside the method body to link to the object's `balance` variable.

## Handling Unknown Methods (`unknown`)

If a caller invokes a method name that does not exist (or is unexported) on an object, TclOO checks if the object defines an `unknown` method:

```tcl
oo::class create Echo {
    method unknown {methodName args} {
        return "Unhandled method: $methodName"
    }
}

set e [Echo new]
puts [$e ping]
# => Unhandled method: ping
$e destroy
```

The `unknown` method receives the requested `methodName` followed by any arguments in `args`.

[tcloo-basics]: https://exercism.org/tracks/tcl/concepts/tcloo-basics
