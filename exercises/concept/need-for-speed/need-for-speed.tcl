# Define the `Car` and `RaceTrack` classes and the `makeNitroCar` helper.

oo::class create Car {
    # 1. Declare class-level instance variables: speed, batteryDrain, battery, distance.

    constructor {carSpeed carBatteryDrain} {
        # initialize speed, batteryDrain, battery (100), and distance (0)
    }

    method distanceDriven {} {
        # return distance
    }

    method batteryDrained {} {
        # return 1 if the battery cannot cover another drive, else 0
    }

    method drive {} {
        # if the car can drive, update distance and battery
    }

    # 2. Encapsulate `canDrive` as an unexported helper method.
    method canDrive {} {
        # return 1 if battery >= batteryDrain, else 0
    }
    # hide canDrive from external callers

    # 5. Handle unknown method calls on Car instances.
    method unknown {methodName args} {
        # return the unknown-command message for the attempted method name
    }
}

# 3. Define `RaceTrack` with a class-level `trackDistance` variable.
oo::class create RaceTrack {
    # declare trackDistance

    constructor {distance} {
        # initialize trackDistance
    }

    method tryFinishCar {car} {
        # drive car while not drained and distanceDriven < trackDistance;
        # return 1 if car reached trackDistance, else 0
    }
}

# 4. Create a Car instance and customize its `drive` method via `oo::objdefine`
#    so it moves at 2 * speed per drive while draining batteryDrain.
proc makeNitroCar {speed batteryDrain} {
    # create a Car, apply oo::objdefine to override `drive`, and return the car
}
