# Instructions

You are building a set of Tcl utility procedures that operate directly on variables in their caller's scope, maintain shared global state, and inspect the running interpreter.

## 1. Increment a caller's variable in place

Implement `incrementBy {varName {amount 1}}` to add `amount` (defaulting to `1`) to the variable named `varName` in the caller's frame and return the updated value:

```tcl
set score 10
incrementBy score
# => 11 (and $score is now 11)
```

## 2. Swap two caller variables

Implement `swapVars {varA varB}` to exchange the values of `varA` and `varB` in the caller's frame:

```tcl
set first "alpha"
set second "beta"
swapVars first second
# $first is now "beta", $second is now "alpha"
```

## 3. Ensure a default value for a caller variable

Implement `ensureDefault {varName defaultValue}` to check whether `varName` exists in the caller's frame:

- If `varName` does not exist, set it to `defaultValue`.
- If `varName` already exists (even if its value is `""`), leave it unchanged.
- Return the variable's value in either case.

## 4. Update a global counter

Implement `bumpGlobalCounter {{step 1}}` to maintain a global variable named `callCounter`:

- If `callCounter` does not exist in global scope yet, initialize it to `0`.
- Increment `callCounter` by `step` (defaulting to `1`) and return the new count.

## 5. Check whether a command exists

Implement `commandExists {cmdName}` to return `1` if `cmdName` is a defined command in the interpreter, or `0` otherwise:

```tcl
commandExists "set"
# => 1
commandExists "noSuchCommand"
# => 0
```

## 6. Inspect the current call stack depth

Implement `stackDepth {}` to return the current call stack depth reported by `info level`.
