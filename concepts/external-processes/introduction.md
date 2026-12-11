# External Processes

Tcl can launch external programs synchronously with `exec`, stream their output through a channel with `open |...`, and inspect background processes with Tcl 9's `tcl::process` command.

## Running Commands with `exec`

`exec ?switches? arg ?arg ...?` runs an external program and returns its standard output (stripping the final trailing newline unless `-keepnewline` is passed).
Pass `<< $input` to feed a string to standard input, and `--` before any arguments that might start with `-`:

```tcl
set out [exec [info nameofexecutable] << {puts "hello from child"}]
puts $out
# => hello from child
```

Here, `info nameofexecutable` returns the full path to the currently running Tcl interpreter binary.
This ensures the child process runs the same Tcl version even if `tclsh` is not on `PATH` or is installed under a versioned name like `tclsh9.0`.

`exec` does not use a shell, so it does not expand wildcards such as `*.txt`.
Use `glob` to expand the pattern and `{*}` to pass each match as a separate argument:

```tcl
exec ls -l {*}[glob -nocomplain *.txt]
```

By default, `exec` treats **any** output on `stderr` as an error, even if the child exited with status `0`.
Redirect `stderr` (for example `2>@1` to merge into stdout, or `2> $errFile` to capture it separately) or pass `-ignorestderr` when a tool writes diagnostics to `stderr`.

## Checking Exit Status

When a child process exits with a non-zero status, `exec` raises an error with `$::errorCode` set to `{CHILDSTATUS pid exitCode}`.
Catch it cleanly using `try ... trap {CHILDSTATUS}`:

```tcl
try {
    exec [info nameofexecutable] << {exit 3}
} trap {CHILDSTATUS} {} {
    set code [lindex $::errorCode 2]
    puts "Exited with status $code"
}
# => Exited with status 3
```

## Streaming Pipelines with `open |...`

Prefixing the filename in `open` with `|` starts a command pipeline and returns a standard Tcl channel you can read with `gets` or `read`.
Build the pipeline argument as a list (`[list | $cmd ...]`) so paths or arguments containing spaces are never split unintentionally:

```tcl
set pipe [open [list | [info nameofexecutable] << {puts "line 1"; puts "line 2"}] "r"]
try {
    set output [read -nonewline $pipe]
} finally {
    close $pipe
}
```

For `open |...` pipelines, a non-zero exit status is reported when `close $pipe` runs.

## CLI Arguments and `tcl::process`

Inside any Tcl script, three global variables hold the command-line arguments:

- `argv0`: the script filename (or executable name).
- `argc`: the number of arguments passed in `argv`.
- `argv`: a list of the command-line argument strings.

When you launch a background process by ending `exec` with `&`, `exec` returns the child's PID immediately.
In Tcl 9, use `tcl::process list` to see active child PIDs and `tcl::process status -wait $pid` to wait for completion and inspect exit codes.
