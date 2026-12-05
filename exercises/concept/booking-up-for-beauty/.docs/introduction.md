# Introduction

## Time and Dates

Tcl handles timestamps, date parsing, formatting, and calendar arithmetic through the `clock` command.
Timestamps in Tcl are represented as integer offsets from the Unix epoch (`1970-01-01 00:00:00 UTC`).

### Current Time (`clock seconds`, `clock milliseconds`)

Use `clock seconds` to get the current Unix timestamp in whole seconds, or `clock milliseconds` for millisecond precision:

```tcl
set now [clock seconds]
set ms [clock milliseconds]

puts $now
# => 1796468483
puts $ms
# => 1796468483926
```

Because epoch timestamps are plain integers, you can compare two timestamps directly or subtract them to measure elapsed seconds.

### Formatting Timestamps (`clock format`)

`clock format clockVal ?-format string? ?-timezone zoneName?` converts an integer epoch timestamp into a human-readable string:

```tcl
set t 1776263400
puts [clock format $t -format "%Y-%m-%dT%H:%M:%SZ" -timezone :UTC]
# => 2026-04-15T14:30:00Z

puts [clock format $t -format "%A, %B %e, %Y at %I:%M %p" -timezone :UTC]
# => Wednesday, April 15, 2026 at 02:30 PM
```

Common format specifiers include:

- `%Y` -- 4-digit year (`2026`)
- `%m` -- 2-digit month (`01`--`12`)
- `%d` / `%e` -- day of month (`01`--`31` zero-padded / space-padded)
- `%H` / `%I` -- hour in 24-hour (`00`--`23`) or 12-hour (`01`--`12`) clock
- `%M` -- minute (`00`--`59`)
- `%S` -- second (`00`--`59`)
- `%p` -- `AM` or `PM`
- `%A` / `%B` -- full weekday name / full month name

### Parsing Timestamps (`clock scan`)

`clock scan inputString ?-format string? ?-timezone zoneName?` parses a date/time string into an integer epoch timestamp.
Always pass `-format` when parsing structured timestamps so the format is unambiguous:

```tcl
set t [clock scan "2026-04-15 14:30:00" -format "%Y-%m-%d %H:%M:%S" -timezone :UTC]
puts $t
# => 1776263400
```

### Date Arithmetic (`clock add`)

`clock add clockVal count unit ?count unit ...? ?-timezone zoneName?` adds (or subtracts, with negative counts) calendar units to an epoch timestamp:

```tcl
set t [clock scan "2026-04-15 14:30:00" -format "%Y-%m-%d %H:%M:%S" -timezone :UTC]
set later [clock add $t 2 days 3 hours -timezone :UTC]
puts [clock format $later -format "%Y-%m-%d %H:%M:%S" -timezone :UTC]
# => 2026-04-17 17:30:00
```

Supported units include `seconds`, `minutes`, `hours`, `days`, `weeks`, `months`, and `years` (singular or plural).
`clock add` respects calendar rules: adding `1 month` to `2026-01-31` clamps to `2026-02-28`, and timezone-aware arithmetic handles daylight saving transitions.

### Timezones

By default, `clock format`, `clock scan`, and `clock add` use the system's local timezone.
For deterministic behavior across machines, pass `-timezone :UTC` (or an IANA zone such as `-timezone :America/New_York`):

```tcl
set t [clock scan "2026-07-04 12:00:00" -format "%Y-%m-%d %H:%M:%S" -timezone :UTC]
puts [clock format $t -format "%Y-%m-%d %H:%M %Z (%z)" -timezone :America/New_York]
# => 2026-07-04 08:00 EDT (-0400)
```
