# Instructions

In this exercise you will organize a remote-controlled car race!
You will encapsulate car and race-track state using class-level `variable` declarations, hide internal helpers with `unexport`, customize individual cars with `oo::objdefine`, and handle unrecognized method calls with `unknown`.

## 1. Define the `Car` class with class-level instance variables

Create `oo::class create Car` with class-level `variable speed batteryDrain battery distance`.
Implement:

- `constructor {carSpeed carBatteryDrain}` -- sets `speed` and `batteryDrain` from arguments, `battery` to `100`, and `distance` to `0`.
- `distanceDriven` -- returns the total distance driven.
- `batteryDrained` -- returns `1` if `battery < batteryDrain`, otherwise `0`.
- `drive` -- if the battery is not drained, adds `speed` to `distance` and subtracts `batteryDrain` from `battery`.

```tcl
set car [Car new 5 2]
$car drive
$car distanceDriven
# => 5
$car batteryDrained
# => 0
```

## 2. Encapsulate internal helper with `unexport`

Add an internal helper method `canDrive` on `Car` that returns `1` when `battery >= batteryDrain`, otherwise `0`.
Mark `canDrive` with `unexport canDrive` so it can only be called internally via `my canDrive` and is not part of `Car`'s public interface.

## 3. Define the `RaceTrack` class

Create `oo::class create RaceTrack` with a class-level `variable trackDistance`:

- `constructor {distance}` -- initializes `trackDistance`.
- `tryFinishCar {car}` -- drives `car` repeatedly while `![$car batteryDrained]` and `[$car distanceDriven] < $trackDistance`, then returns `1` if `[$car distanceDriven] >= $trackDistance`, otherwise `0`.

```tcl
set car [Car new 5 2]
set track [RaceTrack new 100]
$track tryFinishCar $car
# => 1
```

## 4. Customize a nitro car using `oo::objdefine`

Implement a procedure `makeNitroCar {speed batteryDrain}` that creates a `Car` instance with `Car new $speed $batteryDrain` and uses `oo::objdefine` on that instance to override its `drive` method.
The nitro `drive` method moves at `2 * speed` per drive while still draining `batteryDrain` (only when `[my canDrive]` is true).

Other `Car` instances must remain unaffected.

## 5. Handle unknown method calls on `Car`

Add an `unknown` method on `Car` with signature `method unknown {methodName args}` that returns `"Unknown command: $methodName"` whenever an unrecognized (or unexported) method is called on a `Car`:

```tcl
$car honk
# => Unknown command: honk
```
