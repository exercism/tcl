proc with_temp_state {varName tempValue body} {
    upvar 1 $varName target
    set hadOld [info exists target]
    if {$hadOld} {
        set oldValue $target
    }
    set target $tempValue

    set code [catch {uplevel 1 $body} result opts]

    if {$hadOld} {
        set target $oldValue
    } else {
        unset -nocomplain target
    }

    if {$code != 0} {
        dict incr opts -level
    }
    return -options $opts $result
}

proc retry {maxAttempts body} {
    if {$maxAttempts < 1} {
        error "maxAttempts must be at least 1"
    }

    for {set attempt 1} {$attempt <= $maxAttempts} {incr attempt} {
        set code [catch {uplevel 1 $body} result opts]
        switch -- $code {
            0 {
                return $result
            }
            1 {
                if {$attempt == $maxAttempts} {
                    return -options $opts $result
                }
            }
            default {
                dict incr opts -level
                return -options $opts $result
            }
        }
    }
}

proc repeat_until {body condition} {
    while {1} {
        set code [catch {uplevel 1 $body} result opts]
        if {$code == 3} {
            break
        } elseif {$code != 0 && $code != 4} {
            dict incr opts -level
            return -options $opts $result
        }
        if {[uplevel 1 [list expr $condition]]} {
            break
        }
    }
}

proc sum_tail {n {acc 0}} {
    if {$n <= 0} {
        return $acc
    }
    tailcall sum_tail [expr {$n - 1}] [expr {$acc + $n}]
}
