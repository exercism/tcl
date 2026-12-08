# Implement the procedures for Logs, Logs, Logs! below.
#
# Practice formatting text with `format`, parsing structured text with `scan`,
# and packing/unpacking compact binary headers with `binary format` and
# `binary scan`.

# 1. formatLogEntry level code message
#    Return "[LEVEL  ] 0404: message" with level left-aligned in 7 characters
#    and code zero-padded to 4 digits.
proc formatLogEntry {level code message} {
    # build the entry with the format command
}

# 2. formatLatency label ms
#    Convert ms to seconds and return "<secs> s -- <label> (<ms> ms)"
#    with seconds formatted to 2 decimal places using positional specifiers.
proc formatLatency {label ms} {
    # compute seconds with expr, then build the result with the format command
}

# 3. parseLogRecord line
#    Parse "[LEVEL] CODE PATH (LATENCYms)" with scan and return
#    "LEVEL | CODE | PATH | LATENCY ms" with latency to 2 decimal places.
proc parseLogRecord {line} {
    # extract fields with scan and format the normalized summary
}

# 4. packBinaryHeader version severity code tag
#    Pack an 8-byte binary header: unsigned 8-bit version, unsigned 8-bit
#    severity, big-endian 16-bit code, and 4-byte NUL-padded tag.
proc packBinaryHeader {version severity code tag} {
    # build the header with binary format
}

# 5. unpackBinaryHeader header
#    Unpack an 8-byte binary header with binary scan and return
#    "v<version> sev=<severity> code=<code> tag=<tag>".
proc unpackBinaryHeader {header} {
    # extract the fields with binary scan, then format the result
}
