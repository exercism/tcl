# Instructions

You are building a plugin sandbox that executes untrusted Tcl scripts inside `-safe` child interpreters with controlled host capabilities.

## 1. Sandboxed evaluation

Implement `evalSandboxed` taking `script` and an optional `commandLimit` (defaulting to `0`).

- Create a `-safe` child interpreter with `interp create -safe`.
- If `commandLimit > 0`, enforce a command limit with `interp limit $box commands -value $commandLimit`.
- Evaluate `script` inside the child interpreter with `interp eval` and return its result.
- Always delete the child interpreter in a `try ... finally` block so no child interpreters leak, even when `script` raises an error.

```tcl
evalSandboxed {set a 6; set b 7; expr {$a * $b}}
# => 42
```

## 2. Controlled alias API

Implement `runPluginWithApi` taking `script` and `configPairs` (a flat key-value list such as `{host localhost port 8080}`).

- Create a `-safe` child interpreter and expose two aliases via `interp alias`:
  - `config_get key`: return the value associated with `key` in `configPairs`, or raise `"unknown config key: $key"` if `key` is missing.
  - `emit msg`: record `msg` in an emitted-messages list.
- Evaluate `script`, delete the child interpreter in `try ... finally`, and return `{result emittedList}`.

```tcl
runPluginWithApi {
    emit "hi"
    config_get "host"
} [list "host" "localhost"]
# => localhost hi
```

## 3. Channel transfer into sandbox

Implement `runPluginWithPipe` taking `script`.

- Create a pipe using `chan pipe` and a `-safe` child interpreter.
- Transfer the write end of the pipe to the child with `interp transfer`, and bind its channel ID to the variable `out` inside the child.
- Evaluate `script` inside the child, then delete the child interpreter in `try ... finally` (which closes the transferred write end).
- Read all written output from the read end with `read -nonewline`, close the read end, and return the captured string.
