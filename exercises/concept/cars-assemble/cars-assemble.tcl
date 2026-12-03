# Implement the procedures for Cars, Assemble! below.
#
# Practice Tcl conditionals: `if`/`elseif`/`else`, `switch --` with
# fall-through (`-`), `default`, and `-glob`, and the `?:` ternary operator
# inside `expr`.

# 1. productionRatePerHour speed
#    Return the working cars produced per hour (as a floating-point number)
#    for the given assembly line speed (0 to 10).
proc productionRatePerHour {speed} {
    # use `if`/`elseif`/`else` to select the success rate for $speed
}

# 2. workingItemsPerMinute speed
#    Return the whole number of working cars produced per minute (truncated
#    to an integer) for the given speed.
proc workingItemsPerMinute {speed} {
    # divide [productionRatePerHour $speed] by 60 and truncate with int()
}

# 3. speedBand speed
#    Classify the speed into "idle" (0), "low" (1-4), "medium" (5-8),
#    "high" (9-10), or "invalid" for any other value.
proc speedBand {speed} {
    # use `switch -- $speed` with `-` fall-through and `default`
}

# 4. statusLabel workingItems
#    Return "quota met" if workingItems is at least 15, or "below quota"
#    otherwise.
proc statusLabel {workingItems} {
    # use the `?:` ternary operator inside braced `expr {...}`
}

# 5. classifyAlert code
#    Classify a diagnostic alert code: "OK_*" -> "normal",
#    "WARN_*" -> "warning", "ERR_*" -> "critical", anything else -> "unknown".
proc classifyAlert {code} {
    # use `switch -glob -- $code`
}
