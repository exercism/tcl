# Implement the procedures for Log Line Sanitizer below.
#
# Practice splitting strings into lists with `split`, joining lists into
# strings with `join`, and performing single-pass substitutions with
# `string map` (including `-nocase`).

# 1. parseLogFields line
#    Split a pipe-delimited ("|") log line into a list of fields, preserving
#    any empty fields.
proc parseLogFields {line} {
    # split line on "|"
}

# 2. splitOnAnyChar text delimiters
#    Split text into a list using any character in delimiters as a separator,
#    or into individual characters when delimiters is "".
proc splitOnAnyChar {text delimiters} {
    # split text using delimiters as a character set
}

# 3. joinFields fields separator
#    Join the elements of fields into a single string separated by separator.
proc joinFields {fields separator} {
    # join fields with separator
}

# 4. redactSecrets text replacements
#    Apply a single-pass key-value replacement list to text using string map.
proc redactSecrets {text replacements} {
    # apply replacements to text in a single pass
}

# 5. normalizeLabels text
#    Replace "warning" with "WARN", "error" with "ERR", and "debug" with
#    "DBG" case-insensitively in text.
proc normalizeLabels {text} {
    # perform a case-insensitive string map replacement
}

# 6. reformatLogLine line
#    Replace "secret" (case-insensitively) with "[REDACTED]" in a
#    colon-delimited (":") log line and re-join its fields with " | ".
proc reformatLogLine {line} {
    # combine string map -nocase, split, and join
}
