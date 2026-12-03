# Instructions

You are building helper procedures for a developer scratchpad utility that formats short notes, assembles summary lines, looks up display presets, and cleans up temporary state.

You have four tasks to implement.

## 1. Format a labeled note

Define the `formatLabel` procedure that takes a `text` argument, binds a read-only constant `tag` to `"NOTE"` using `const`, and returns the formatted string `"[NOTE] <text>"`.

```tcl
formatLabel "buy milk"
# => [NOTE] buy milk
```

## 2. Build a summary line in place

Define the `buildLine` procedure that takes `prefix`, `first`, and `second` arguments, uses `append` to concatenate `<prefix>`, `": "`, `<first>`, `", "`, and `<second>` into a local variable in place, and returns the resulting string.

```tcl
buildLine "tags" "tcl" "variables"
# => tags: tcl, variables
```

## 3. Look up a display preset

Define the `lookupPreset` procedure that takes a `name` argument (`"short"`, `"medium"`, or `"long"`).
Inside the procedure, bind three local preset variables using `const`:

- `preset_short` with value `"1 line"`
- `preset_medium` with value `"5 lines"`
- `preset_long` with value `"20 lines"`

Use 1-argument `set` to look up and return the preset corresponding to `preset_<name>`.

```tcl
lookupPreset "medium"
# => 5 lines
```

## 4. Clean up temporary scratch variables

Define the `clearScratch` procedure that takes a `label` argument.
Inside the procedure:

1. Bind a temporary variable `scratch` to `$label` with `set`.
2. Delete `scratch` with `unset`.
3. Safely run `unset -nocomplain` on both `scratch` (now missing) and an uninitialized variable named `stale_cache`.
4. Return `"cleared: <label>"`.

```tcl
clearScratch "draft-1"
# => cleared: draft-1
```
