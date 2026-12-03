# Calculate the daily rate for 8 billable hours as a float.
proc dayRate {hourlyRate} {
    expr {$hourlyRate * 8.0}
}

# Apply a percentage discount to a price.
proc applyDiscount {beforeDiscount discount} {
    expr {$beforeDiscount * (100.0 - $discount) / 100.0}
}

# Calculate the discounted monthly rate (22 days), rounded up to an integer.
proc monthlyRate {hourlyRate discount} {
    set raw [expr {[dayRate $hourlyRate] * 22}]
    expr {int(ceil([applyDiscount $raw $discount]))}
}

# Calculate how many full discounted workdays fit in a budget.
proc daysInBudget {budget hourlyRate discount} {
    set discountedDaily [applyDiscount [dayRate $hourlyRate] $discount]
    expr {int(floor($budget / $discountedDaily))}
}

# Adjust an integer day count in place with incr.
proc adjustBillableDays {days delta} {
    incr days $delta
}
