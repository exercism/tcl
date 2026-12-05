# Hints

## General

- Declare `variable speed batteryDrain battery distance` directly inside `oo::class create Car { ... }` so every method on `Car` shares access to those instance variables automatically.
- See the [Tcl oo::define manual][define-man] and the [Tcl oo::object manual][object-man] for full details.

## 1. Define the `Car` class with class-level instance variables

- In `constructor {carSpeed carBatteryDrain}`, assign the four variables with `set`.
- Use `incr distance $speed` and `incr battery -$batteryDrain` inside `drive`.

## 2. Encapsulate internal helper with `unexport`

- Place `unexport canDrive` inside the `oo::class create Car { ... }` body.
- Inside `drive` and `batteryDrained`, call `[my canDrive]`.

## 3. Define the `RaceTrack` class

- Use a `while` loop in `tryFinishCar` checking `![$car batteryDrained]` and `[$car distanceDriven] < $trackDistance`.

## 4. Customize a nitro car using `oo::objdefine`

- Methods added directly to an instance via `oo::objdefine $car { method drive {} { ... } }` do not inherit the class-level `variable` declaration automatically; declare `variable speed batteryDrain battery distance` directly inside the `oo::objdefine $car { ... }` block (or link each variable individually inside `drive` with its own `variable` command).

## 5. Handle unknown method calls on `Car`

- Define `method unknown {methodName args}` inside `Car` and return `"Unknown command: $methodName"`.

[define-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/define.html
[object-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/object.html
