proc totalBirdCount {birdsPerDay} {
    set total 0

    foreach count $birdsPerDay {
        incr total $count
    }

    return $total
}

proc birdsInWeek {birdsPerDay week} {
    set start [expr {($week - 1) * 7}]
    set end [expr {$start + 7}]
    set total 0

    for {set i $start} {$i < $end} {incr i} {
        incr total [lindex $birdsPerDay $i]
    }

    return $total
}

proc fixBirdCountLog {birdsPerDay} {
    set len [llength $birdsPerDay]

    for {set i 0} {$i < $len} {incr i 2} {
        set updated [expr {[lindex $birdsPerDay $i] + 1}]
        lset birdsPerDay $i $updated
    }

    return $birdsPerDay
}

proc daysToTarget {birdsPerDay target} {
    if {$target <= 0} {
        return 0
    }

    set total 0
    set days 0
    set len [llength $birdsPerDay]

    while {$days < $len && $total < $target} {
        incr total [lindex $birdsPerDay $days]
        incr days
    }

    return [expr {$total >= $target ? $days : -1}]
}

proc busyDayTotal {birdsPerDay} {
    set total 0

    foreach count $birdsPerDay {
        if {$count == -1} {
            break
        }
        if {$count < 5} {
            continue
        }
        incr total $count
    }

    return $total
}
