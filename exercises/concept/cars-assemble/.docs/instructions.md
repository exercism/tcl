# Instructions

In this exercise, you will write code to analyze the production of an assembly line in a car factory.
The assembly line's speed can range from `0` (off) to `10` (maximum).

At its lowest speed (`1`), `221` cars are produced each hour.
The production increases linearly with the speed, so at speed `4` it produces `4 * 221 = 884` cars per hour.
However, higher speeds increase the likelihood that faulty cars are produced, which then have to be discarded.

You have five tasks to implement.

## 1. Calculate the production rate per hour

Define the `productionRatePerHour` procedure that takes an integer `speed` (from `0` to `10`) and calculates the assembly line's production rate per hour, taking into account its success rate:

- `0`: `0.0` cars produced per hour.
- `1` to `4`: `100%` success rate (`1.0`).
- `5` to `8`: `90%` success rate (`0.9`).
- `9`: `80%` success rate (`0.8`).
- `10`: `77%` success rate (`0.77`).

Note that the value returned is a floating-point number.

```tcl
productionRatePerHour 6
# => 1193.4
```

## 2. Calculate the number of working items produced per minute

Define the `workingItemsPerMinute` procedure that takes an integer `speed` and calculates how many working cars are produced per minute.
Note that the value returned is an integer (truncated toward zero).

```tcl
workingItemsPerMinute 6
# => 19
```

## 3. Classify the speed band

Define the `speedBand` procedure that takes an integer `speed` and returns its speed band name:

- `0`: `"idle"`
- `1` to `4`: `"low"`
- `5` to `8`: `"medium"`
- `9` or `10`: `"high"`
- Any other value (including negative numbers): `"invalid"`

```tcl
speedBand 7
# => medium

speedBand -1
# => invalid
```

## 4. Check the shift quota status

Define the `statusLabel` procedure that takes the integer `workingItems` (cars produced per minute) and returns `"quota met"` if `workingItems` is at least `15`, or `"below quota"` otherwise.

```tcl
statusLabel 19
# => quota met

statusLabel 10
# => below quota
```

## 5. Classify a diagnostic alert code

Define the `classifyAlert` procedure that takes a diagnostic `code` string and maps it to a severity label based on its prefix:

- Starts with `OK_`: `"normal"`
- Starts with `WARN_`: `"warning"`
- Starts with `ERR_`: `"critical"`
- Anything else: `"unknown"`

```tcl
classifyAlert "WARN_TEMP_HIGH"
# => warning
```
