# Parse a UTC appointment string into a Unix epoch timestamp.
proc scheduleAppointment {dateString} {
    clock scan $dateString -format "%Y-%m-%d %H:%M:%S" -timezone :UTC
}

# Format a UTC epoch timestamp into a customer confirmation message.
proc formatConfirmation {epoch} {
    clock format $epoch -format "You have an appointment on %A, %B %d, %Y, at %I:%M %p." -timezone :UTC
}

# Shift an appointment epoch timestamp by days and hours in UTC.
proc rescheduleAppointment {epoch days hours} {
    clock add $epoch $days days $hours hours -timezone :UTC
}

# Format an epoch timestamp in a specified IANA timezone.
proc convertToLocalZone {epoch zone} {
    clock format $epoch -format "%Y-%m-%d %H:%M %Z" -timezone ":$zone"
}

# Return elapsed whole seconds since startEpoch.
proc elapsedSince {startEpoch} {
    expr {[clock seconds] - $startEpoch}
}
