# Define each `proc` for Lasagna Master yourself below, keeping the exact
# procedure and parameter names shown (Task 5 inspects parameter names).
#
# Use `proc` with default parameter values (`{param default}`), variadic
# `args`, early `return`, and `info args` / `info default`.

# 1. cookingStatus ?remainingTime?
#    Takes an optional remaining time in minutes (defaulting to an unset/sentinel
#    value such as -1) and returns:
#    - "Lasagna is done." when remainingTime is 0
#    - "Not done, please wait." when remainingTime is greater than 0
#    - "You forgot to set the timer." when no argument is given

# 2. preparationTime layerCount ?avgPrepTime?
#    Takes the number of layers and an optional average preparation time per
#    layer in minutes (default 2), and returns the total preparation time.

# 3. quantities ?layer ...?
#    Takes zero or more layer names as variadic `args` and returns a two-element
#    list `{noodlesGrams sauceLiters}` (50 grams per "noodles" layer, 0.2 liters
#    per "sauce" layer).

# 4. scaleRecipe portions ?amount ...?
#    Takes the desired number of portions (based on a 2-portion recipe) and zero
#    or more ingredient amounts as variadic `args`, returning a list of the
#    scaled amounts (or `{}` if portions <= 0 or no amounts are given).

# 5. optionalParams procName
#    Takes a procedure name and uses `info args` and `info default` to return
#    a list of parameter names in `procName` that have a default value.
