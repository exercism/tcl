# Implement the classes and procedures for In-Memory Channel below.
#
# Practice building a reflected channel with `chan create` and a stacked
# channel transform with `chan push` and `chan pop`.

# 1. MemChannelHandler (oo::class) and openMemoryChannel ?initial?
#    MemChannelHandler:
#      - constructor {{initial ""}}: store initial bytes in buf and set pos to 0.
#      - method initialize {chan mode}: return {initialize finalize watch read write seek}.
#      - method finalize {chan}: destroy this handler instance (`my destroy`).
#      - method watch {chan events}: no-op.
#      - method read {chan count}: return up to `count` bytes from `pos` and advance `pos`.
#      - method write {chan data}: append `data` to `buf` and return [string length $data].
#      - method seek {chan offset base}: update `pos` relative to "start",
#        "current", or "end" (raise an error if new position < 0) and return `pos`.
#    openMemoryChannel {{initial ""}}:
#      - create a MemChannelHandler instance with `initial` and return a
#        {read write} reflected channel via `chan create`.
oo::class create MemChannelHandler {
    # implement constructor, initialize, finalize, watch, read, write, seek
}

proc openMemoryChannel {{initial ""}} {
    # return [chan create {read write} [MemChannelHandler new $initial]]
}

# 2. UpperTransform (oo::class), pushUppercase, and popTransform
#    UpperTransform:
#      - method initialize {chan mode}: return {initialize finalize write read}.
#      - method finalize {chan}: destroy this transform instance (`my destroy`).
#      - method write {chan data}: return [string toupper $data].
#      - method read {chan data}: return [string toupper $data].
#    pushUppercase channel:
#      - push a new UpperTransform onto `channel` via `chan push` and return `channel`.
#    popTransform channel:
#      - remove the topmost transform from `channel` via `chan pop`.
oo::class create UpperTransform {
    # implement initialize, finalize, write, read
}

proc pushUppercase {channel} {
    # push UpperTransform onto channel and return channel
}

proc popTransform {channel} {
    # pop the topmost transform from channel
}
