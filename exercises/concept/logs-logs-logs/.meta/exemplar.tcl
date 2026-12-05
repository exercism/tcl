# Format a log entry with a left-aligned level and zero-padded code.
proc formatLogEntry {level code message} {
    format {[%-7s] %04d: %s} $level $code $message
}

# Format a latency measurement in seconds and milliseconds.
proc formatLatency {label ms} {
    set secs [expr {$ms / 1000.0}]
    format {%2$0.2f s -- %1$s (%3$d ms)} $label $secs $ms
}

# Parse a structured log line and return a normalized summary string.
proc parseLogRecord {line} {
    scan $line {[%[^]]] %d %s (%fms)} level code path latency
    format {%s | %d | %s | %0.2f ms} $level $code $path $latency
}

# Pack an 8-byte binary log header.
proc packBinaryHeader {version severity code tag} {
    binary format "cu cu S a4" $version $severity $code $tag
}

# Unpack an 8-byte binary log header into a formatted summary string.
proc unpackBinaryHeader {header} {
    binary scan $header "cu cu Su A4" version severity code tag
    format "v%d sev=%d code=%d tag=%s" $version $severity $code $tag
}
