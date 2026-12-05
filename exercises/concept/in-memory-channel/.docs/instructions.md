# Instructions

You are building an in-memory virtual channel and a stacked transform for testing I/O pipelines without touching disk.

## 1. Reflected in-memory channel

Implement `MemChannelHandler` (`oo::class`) and `openMemoryChannel`:

- `MemChannelHandler`:
  - `constructor {{initial ""}}`: store `initial` bytes in `buf` and set the read position `pos` to `0`.
  - `method initialize {chan mode}`: return `{initialize finalize watch read write seek}`.
  - `method finalize {chan}`: destroy the handler instance (`my destroy`).
  - `method watch {chan events}`: do nothing.
  - `method read {chan count}`: return up to `count` bytes starting at `pos` and advance `pos` by the number of bytes returned.
  - `method write {chan data}`: append `data` to `buf` and return the byte count (`[string length $data]`).
  - `method seek {chan offset base}`: compute the new position from `base` (`"start"`, `"current"`, or `"end"`), raise an error if the resulting position is negative, update `pos`, and return `pos`.
- `openMemoryChannel {{initial ""}}`:
  - Create a `MemChannelHandler` instance with `initial` and return a `{read write}` channel created with `chan create`.

```tcl
set ch [openMemoryChannel]
puts $ch "alpha"
flush $ch
gets $ch
# => alpha
close $ch
```

## 2. Stacked uppercase transform

Implement `UpperTransform` (`oo::class`), `pushUppercase`, and `popTransform`:

- `UpperTransform`:
  - `method initialize {chan mode}`: return `{initialize finalize write read}`.
  - `method finalize {chan}`: destroy the transform instance (`my destroy`).
  - `method write {chan data}`: return `[string toupper $data]`.
  - `method read {chan data}`: return `[string toupper $data]`.
- `pushUppercase channel`: push a new `UpperTransform` onto `channel` with `chan push` and return `channel`.
- `popTransform channel`: remove the topmost transform from `channel` with `chan pop`.
