# Define the `RemoteControlCar` class using `oo::class create`.

oo::class create RemoteControlCar {
    # 1. Initialize `battery` (100) and `distance` (0) as instance variables.
    constructor {} {
        # initialize battery and distance using `variable`
    }

    # 2. Return "Driven <distance> meters".
    method distanceDisplay {} {
        # link distance and return formatted string
    }

    # 3. Return "Battery at <battery>%" or "Battery empty" if battery is 0.
    method batteryDisplay {} {
        # link battery and return formatted string
    }

    # 4. If battery > 0, increase distance by 20 and decrease battery by 1.
    method drive {} {
        # update battery and distance when battery > 0
    }

    # 5. Combine distanceDisplay and batteryDisplay using `my`, and return
    #    the object's command name with `self`.
    method status {} {
        # call distanceDisplay and batteryDisplay with `my` and join with "; "
    }

    method carName {} {
        # return the object's command name using `self`
    }
}
