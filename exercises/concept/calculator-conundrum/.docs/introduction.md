# Introduction

## Error Handling

In Tcl, errors are not special exception objects; they are **return codes** accompanied by an error message and metadata.
Alongside its normal result (the value produced by `return` or the last command), every command also produces an internal integer status code: `0` (`ok`) for normal completion and `1` (`error`) when an error occurs.
Normally you only see the result value, because Tcl handles `0` (`ok`) silently.
When a command produces an error code (`1`), however, Tcl stops normal execution and unwinds the call stack until a `try` or `catch` handler intercepts it or the script terminates.

### Raising Errors (`error`, `throw`, and `return -code error`)

Tcl provides three main ways to signal an error:

- `error message` raises a generic error with the given message.
- `throw typeWords message` raises an error with a structured error code (space-separated words in braces, such as `{INPUT INVALID_PORT}`) and a human-readable `message`.
- `return -code error -errorcode typeWords message` returns an error directly from a procedure with optional metadata.

```tcl
proc parse_port {value} {
    # `string is integer -strict` checks for a whole number (covered in more detail later)
    if {![string is integer -strict $value]} {
        throw {INPUT INVALID_PORT} "port must be an integer, got: $value"
    }
    if {$value < 1 || $value > 65535} {
        error "port out of range: $value"
    }
    return $value
}
```

Use `throw` (or `return -code error -errorcode ...`) whenever callers need to distinguish specific error categories programmatically.

### Structured Handling with `try`

The `try` command evaluates a body and dispatches to `trap`, `on`, and `finally` clauses:

```tcl
try {
    set port [parse_port "abc"]
} trap {INPUT INVALID_PORT} {msg} {
    puts "Bad input: $msg"
} on error {msg} {
    puts "Other error: $msg"
} finally {
    puts "Done checking port"
}
# => Bad input: port must be an integer, got: abc
# => Done checking port
```

- `trap pattern {msgVar}` matches errors whose `-errorcode` starts with `pattern` (for example, `trap {INPUT}` matches `{INPUT INVALID_PORT}`).
  Clauses are checked in order, so place more specific patterns before general ones.
- `on code {msgVar}` matches by return code (`ok`, `error`, `return`, `break`, `continue`, or an integer).
  `on error` catches any error regardless of its `-errorcode`.
- `finally body` always runs after `try` (and any matching handler) finishes, whether it succeeded or raised an error.

The variable list `{msgVar}` can also be `{}` if you do not need the message, or `{msgVar optsVar}` to also capture an options dictionary (dictionaries are discussed elsewhere in the learning path).

### Quick Suppression with `catch`

For simple checks, `catch` evaluates a script and returns its numeric return code (`0` for `ok`, `1` for `error`).
It also stores the script's result (or error message) in an optional variable:

```tcl
if {[catch {expr {1 / 0}} result] == 1} {
    # caught status 1 (error)
    puts "Failed: $result"
}
# => Failed: divide by zero
```

For multi-branch error handling or cleanup guarantees, prefer `try` over `catch`.
