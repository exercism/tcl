# Instructions

Your friend has been preparing recipes from around the world and keeps running into different volume measurements: cups, fluid ounces, teaspoons, tablespoons, and milliliters.
To help them out, build a `kitchen` namespace that groups the unit conversion procedures and exposes them as a single `kitchen` ensemble command.

The standard unit equivalents in milliliters are:

- `milliliter`: 1 ml
- `cup`: 240 ml (default, configurable via `setCupSize`)
- `fluid_ounce`: 30 ml
- `teaspoon`: 5 ml
- `tablespoon`: 15 ml

## 1. Convert units to milliliters

Create the `kitchen` namespace with `namespace eval kitchen`, export its public subcommands with `namespace export`, and expose the ensemble with `namespace ensemble create`.
Inside `kitchen`, implement `toMilliliter unit amount` to convert `amount` from `unit` into milliliters:

```tcl
kitchen toMilliliter cup 2
# => 480
kitchen toMilliliter teaspoon 3
# => 15
```

## 2. Convert milliliters to units

Inside `kitchen`, implement `fromMilliliter milliliters unit` to convert `milliliters` into `unit` as a floating-point number:

```tcl
kitchen fromMilliliter 480 cup
# => 2.0
kitchen fromMilliliter 15 teaspoon
# => 3.0
```

## 3. Convert between any two units

Inside `kitchen`, implement `convert amount fromUnit toUnit` to convert `amount` from `fromUnit` to `toUnit` as a floating-point number:

```tcl
kitchen convert 2 tablespoon teaspoon
# => 6.0
kitchen convert 4 fluid_ounce cup
# => 0.5
```

## 4. Configure cup size in the namespace

Different countries define a cup differently (for example, 240 ml in the US, 250 ml in metric recipes, or 200 ml in Japan).
Declare a namespace variable `cupMl` initialized to `240` inside `kitchen`.

Implement two subcommands:

- `kitchen cupSize` -- returns the current value of `cupMl`.
- `kitchen setCupSize ml` -- updates `cupMl` to `ml` and returns the new value.

All `cup` conversions in `toMilliliter`, `fromMilliliter`, and `convert` must use the current value of `cupMl`:

```tcl
kitchen setCupSize 250
# => 250
kitchen toMilliliter cup 2
# => 500
```

## 5. Query the namespace identity

Inside `kitchen`, implement `namespaceName` to return the fully qualified name of the current namespace:

```tcl
kitchen namespaceName
# => ::kitchen
```
