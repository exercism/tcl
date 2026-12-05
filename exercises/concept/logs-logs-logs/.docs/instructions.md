# Instructions

You are building log-processing utilities for a telemetry service.
The service needs to format human-readable log entries, parse incoming text log records, and pack or unpack compact binary log headers.

## 1. Format a normalized log entry

Implement `formatLogEntry {level code message}` to return a formatted log line:

- Wrap `level` in square brackets, left-aligned to a width of 7 characters.
- Follow with a space, `code` zero-padded to 4 digits, `": "`, and `message`.

```tcl
formatLogEntry "WARN" 404 "Not Found"
# => [WARN   ] 0404: Not Found
```

## 2. Format a latency measurement

Implement `formatLatency {label ms}` to convert a latency in milliseconds (`ms`) to seconds and format it using positional specifiers:

- Display seconds with 2 decimal places, followed by `" s -- "`, `label`, and `" (<ms> ms)"`.

```tcl
formatLatency "db-query" 1234
# => 1.23 s -- db-query (1234 ms)
```

## 3. Parse and normalize a structured log record

Implement `parseLogRecord {line}` to parse a log record of the form `"[LEVEL] CODE PATH (LATENCYms)"` and return a normalized summary string `"LEVEL | CODE | PATH | LATENCY ms"` with latency formatted to 2 decimal places:

```tcl
parseLogRecord {[WARN] 404 /api/items (12.5ms)}
# => WARN | 404 | /api/items | 12.50 ms
```

## 4. Pack a compact binary log header

Implement `packBinaryHeader {version severity code tag}` to pack an 8-byte binary header with the following layout:

- `version`: unsigned 8-bit integer (1 byte)
- `severity`: unsigned 8-bit integer (1 byte)
- `code`: unsigned 16-bit big-endian integer (2 bytes)
- `tag`: 4-byte ASCII string, NUL-padded if shorter than 4 characters

Return the packed 8-byte binary value.

## 5. Unpack a compact binary log header

Implement `unpackBinaryHeader {header}` to unpack an 8-byte binary header produced by `packBinaryHeader` and return a formatted summary string `"v<version> sev=<severity> code=<code> tag=<tag>"`:

- Strip any trailing NUL bytes or spaces from `tag`.
- Interpret `version`, `severity`, and `code` as unsigned integers.

```tcl
set pkt [packBinaryHeader 1 3 503 "AUTH"]
unpackBinaryHeader $pkt
# => v1 sev=3 code=503 tag=AUTH
```
