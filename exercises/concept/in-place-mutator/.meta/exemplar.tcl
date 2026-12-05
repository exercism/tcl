# Increment the caller's variable by amount (default 1) and return the new value.
proc incrementBy {varName {amount 1}} {
    upvar 1 $varName target
    incr target $amount
}

# Swap the values of two variables in the caller's frame.
proc swapVars {varA varB} {
    upvar 1 $varA a $varB b
    set tmp $a
    set a $b
    set b $tmp
}

# Initialize varName to defaultValue if unset in caller's frame, and return its value.
proc ensureDefault {varName defaultValue} {
    upvar 1 $varName target
    if {![info exists target]} {
        set target $defaultValue
    }
    return $target
}

# Increment the global callCounter by step (default 1) and return the new count.
proc bumpGlobalCounter {{step 1}} {
    global callCounter
    if {![info exists callCounter]} {
        set callCounter 0
    }
    incr callCounter $step
}

# Return 1 if cmdName is a defined command, or 0 otherwise.
proc commandExists {cmdName} {
    expr {[info commands $cmdName] ne ""}
}

# Return the current call stack depth.
proc stackDepth {} {
    info level
}
