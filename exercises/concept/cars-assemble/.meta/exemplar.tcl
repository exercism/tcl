proc productionRatePerHour {speed} {
    if {$speed == 0} {
        return 0.0
    } elseif {$speed <= 4} {
        set rate 1.0
    } elseif {$speed <= 8} {
        set rate 0.9
    } elseif {$speed == 9} {
        set rate 0.8
    } else {
        set rate 0.77
    }

    return [expr {$speed * 221 * $rate}]
}

proc workingItemsPerMinute {speed} {
    return [expr {int([productionRatePerHour $speed] / 60)}]
}

proc speedBand {speed} {
    switch -- $speed {
        0 {
            return "idle"
        }
        1 -
        2 -
        3 -
        4 {
            return "low"
        }
        5 -
        6 -
        7 -
        8 {
            return "medium"
        }
        9 -
        10 {
            return "high"
        }
        default {
            return "invalid"
        }
    }
}

proc statusLabel {workingItems} {
    return [expr {$workingItems >= 15 ? "quota met" : "below quota"}]
}

proc classifyAlert {code} {
    switch -glob -- $code {
        OK_*    { return "normal" }
        WARN_*  { return "warning" }
        ERR_*   { return "critical" }
        default { return "unknown" }
    }
}
