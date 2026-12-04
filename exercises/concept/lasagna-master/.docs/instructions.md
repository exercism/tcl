# Instructions

In this exercise, you will write helper procedures to prepare Lucian's lasagna -- handling optional arguments, variadic layer lists, early returns, and signature inspection.
No `proc` skeletons are provided in `lasagna-master.tcl`, so define each procedure yourself using the exact procedure and parameter names given in each task (Task 5 inspects parameter names directly).

You have five tasks.

## 1. Determine whether the lasagna is done

Implement the `cookingStatus` procedure that takes an optional `remainingTime` parameter in minutes:

- If `remainingTime` is `0`, return `"Lasagna is done."`.
- If `remainingTime` is greater than `0`, return `"Not done, please wait."`.
- If the caller omits `remainingTime`, return `"You forgot to set the timer."`.

```tcl
cookingStatus 12
# => Not done, please wait.

cookingStatus
# => You forgot to set the timer.
```

## 2. Estimate the preparation time

Implement the `preparationTime` procedure that takes `layerCount` (the number of layers) and an optional `avgPrepTime` in minutes.
When `avgPrepTime` is omitted, it should default to `2`.
Return the total preparation time in minutes.

```tcl
preparationTime 5
# => 10

preparationTime 5 3
# => 15
```

## 3. Compute the amounts of noodles and sauce needed

Implement the `quantities` procedure that accepts zero or more layer names via variadic `args`.
For each `"noodles"` layer, add `50` grams of noodles; for each `"sauce"` layer, add `0.2` liters of sauce.
Other layers do not require noodles or sauce.
Return a two-element list `{noodlesGrams sauceLiters}` (using `0` and `0.0` when none are needed).

```tcl
quantities sauce noodles sauce meat mozzarella noodles
# => 100 0.4
```

## 4. Scale the recipe

The original recipe makes `2` portions.
Implement the `scaleRecipe` procedure that takes a required `portions` count followed by zero or more ingredient amounts via variadic `args`.
Return a list of each amount scaled to the requested number of portions.
If `portions` is `0` or negative, or if no amounts are provided, return `{}` early.

```tcl
scaleRecipe 4 100 0.4 200
# => 200.0 0.8 400.0
```

## 5. Inspect optional parameters

Implement the `optionalParams` procedure that takes a procedure name `procName`.
Use `info args` and `info default` to return a list of the parameter names in `procName` that have a default value, in declaration order.

```tcl
optionalParams preparationTime
# => avgPrepTime
```
