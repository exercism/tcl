# Split a pipe-delimited log line into a list of fields.
proc parseLogFields {line} {
    split $line "|"
}

# Split text on any character in delimiters (or into characters if empty).
proc splitOnAnyChar {text delimiters} {
    split $text $delimiters
}

# Join a list of fields into a string using separator.
proc joinFields {fields separator} {
    join $fields $separator
}

# Apply single-pass key-value replacements to text.
proc redactSecrets {text replacements} {
    string map $replacements $text
}

# Normalize severity labels case-insensitively.
proc normalizeLabels {text} {
    string map -nocase {"warning" "WARN" "error" "ERR" "debug" "DBG"} $text
}

# Mask "secret" (case-insensitively) and convert ":" delimiters to " | ".
proc reformatLogLine {line} {
    set masked [string map -nocase {"secret" "[REDACTED]"} $line]
    join [split $masked ":"] " | "
}
