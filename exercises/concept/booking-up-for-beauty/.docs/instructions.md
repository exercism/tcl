# Instructions

You are building the scheduling backend for a beauty salon's appointment system.
All appointments are stored internally as UTC Unix epoch timestamps, and customers receive formatted confirmations in either UTC or their local timezone.

## 1. Parse an appointment timestamp

Implement `scheduleAppointment {dateString}` to parse a UTC timestamp string in `"YYYY-MM-DD HH:MM:SS"` format and return its integer Unix epoch value:

```tcl
scheduleAppointment "2026-07-25 13:45:00"
# => 1784987100
```

## 2. Format a confirmation message

Implement `formatConfirmation {epoch}` to format a UTC epoch timestamp into a confirmation sentence:

```tcl
formatConfirmation 1784987100
# => You have an appointment on Saturday, July 25, 2026, at 01:45 PM.
```

Use 2-digit zero-padded days (`%d`), 12-hour zero-padded hours (`%I`), and `AM`/`PM` (`%p`).

## 3. Reschedule an appointment

Implement `rescheduleAppointment {epoch days hours}` to shift a UTC epoch timestamp by `days` days and `hours` hours (either of which may be negative) and return the new epoch timestamp:

```tcl
rescheduleAppointment 1784987100 3 -2
# => 1785239100
```

## 4. Convert to a local timezone

Implement `convertToLocalZone {epoch zone}` to format a UTC epoch timestamp in the given IANA timezone `zone` (passed without a leading colon, such as `"America/New_York"`) as `"YYYY-MM-DD HH:MM ZZZ"`:

```tcl
convertToLocalZone 1784987100 "America/New_York"
# => 2026-07-25 09:45 EDT
```

## 5. Measure elapsed seconds since a timestamp

Implement `elapsedSince {startEpoch}` to return the number of whole seconds elapsed between `startEpoch` and the current system time (`clock seconds`).
