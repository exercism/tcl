# Return the expected oven time in minutes.
proc expectedMinutesInOven {} {
    return 40
}

# Calculate the remaining oven time in minutes.
proc remainingMinutesInOven {actualMinutes} {
    set expected [expectedMinutesInOven]
    return [expr {$expected - $actualMinutes}]
}

# Calculate the preparation time in minutes.
proc preparationTimeInMinutes {layers} {
    return [expr {$layers * 2}]
}

# Calculate the total working time in minutes.
proc totalTimeInMinutes {layers actualMinutes} {
    set prepTime [preparationTimeInMinutes $layers]
    return [expr {$prepTime + $actualMinutes}]
}
