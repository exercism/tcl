# Hints

## General

- Refer to the [Tcl `refchan` manual page][refchan-man], [Tcl `transchan` manual page][transchan-man], and [Tcl `chan` manual page][chan-man].
- Remember to declare `variable` inside each TclOO method that accesses instance state (or at the class level if you prefer).

## 1. Reflected in-memory channel

- In `read`, slice `buf` with `string range` from `pos` to `pos + count - 1`, increment `pos` by the slice's length, and return the slice.
- In `seek`, use `switch -exact -- $base` to handle `"start"`, `"current"`, and `"end"` (using `[string length $buf]` for `"end"`).
- In `openMemoryChannel`, pass `{read write}` and the new `MemChannelHandler` instance to `chan create`.

## 2. Stacked uppercase transform

- `chan push` takes the channel and the transform command/object, and `chan pop` removes the top transform without closing the channel.

[refchan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/refchan.html
[transchan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/transchan.html
[chan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/chan.html
