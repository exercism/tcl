# Instructions

You are building a log-line sanitization pipeline for a telemetry service.
Incoming log lines arrive in different delimited formats and may contain unnormalized severity labels or sensitive tokens that must be masked before storage.

Implement six procedures to split, sanitize, and re-join log records.

## 1. Split a pipe-delimited log line into fields

Implement `parseLogFields`, which takes a `line` string and splits it on the `"|"` character, returning a list of fields (preserving any empty fields).

```tcl
parseLogFields "2026-04-15|WARN|disk almost full"
# => 2026-04-15 WARN {disk almost full}

parseLogFields "2026-04-15||ok"
# => 2026-04-15 {} ok
```

## 2. Split text using a character set

Implement `splitOnAnyChar`, which takes `text` and `delimiters`.
It splits `text` into a list wherever any character in `delimiters` appears, or into individual characters when `delimiters` is `""`.

```tcl
splitOnAnyChar "a,b;c:d" ",;:"
# => a b c d

splitOnAnyChar "café" ""
# => c a f é
```

## 3. Join fields into a delimited string

Implement `joinFields`, which takes a list `fields` and a `separator` string, and returns all elements joined by `separator`.

```tcl
joinFields [list "2026-04-15" "INFO" "started"] " | "
# => 2026-04-15 | INFO | started

joinFields [list "a" "b" "c"] ""
# => abc
```

## 4. Redact secrets in a single pass

Implement `redactSecrets`, which takes `text` and a key-value list `replacements` (`{old1 new1 old2 new2 ...}`), and returns `text` with all replacements applied in a single pass.

```tcl
redactSecrets "user=ada token=abc123 host=db1" [list "abc123" "***" "db1" "internal"]
# => user=ada token=*** host=internal

redactSecrets "ab" [list "a" "b" "b" "a"]
# => ba
```

## 5. Normalize severity labels case-insensitively

Implement `normalizeLabels`, which takes `text` and replaces `"warning"` with `"WARN"`, `"error"` with `"ERR"`, and `"debug"` with `"DBG"` regardless of letter case.

```tcl
normalizeLabels "Warning: retry; error: timeout; DEBUG: trace"
# => WARN: retry; ERR: timeout; DBG: trace
```

## 6. Sanitize and reformat a colon-delimited log line

Implement `reformatLogLine`, which takes a colon-delimited (`":"`) `line`, replaces `"secret"` (case-insensitively) with `"[REDACTED]"`, and returns the fields joined by `" | "`.

```tcl
reformatLogLine "2026-04-15:INFO:secret=xyz"
# => 2026-04-15 | INFO | [REDACTED]=xyz
```
