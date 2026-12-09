# Implement the procedures for Pipeline Runner below.
#
# Practice invoking external processes with `exec`, streaming command pipelines
# with `open |...`, reading CLI globals (`argc`, `argv`, `argv0`), and waiting
# for background processes with Tcl 9 `tcl::process`.

# 1. runCapture script
#    Execute `script` in a child `[info nameofexecutable]` process via `exec`,
#    capturing stdout and stderr separately (even when the child exits with a
#    non-zero status). Return a 3-element list `{exitCode stdout stderr}`
#    with trailing newlines stripped from stdout and stderr.
proc runCapture {script} {
    # redirect stdout and stderr to temp files, trap CHILDSTATUS for exitCode,
    # read both files, clean up temp files, and return {exitCode stdout stderr}
}

# 2. streamPipeline script
#    Open a command pipeline `[list | [info nameofexecutable] << $script]` in
#    read mode, read all lines into a list with `gets`, and close the pipe
#    inside `try ... finally`.
proc streamPipeline {script} {
    # open pipeline channel, read lines with gets, close in finally
}

# 3. cliSummary
#    Return a 3-element list `{argv0 argc argv}` from the global CLI variables.
proc cliSummary {} {
    # read the global CLI variables and return them as a 3-element list
}

# 4. runBackground scripts
#    Launch each script in `scripts` as a background child process using
#    `exec [info nameofexecutable] << $script &`, then use `tcl::process`
#    to wait for all launched PIDs and return a list of their exit codes in
#    the same order as `scripts`.
proc runBackground {scripts} {
    # launch background processes, wait with tcl::process status -wait,
    # purge completed processes, and return list of exit codes
}
