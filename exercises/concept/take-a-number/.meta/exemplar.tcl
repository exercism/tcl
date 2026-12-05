proc _machineLoop {} {
    set lastNumber 0
    set msg [yield]
    while {1} {
        switch -exact -- $msg {
            "report_state" {
                set msg [yield $lastNumber]
            }
            "take_a_number" {
                incr lastNumber
                set msg [yield $lastNumber]
            }
            "who" {
                set msg [yield [info coroutine]]
            }
            "stop" {
                return "stopped"
            }
            default {
                set msg [yield $lastNumber]
            }
        }
    }
}

proc createMachine {name} {
    uplevel 1 [list coroutine $name _machineLoop]
    return $name
}

proc reportState {machine} {
    return [$machine "report_state"]
}

proc takeNumber {machine} {
    return [$machine "take_a_number"]
}

proc stopMachine {machine} {
    return [$machine "stop"]
}

proc _batchLoop {} {
    set total 0
    set counts [yieldto return -level 0]
    while {1} {
        foreach n $counts {
            incr total $n
        }
        set counts [yieldto return -level 0 $total]
    }
}

proc createBatchDispenser {name} {
    uplevel 1 [list coroutine $name _batchLoop]
    return $name
}
