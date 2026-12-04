proc cookingStatus {{remainingTime -1}} {
    if {$remainingTime < 0} {
        return "You forgot to set the timer."
    }
    if {$remainingTime == 0} {
        return "Lasagna is done."
    }
    return "Not done, please wait."
}

proc preparationTime {layerCount {avgPrepTime 2}} {
    return [expr {$layerCount * $avgPrepTime}]
}

proc quantities {args} {
    set noodles 0
    set sauce 0.0

    foreach layer $args {
        if {$layer eq "noodles"} {
            incr noodles 50
        } elseif {$layer eq "sauce"} {
            set sauce [expr {$sauce + 0.2}]
        }
    }

    return [list $noodles $sauce]
}

proc scaleRecipe {portions args} {
    if {$portions <= 0 || [llength $args] == 0} {
        return {}
    }

    set factor [expr {$portions / 2.0}]
    set scaled {}

    foreach amount $args {
        lappend scaled [expr {$amount * $factor}]
    }

    return $scaled
}

proc optionalParams {procName} {
    set result {}

    foreach param [info args $procName] {
        if {[info default $procName $param _]} {
            lappend result $param
        }
    }

    return $result
}
