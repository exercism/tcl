oo::class create RemoteControlCar {
    constructor {} {
        variable battery 100
        variable distance 0
    }

    method distanceDisplay {} {
        variable distance
        return "Driven $distance meters"
    }

    method batteryDisplay {} {
        variable battery
        if {$battery == 0} {
            return "Battery empty"
        }
        return "Battery at ${battery}%"
    }

    method drive {} {
        variable battery
        variable distance
        if {$battery > 0} {
            incr distance 20
            incr battery -1
        }
    }

    method status {} {
        return "[my distanceDisplay]; [my batteryDisplay]"
    }

    method carName {} {
        return [self]
    }
}
