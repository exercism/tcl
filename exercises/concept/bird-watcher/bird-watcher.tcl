# Implement the procedures for Bird Watcher below.
#
# Practice Tcl loops: `foreach` for iterating over list elements, `for` for
# index ranges and custom steps, `while` with braced conditions, and loop
# control with `break` and `continue`.

# 1. totalBirdCount birdsPerDay
#    Return the total number of birds counted across all days in birdsPerDay.
proc totalBirdCount {birdsPerDay} {
    # sum every element in $birdsPerDay using `foreach`
}

# 2. birdsInWeek birdsPerDay week
#    Return the total number of birds counted during the given 1-based week
#    (7 days per week).
proc birdsInWeek {birdsPerDay week} {
    # sum the 7 daily counts for $week using a `for` loop over that week's index range
}

# 3. fixBirdCountLog birdsPerDay
#    Increment the bird count on every second day (starting at index 0) by 1
#    and return the updated list.
proc fixBirdCountLog {birdsPerDay} {
    # step by 2 in a `for` loop (`incr i 2`) and update elements with `lset`
}

# 4. daysToTarget birdsPerDay target
#    Return how many days from the start of the log it takes to reach at least
#    target total birds (0 if target <= 0, or -1 if never reached).
proc daysToTarget {birdsPerDay target} {
    # accumulate daily counts using a `while` loop until reaching $target or the end of the list
}

# 5. busyDayTotal birdsPerDay
#    Return the total birds counted on busy days (5 or more birds) before any
#    camera outage (-1), skipping quiet days (0 to 4 birds).
proc busyDayTotal {birdsPerDay} {
    # iterate with `foreach`, using `break` on -1 and `continue` on counts below 5
}
