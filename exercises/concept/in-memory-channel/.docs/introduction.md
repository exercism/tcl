# Introduction

## Virtual Channels

Tcl lets you implement custom I/O channels and channel filters purely in Tcl script using **reflected channels** (`chan create`) and **channel transforms** (`chan push`).
Because they produce standard Tcl channels, callers can use `puts`, `gets`, `read`, `flush`, and `close` on them without knowing anything about the underlying implementation.

### Reflected Channels with `chan create`

`chan create modeList cmdPrefix` creates a new channel backed by a handler command (typically a TclOO object).
`modeList` is `{read}`, `{write}`, or `{read write}`, and Tcl invokes subcommands on `cmdPrefix` for each channel operation:

- `initialize chan mode`: must return the list of subcommands the handler supports (for example, `{initialize finalize watch read write}`).
- `watch chan events`: called by Tcl when `chan event` interests change (can be an empty body when `chan event` is not used).
- `read chan count`: returns up to `count` bytes, or `""` at end-of-file.
- `write chan data`: consumes `data` (raw bytes) and returns the number of bytes written.
- `finalize chan`: called when `close $chan` runs, where the handler can clean up (for example, `my destroy`).

```tcl
oo::class create MemoryChannel {
    constructor {} {
        variable buf ""
        variable pos 0
    }

    method initialize {chan mode} {
        # Tell Tcl which channel subcommands this handler implements.
        return {initialize finalize watch read write}
    }

    method finalize {chan} {
        my destroy
    }

    method watch {chan events} {}

    method read {chan count} {
        variable buf
        variable pos
        set chunk [string range $buf $pos [expr {$pos + $count - 1}]]
        incr pos [string length $chunk]
        return $chunk
    }

    method write {chan data} {
        variable buf
        append buf $data
        return [string length $data]
    }
}

set ch [chan create {read write} [MemoryChannel new]]
puts $ch "hello"
flush $ch
puts [gets $ch]
# => hello
close $ch
```

### Channel Transforms with `chan push`

`chan push channel cmdPrefix` stacks a transform on top of any open channel (a file, socket, or reflected channel).
The transform intercepts bytes flowing through `read` and `write`:

```tcl
oo::class create UpperTransform {
    method initialize {chan mode} {
        # Tell Tcl which transform subcommands this handler implements.
        return {initialize finalize write read}
    }

    method finalize {chan} {
        my destroy
    }

    method write {chan data} {
        return [string toupper $data]
    }

    method read {chan data} {
        return [string toupper $data]
    }
}
```

Use `chan pop $channel` to remove the topmost stacked transform without closing the underlying channel.
For the full transform handler protocol (including `drain`, `flush`, and `limit?`), see the [`transchan` manual page][transchan].

[transchan]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/transchan.html
