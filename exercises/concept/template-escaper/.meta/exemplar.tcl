# Return a literal template without performing substitutions.
proc literalTemplate {} {
    return {Hello, $user! Run [status] for details.}
}

# Format a personalized greeting with the name's character count.
proc formatGreeting {name} {
    return "Hello, $name! Your name has [string length $name] characters."
}

# Build a backup filename by disambiguating the variable name.
proc backupFilename {prefix} {
    return "${prefix}_backup.txt"
}

# Format a two-line receipt using backslash escapes and control characters.
proc formatReceipt {item price} {
    return "Item: \"$item\"\nCost:\t\$$price \[paid\]"
}

# Format an uppercase badge wrapped in literal square brackets.
proc formatBadge {label} {
    return "\[[string toupper $label]\]"
}
