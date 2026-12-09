# Hints

## General

- A `variable` declaration placed directly inside a class body (outside any method) makes those instance variables available to every constructor and method of that class automatically.
- See the [Tcl oo::define manual][define-man] and the [Tcl oo::object manual][object-man] for full details.

## 1. Define the `Car` class with class-level instance variables

- Because the instance variables are declared at the class level, you can read and assign them directly with `set` or `incr` inside the constructor and methods without repeating `variable`.
- Remember that `incr` accepts a negative increment to subtract.

## 2. Encapsulate internal helper with `unexport`

- `unexport` inside the class body hides a method from external callers (`$car ...`), while still allowing internal calls via `my`.
- Both `drive` and `batteryDrained` can reuse `canDrive` through `my` instead of duplicating the battery check.

## 3. Define the `RaceTrack` class

- Use a `while` loop in `tryFinishCar` that keeps driving the car as long as its battery is not drained and it has not yet reached `trackDistance`.
- After the loop ends, compare the car's distance driven against `trackDistance` to decide whether to return `1` or `0`.

## 4. Customize a nitro car using `oo::objdefine`

- Methods added directly to an instance via `oo::objdefine` do not inherit the class-level `variable` declaration automatically.
- Either declare the needed instance variables inside the `oo::objdefine` block or link them inside the overridden method with `variable`.

## 5. Handle unknown method calls on `Car`

- TclOO automatically routes calls to any unrecognized or unexported method on an object to its `unknown` method, passing the attempted method name as the first argument.
- Accept `args` after `methodName` so calls with extra arguments still match.

[define-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/define.html
[object-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/object.html
