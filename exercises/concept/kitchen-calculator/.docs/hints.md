# Hints

## General

- Wrap all procedures and state inside `namespace eval kitchen { ... }`.
- List all six public subcommand names in `namespace export`, and call `namespace ensemble create` inside `kitchen` so callers can invoke `kitchen <subcommand> ...`.
- See the [Tcl namespace manual][namespace-man] and the [Tcl variable manual][variable-man] for full command details.

## 1. Convert units to milliliters

- You can use `switch -- $unit { ... }` to map each unit name to its milliliter factor.
- If you extract a private helper procedure (such as `unitFactor`), leave it out of `namespace export` so it stays internal to `kitchen`.

## 2. Convert milliliters to units

- Use `double(...)` inside `expr { ... }` so division produces a floating-point result (for example, `120 / double(240)` evaluates to `0.5` rather than integer `0`).

## 3. Convert between any two units

- Procedures inside `kitchen` can call sibling procedures in `kitchen` directly by their unqualified names (for example, calling `toMilliliter` and `fromMilliliter` from `convert`).

## 4. Configure cup size in the namespace

- Declare `variable cupMl 240` directly inside `namespace eval kitchen { ... }`.
- Inside any procedure that reads or updates `cupMl`, link it first with `variable cupMl`.

## 5. Query the namespace identity

- Call `namespace current` with no arguments to get the fully qualified name of the active namespace.

[namespace-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/namespace.html
[variable-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/variable.html
