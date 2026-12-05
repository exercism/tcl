# Hints

## General

- Refer to the [Tcl `exec` manual page][exec-man], [Tcl `open` manual page][open-man], and [Tcl `tcl::process` manual page][process-man].
- Use `[info nameofexecutable]` to invoke a child `tclsh` process portably.

## 1. Run and capture stdout, stderr, and exit code

- Redirect both `>` and `2>` to temporary files (created with `file tempfile`) so `exec` does not treat non-empty `stderr` as an error and so `stdout` is preserved even when `CHILDSTATUS` is trapped.
- Trap `{CHILDSTATUS}` in `try` and read index `2` of `$::errorCode` for the exit code, then read (`read -nonewline`) and delete both temp files.

## 2. Stream a command pipeline

- Open the pipeline with `open [list | [info nameofexecutable] << $script] "r"`, loop with `gets`, and close the channel in `finally`.

## 3. Inspect CLI argument globals

- Access the global variables with `::argv0`, `::argc`, and `::argv`.

## 4. Run background processes with `tcl::process`

- End `exec` with `&` to launch each script asynchronously and collect its PID.
- Disable autopurge (`tcl::process autopurge 0`) or pass all PIDs together to `tcl::process status -wait` so earlier waits do not purge other completed children.
- For each PID's status entry, `0` means exit code `0`, while a non-zero exit returns `{1 ... {CHILDSTATUS pid code}}` whose exit code is at index `2 2`.
- Call `tcl::process purge` after reading each status.

[exec-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/exec.html
[open-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/open.html
[process-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/process.html
