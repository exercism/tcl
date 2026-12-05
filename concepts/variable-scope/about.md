# About Variable Scope

Tcl uses lexical-by-frame scoping for procedures: every `proc` invocation starts with an empty local variable table (populated only by its parameters) and cannot see variables in the caller's frame or the global frame unless explicitly linked.

## `global` vs `variable`

- `global var1 ?var2 ...?` links local names inside a procedure to variables in the global namespace (`::`).
  It does not initialize a variable if it does not exist yet.
- `variable name ?value? ?name value ...?` links a local name to a variable in the **current namespace** (defaulting to `::` at top level, or the enclosing `namespace` when defined inside one).
  When `value` is given, `variable` sets the variable immediately; when `value` is omitted, it leaves any existing value untouched.

```tcl
set ::limit 50

proc checkLimit {n} {
    global limit
    return [expr {$n <= $limit}]
}
```

At top-level scope (outside any `proc`), `global` is a no-op because you are already in the global frame.

## Call-by-Reference with `upvar`

```text
upvar ?level? otherVar myVar ?otherVar myVar ...?
```

`upvar` binds `myVar` in the current frame to `otherVar` in a target frame:

- Relative levels: `1` (default) is the immediate caller, `2` is the caller's caller, and `0` is the current frame (useful for creating an alias to a variable whose name is stored in another variable).
- Absolute levels: `#0` is the global frame, `#1` is the first procedure frame below top level, and so on.

Always pass an explicit level (`upvar 1 $varName local`) when `varName` comes from a caller, because if the caller happens to pass a variable named `1` or `#0`, omitting `level` causes `upvar` to interpret `$varName` as the level instead!

### Creating vs Reading Linked Variables

Linking with `upvar` does not require `otherVar` to exist beforehand.
Reading `myVar` before it has been set raises an error, while `set myVar value` creates `otherVar` in the caller's frame.
Use `info exists myVar` to check whether `otherVar` already has a value.

## Interpreter Introspection (`info`)

| Subcommand | Returns |
| :--- | :--- |
| `info exists varName` | `1` if `varName` exists in the current scope, `0` otherwise |
| `info level` | Current stack depth (`0` at top level) |
| `info level number` | Command invocation list at stack level `number` (`0` = current proc) |
| `info vars ?pattern?` | Visible variable names matching `pattern` (default `*`) |
| `info locals ?pattern?` | Strictly local variable names (excludes `global` / `upvar` links) |
| `info globals ?pattern?` | Global variable names matching `pattern` |
| `info commands ?pattern?` | Visible command names matching `pattern` |
| `info procs ?pattern?` | User-defined procedure names matching `pattern` |

Note the distinction between `info vars` and `info locals`: `info vars` includes variables brought into scope via `global` or `upvar`, whereas `info locals` only reports variables that belong strictly to the current frame.
