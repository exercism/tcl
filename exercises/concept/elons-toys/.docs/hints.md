# Hints

## General

- Define the class with `oo::class create RemoteControlCar { ... }`.
- Every object has its own namespace, so using `variable` inside `constructor` and `method` bodies keeps each car's state separate.
- See the [Tcl oo::class manual][class-man], the [Tcl my manual][my-man], and the [Tcl self manual][self-man] for full details.

## 1. Create a brand-new remote-controlled car

- Declare `constructor {} { ... }` inside the `RemoteControlCar` class body; it runs automatically when a car is created with `new` or `create`.
- `variable` accepts an optional initial value (`variable name value`), so you can declare and initialize each instance variable in one command inside the constructor.

## 2. Display the distance driven

- Methods do not automatically see instance variables declared in the constructor; use `variable` inside `distanceDisplay` to link `distance` into the method's scope.
- Once linked, interpolate it into the display string described in the instructions.

## 3. Display the battery percentage

- Link `battery` into `batteryDisplay` with `variable`, just as you did for `distance`.
- Handle the empty-battery case first with a conditional check, and otherwise format the remaining percentage (braces like `${battery}` keep the variable name clearly separated from the trailing `%`).

## 4. Drive the car

- Link both `battery` and `distance` in `method drive {}` with `variable`.
- Guard the updates with `if {$battery > 0}` and use `incr` to update `distance` and `battery`.

## 5. Report status and object identity

- Inside a method, `my` invokes another method on the current object, so `status` can reuse `distanceDisplay` and `batteryDisplay` and combine their results.
- Called with no arguments, `self` returns the current object's command name, which `carName` can return directly.

[class-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/class.html
[my-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/my.html
[self-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/self.html
