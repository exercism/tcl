# Introduction

## Variables

In Tcl, variables are untyped bindings from a name to a value.
A variable does not have a fixed type and can be rebound to any value at any time:

```tcl
set value "hello"
set value 42
```

### Value (`$var`) vs. Variable Name (`var`)

A key distinction in Tcl is whether a command expects a **value** or a **variable name**.
Prefixing a name with `$` substitutes the variable's value before the command runs.
Omitting `$` passes the variable's name so the command can read, modify, or remove the binding itself:

```tcl
set greeting "Hello"
puts $greeting
# => Hello
```

Here, `set` receives the variable name `greeting`, while `puts` receives the substituted value `"Hello"`.
As you proceed through the lessons, you will encounter many Tcl commands that require a variable name as an argument.

### Reading and Writing with `set`

Called with two arguments, `set varName value` creates or updates a variable and returns the new value.
Called with one argument, `set varName` returns the variable's current value, which also lets you look up a variable whose name is stored in another variable:

```tcl
set role_admin "full access"
set role_guest "read only"

set key "role_guest"
puts [set $key]
# => read only

set suffix "admin"
set key "role_$suffix"
puts [set $key]
# => full access
```

### Appending In Place (`append`)

Use `append` to concatenate one or more strings onto an existing variable's value in place, or create the variable if it does not yet exist:

```tcl
set log "start"
append log " -> step1" " -> done"
puts $log
# => start -> step1 -> done
```

Notice that `append` takes the variable name (`log`), not `$log`.
It updates the variable's bound value in place and returns the new string.

### Removing Variables (`unset`)

Use `unset` to delete one or more variables by name.
Pass `-nocomplain` when the variable might not exist so `unset` succeeds without raising an error:

```tcl
set temp "draft"
unset temp
unset -nocomplain temp missing_var
```

### Read-Only Variables in Tcl 9 (`const`)

Variables created with `set` or `append` can be reassigned or deleted at any time.
When a binding should stay fixed for the lifetime of its procedure or script, Tcl 9 provides `const`:

```tcl
const MAX_RETRIES 3
puts $MAX_RETRIES
# => 3
```

Any attempt to `set`, `append`, or `unset` a constant raises an error.
