oo::class create Car {
    variable speed batteryDrain battery distance

    constructor {carSpeed carBatteryDrain} {
        set speed $carSpeed
        set batteryDrain $carBatteryDrain
        set battery 100
        set distance 0
    }

    method canDrive {} {
        return [expr {$battery >= $batteryDrain}]
    }

    unexport canDrive

    method distanceDriven {} {
        return $distance
    }

    method batteryDrained {} {
        return [expr {![my canDrive]}]
    }

    method drive {} {
        if {[my canDrive]} {
            incr distance $speed
            incr battery -$batteryDrain
        }
    }

    method unknown {methodName args} {
        return "Unknown command: $methodName"
    }
}

oo::class create RaceTrack {
    variable trackDistance

    constructor {distance} {
        set trackDistance $distance
    }

    method tryFinishCar {car} {
        while {![$car batteryDrained] && [$car distanceDriven] < $trackDistance} {
            $car drive
        }
        return [expr {[$car distanceDriven] >= $trackDistance}]
    }
}

proc makeNitroCar {speed batteryDrain} {
    set car [Car new $speed $batteryDrain]
    oo::objdefine $car {
        variable speed batteryDrain battery distance
        method drive {} {
            if {[my canDrive]} {
                incr distance [expr {$speed * 2}]
                incr battery -$batteryDrain
            }
        }
    }
    return $car
}
