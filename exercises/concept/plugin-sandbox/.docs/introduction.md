# Introduction

## Child Interpreters

Tcl lets you create completely isolated **child interpreters** inside a running `tclsh` process using the `interp` command.
Each child interpreter has its own commands, variables, and namespaces, and a **safe interpreter** (`-safe`) strips filesystem, network, and process-launching capabilities so you can sandbox untrusted scripts.

### Creating and Evaluating in a Child Interpreter

`interp create ?-safe? ?name?` creates a new interpreter and returns its name (and creates a matching command of that name).
Use `interp eval $child $script` to run code inside the child, and `interp delete $child` when you are finished:

```tcl
set child [interp create]
interp eval $child {set x 21}
puts [interp eval $child {expr {$x * 2}}]
# => 42
interp delete $child
```

Variables and procedures defined inside `$child` never leak into the parent interpreter.

### Sandboxing with `-safe`

Pass `-safe` to `interp create -safe` to create a restricted sandbox.
A safe interpreter omits or hides dangerous commands such as `open`, `exec`, `socket`, `file`, `cd`, and `exit`, while keeping pure computation commands (`expr`, `string`, `list`, `dict`, `proc`, `if`, `foreach`, `namespace`):

```tcl
set box [interp create -safe]
puts [interp eval $box {expr {2 + 3 * 4}}]
# => 14
interp delete $box
```

Attempting `interp eval $box {open "/etc/passwd" "r"}` fails with `invalid command name "open"`.

### Exposing a Controlled API with `interp alias`

Because a `-safe` child cannot access host state directly, you can expose specific safe procedures using `interp alias`:

```tcl
interp alias $srcInterp $srcCmd $targetInterp $targetCmd ?arg ...?
```

Using `{}` as `$targetInterp` refers to the parent (current) interpreter, and any extra arguments are automatically prepended when the child calls `$srcCmd`:

```tcl
proc applyDiscount {rate price} {
    return [expr {$price * (1.0 - $rate)}]
}

set box [interp create -safe]
interp alias $box discount {} applyDiscount 0.10
puts [interp eval $box {discount 100}]
# => 90.0
interp delete $box
```

### Sharing and Transferring Channels

If a sandboxed plugin needs to read or write a specific pre-opened channel (without getting access to `open`), use `interp share` or `interp transfer`:

- `interp share {} $chan $box` makes `$chan` usable in both the parent and `$box` (both must `close` it).
- `interp transfer {} $chan $box` moves `$chan` into `$box` and removes it from the parent.
