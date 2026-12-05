# Instructions

In this exercise you will be playing around with a remote-controlled car, which you have finally saved enough money for to buy.

Cars start with full (100%) batteries and 0 meters driven.
Each time you drive the car using the remote control, it covers 20 meters and drains one percent of the battery.

The remote-controlled car has a fancy LED display that shows two bits of information:

- The total distance it has driven, displayed as: `"Driven <METERS> meters"`.
- The remaining battery charge, displayed as: `"Battery at <PERCENTAGE>%"` (or `"Battery empty"` when the battery reaches 0).

## 1. Create a brand-new remote-controlled car

Define the `RemoteControlCar` class using `oo::class create`.
In its `constructor {}`, initialize two instance variables with `variable`: `battery` to `100` and `distance` to `0`.

Callers will instantiate cars using `RemoteControlCar new` or `RemoteControlCar create <name>`:

```tcl
set car [RemoteControlCar new]
```

## 2. Display the distance driven

Implement the `distanceDisplay` method on `RemoteControlCar` to return the distance as displayed on the LED display:

```tcl
$car distanceDisplay
# => Driven 0 meters
```

## 3. Display the battery percentage

Implement the `batteryDisplay` method on `RemoteControlCar` to return the battery percentage as displayed on the LED display:

```tcl
$car batteryDisplay
# => Battery at 100%
```

When the battery reaches `0`, `batteryDisplay` must return `"Battery empty"`.

## 4. Drive the car

Implement the `drive` method on `RemoteControlCar` to update the distance driven and battery percentage:

- Each call to `drive` while `battery > 0` increases `distance` by `20` and decreases `battery` by `1`.
- Calling `drive` when the battery is `0` has no effect on either `distance` or `battery`.

```tcl
$car drive
$car distanceDisplay
# => Driven 20 meters
$car batteryDisplay
# => Battery at 99%
```

## 5. Report status and object identity

Implement two more methods on `RemoteControlCar`:

- `status` -- uses `my` to call `distanceDisplay` and `batteryDisplay` on the current object, returning `"<distanceDisplay>; <batteryDisplay>"`.
- `carName` -- returns the object's command name using `self`.

```tcl
$car status
# => Driven 20 meters; Battery at 99%
```
