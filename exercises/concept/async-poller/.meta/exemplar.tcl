proc asyncSleep {ms} {
    set coro [info coroutine]
    if {$coro eq ""} {
        error "asyncSleep must be called inside a coroutine"
    }
    yieldto after $ms [list $coro]
}

proc pollUntil {checkCmd intervalMs maxAttempts} {
    if {$maxAttempts <= 0} {
        return 0
    }
    for {set attempt 1} {$attempt <= $maxAttempts} {incr attempt} {
        if {[{*}$checkCmd]} {
            return 1
        }
        if {$attempt < $maxAttempts} {
            asyncSleep $intervalMs
        }
    }
    return 0
}

proc asyncGets {ch} {
    set coro [info coroutine]
    if {$coro eq ""} {
        error "asyncGets must be called inside a coroutine"
    }
    while {1} {
        set line ""
        set count [gets $ch line]
        if {$count >= 0} {
            return [list ok $line]
        }
        if {[eof $ch]} {
            return [list eof ""]
        }
        chan event $ch readable [list $coro]
        yield
        chan event $ch readable {}
    }
}

proc _runAllWorker {idx cmd} {
    dict set ::_asyncPollerResults $idx [{*}$cmd]
    incr ::_asyncPollerRemaining -1
}

proc runAll {tasks} {
    set count [llength $tasks]
    if {$count == 0} {
        return {}
    }
    set ::_asyncPollerResults [dict create]
    set ::_asyncPollerRemaining $count
    set idx 0
    foreach cmd $tasks {
        coroutine _asyncPollerTask_$idx _runAllWorker $idx $cmd
        incr idx
    }
    while {$::_asyncPollerRemaining > 0} {
        vwait ::_asyncPollerRemaining
    }
    set results {}
    for {set i 0} {$i < $count} {incr i} {
        lappend results [dict get $::_asyncPollerResults $i]
    }
    return $results
}
