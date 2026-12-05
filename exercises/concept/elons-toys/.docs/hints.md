# Hints

## General

- Define the class with `oo::class create RemoteControlCar { ... }`.
- Every object has its own namespace, so using `variable` inside `constructor` and `method` bodies keeps each car's state separate.
- See the [Tcl oo::class manual][class-man], the [Tcl my manual][my-man], and the [Tcl self manual][self-man] for full details.

## 1. Create a brand-new remote-controlled car

- Declare `constructor {} { ... }` inside `oo::class create RemoteControlCar { ... }`.
- Use `variable battery 100` and `variable distance 0` inside the constructor.

## 2. Display the distance driven

- Link `distance` inside `method distanceDisplay {}` with `variable distance` before returning `"Driven $distance meters"`.

## 3. Display the battery percentage

- Link `battery` inside `method batteryDisplay {}` with `variable battery`.
- Check `if {$battery == 0}` first to return `"Battery empty"`, otherwise return `"Battery at ${battery}%"`.

## 4. Drive the car

- Link both `battery` and `distance` in `method drive {}` with `variable`.
- Guard the updates with `if {$battery > 0}` and use `incr` to update `distance` and `battery`.

## 5. Report status and object identity

- Inside `status`, call `[my distanceDisplay]` and `[my batteryDisplay]`.
- Inside `carName`, return `[self]`.

[class-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/class.html
[my-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/my.html
[self-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/self.html
