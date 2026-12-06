# Implement the procedures for Plugin Sandbox below.
#
# Practice isolating untrusted code using `interp create -safe`, `interp eval`,
# `interp alias`, `interp transfer`, `interp limit`, and `interp delete`.

# 1. evalSandboxed script ?commandLimit?
#    Create a `-safe` child interpreter, and if commandLimit > 0, set
#    `interp limit $box commands -value $commandLimit`.
#    Evaluate `script` inside the child interpreter and return its result,
#    always deleting the child interpreter in `try ... finally`.
proc evalSandboxed {script {commandLimit 0}} {
    # create -safe child, apply optional command limit, eval script, delete in finally
}

# 2. runPluginWithApi script configPairs
#    `configPairs` is a flat key-value list (e.g. {host localhost port 8080}).
#    Create a `-safe` child interpreter and expose two aliases:
#      - `config_get key`: return the value for `key` from `configPairs`, or
#        raise an error "unknown config key: $key" if missing.
#      - `emit msg`: append `msg` to an emitted message list.
#    Evaluate `script` in the child interpreter, delete the child in
#    `try ... finally`, and return `{result emittedList}`.
proc runPluginWithApi {script configPairs} {
    # create -safe child, wire config_get and emit aliases, eval script,
    # delete child in finally, and return [list $result $emitted]
}

# 3. runPluginWithPipe script
#    Create a pipe with `chan pipe` and a `-safe` child interpreter.
#    Transfer the write end of the pipe to the child with `interp transfer`,
#    bind its channel ID to the variable `out` inside the child, evaluate
#    `script`, and delete the child in `try ... finally` (closing the write end).
#    Read all output from the read end with `read -nonewline`, close the read
#    end, and return the captured output.
proc runPluginWithPipe {script} {
    # create pipe and -safe child, transfer write end, set out in child,
    # eval script, delete child, read and close read end
}
