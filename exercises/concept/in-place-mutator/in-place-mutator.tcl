# Implement the procedures for In-Place Mutator below.
#
# Practice call-by-reference with `upvar`, accessing global state with `global`,
# and inspecting variables, commands, and stack depth with `info`.

# 1. incrementBy varName ?amount?
#    Increment the caller's variable named varName by amount (default 1)
#    using upvar, and return the new value.
proc incrementBy {varName {amount 1}} {
    # link varName with upvar 1 and increment it
}

# 2. swapVars varA varB
#    Swap the values of two variables in the caller's scope using upvar.
proc swapVars {varA varB} {
    # link both varA and varB with upvar 1 and swap their values
}

# 3. ensureDefault varName defaultValue
#    If varName does not exist in the caller's scope, set it to defaultValue.
#    Return the variable's value in either case.
proc ensureDefault {varName defaultValue} {
    # link varName with upvar 1 and check [info exists ...]
}

# 4. bumpGlobalCounter ?step?
#    Increment the global variable callCounter (initializing it to 0 if it
#    does not exist) by step (default 1) and return the new count.
proc bumpGlobalCounter {{step 1}} {
    # use global callCounter and info exists
}

# 5. commandExists cmdName
#    Return 1 if a command named cmdName exists in the interpreter, or 0
#    otherwise.
proc commandExists {cmdName} {
    # check [info commands $cmdName]
}

# 6. stackDepth
#    Return the current Tcl call stack depth as reported by info level.
proc stackDepth {} {
    # return [info level]
}
