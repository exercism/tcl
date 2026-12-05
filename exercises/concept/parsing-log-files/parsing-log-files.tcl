# Implement the procedures for Parsing Log Files below.
#
# Practice matching, extracting, and transforming log lines using `regexp`,
# `regsub`, capture groups, non-capturing groups, and `--`.

# 1. isValidLine line
#    Return 1 if line begins with one of [TRC], [DBG], [INF], [WRN], [ERR],
#    or [FTL], and 0 otherwise.
proc isValidLine {line} {
    # match the anchored log-level prefix using regexp
}

# 2. splitLogLine line
#    Split line on separators of the form <...>, where the interior consists
#    of zero or more characters from ~, *, =, and -.
proc splitLogLine {line} {
    # replace each separator with a unique delimiter and split into a list
}

# 3. countQuotedPasswords lines
#    Given a list of log lines, return the number of lines that contain
#    "password" (case-insensitive) inside double quotes.
proc countQuotedPasswords {lines} {
    # join lines and count matching lines with regexp -all
}

# 4. removeEndOfLineText line
#    Remove all occurrences of "end-of-line" followed by one or more digits.
proc removeEndOfLineText {line} {
    # remove every marker using regsub -all
}

# 5. tagWithUserName line
#    If line contains "User" followed by whitespace and a username, prefix
#    line with "[USR] <username> "; otherwise return line unchanged.
proc tagWithUserName {line} {
    # capture the username and full line with regsub
}
