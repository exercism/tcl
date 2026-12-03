# Format a scratchpad entry using a read-only constant tag.
proc formatLabel {text} {
    const tag "NOTE"
    return "\[$tag\] $text"
}

# Build a formatted summary line in place using append.
proc buildLine {prefix first second} {
    append line $prefix ": " $first ", " $second
    return $line
}

# Look up a preset configuration dynamically with 1-argument set.
proc lookupPreset {name} {
    const preset_short "1 line"
    const preset_medium "5 lines"
    const preset_long "20 lines"
    return [set "preset_$name"]
}

# Clean up temporary variables and safely ignore missing ones.
proc clearScratch {label} {
    set scratch $label
    unset scratch
    unset -nocomplain scratch stale_cache
    return "cleared: $label"
}
