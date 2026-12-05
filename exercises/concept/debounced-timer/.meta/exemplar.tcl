proc runAfterDelay {delayMs lambdaArg arg} {
    set ::delayDone 0
    set ::delayResult ""
    after $delayMs [list apply {{fn val} {
        set ::delayResult [apply $fn $val]
        set ::delayDone 1
    }} $lambdaArg $arg]
    vwait ::delayDone
    return $::delayResult
}

proc debounceUpdates {values delayMs} {
    if {[llength $values] == 0} {
        return ""
    }
    set ::debouncedDone 0
    set ::debouncedValue ""
    set timerId ""
    foreach val $values {
        if {$timerId ne ""} {
            after cancel $timerId
        }
        set timerId [after $delayMs [list apply {{v} {
            set ::debouncedValue $v
            set ::debouncedDone 1
        }} $val]]
    }
    vwait ::debouncedDone
    return $::debouncedValue
}

proc scheduleIdle {lambdaArg} {
    set ::idleDone 0
    set ::idleResult ""
    after idle [list apply {{fn} {
        set ::idleResult [apply $fn]
        set ::idleDone 1
    }} $lambdaArg]
    vwait ::idleDone
    return $::idleResult
}

proc _tickStep {intervalMs maxTicks} {
    set nextTick [expr {[llength $::tickList] + 1}]
    lappend ::tickList $nextTick
    if {$nextTick >= $maxTicks} {
        set ::ticksDone 1
    } else {
        after $intervalMs [list _tickStep $intervalMs $maxTicks]
    }
}

proc collectTicks {intervalMs maxTicks} {
    if {$maxTicks <= 0} {
        return [list]
    }
    set ::tickList [list]
    set ::ticksDone 0
    after $intervalMs [list _tickStep $intervalMs $maxTicks]
    vwait ::ticksDone
    return $::tickList
}

proc _onPipeReadable {ch} {
    while {[gets $ch line] >= 0} {
        lappend ::pipeLines $line
    }
    if {[eof $ch]} {
        chan event $ch readable {}
        close $ch
        set ::pipeDone 1
    }
}

proc readPipeAsync {readChan} {
    set ::pipeLines [list]
    set ::pipeDone 0
    chan configure $readChan -blocking 0
    chan event $readChan readable [list _onPipeReadable $readChan]
    vwait ::pipeDone
    return $::pipeLines
}
