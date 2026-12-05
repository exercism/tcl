proc isValidLine {line} {
    return [regexp {^\[(?:TRC|DBG|INF|WRN|ERR|FTL)\]} $line]
}

proc splitLogLine {line} {
    return [split [regsub -all {<[~*=-]*>} $line "\x00"] "\x00"]
}

proc countQuotedPasswords {lines} {
    return [regexp -all -nocase -line {^.*"[^"]*password[^"]*".*$} [join $lines "\n"]]
}

proc removeEndOfLineText {line} {
    return [regsub -all {end-of-line\d+} $line ""]
}

proc tagWithUserName {line} {
    return [regsub {^(.*\yUser\s+(\S+).*)$} $line {[USR] \2 \1}]
}
