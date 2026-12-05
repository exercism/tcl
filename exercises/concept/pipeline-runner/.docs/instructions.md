# Instructions

You are building a cross-platform process runner that executes child Tcl scripts, streams pipeline output, inspects CLI argument globals, and tracks background processes with Tcl 9 `tcl::process`.

## 1. Run and capture stdout, stderr, and exit code

Implement `runCapture` taking a Tcl script string `script`.
Execute `script` in a child `[info nameofexecutable]` process via `exec`, capturing `stdout` and `stderr` separately (even when the child exits with a non-zero status).
Return a three-element list `{exitCode stdout stderr}` with trailing newlines stripped from `stdout` and `stderr`.

```tcl
runCapture {puts "partial"; puts stderr "fatal error"; exit 7}
# => 7 partial {fatal error}
```

## 2. Stream a command pipeline

Implement `streamPipeline` taking a Tcl script string `script`.
Open a command pipeline `[list | [info nameofexecutable] << $script]` in `"r"` mode, read all lines into a list with `gets`, and close the pipe inside `try ... finally` (so non-zero exit codes propagate).

```tcl
streamPipeline {puts "one"; puts "two"}
# => one two
```

## 3. Inspect CLI argument globals

Implement `cliSummary` (taking no arguments) to return a three-element list `{argv0 argc argv}` from Tcl's global CLI variables.

## 4. Run background processes with `tcl::process`

Implement `runBackground` taking a list of Tcl script strings `scripts`.
Launch each script in the background using `exec [info nameofexecutable] << $script &`, wait for all launched PIDs with `tcl::process`, and return a list of their exit codes in the same order as `scripts`.

```tcl
runBackground [list {exit 0} {exit 3}]
# => 0 3
```
