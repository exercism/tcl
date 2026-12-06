# Introduction

## Async Coroutines

In Tcl, event-driven callbacks with `after` and `chan event` often split sequential logic across several small procedures.
By combining **coroutines** with the **event loop**, a coroutine can schedule an event to resume itself and then `yield`, letting you write asynchronous code that reads top to bottom.

### Pausing Without Blocking the Event Loop

A coroutine can pause for `ms` milliseconds by scheduling `[info coroutine]` with `after` and immediately calling `yield`:

```tcl
proc asyncSleep {ms} {
    after $ms [list [info coroutine]]
    yield
}

proc ticker {} {
    puts "start"
    asyncSleep 20
    puts "after 20ms"
    set ::done 1
}

set ::done 0
coroutine tick ticker
vwait ::done
# => start
# => after 20ms
```

Because `yield` suspends only the coroutine and returns control to the event loop, other timers and I/O handlers continue running while `ticker` waits.
Calling single-argument `after $ms` instead would block the entire interpreter and freeze all other events.

### Awaiting Channel Events

The same pattern works with `chan event` for non-blocking I/O.
Register `[info coroutine]` as the `readable` (or `writable`) handler, call `yield`, and clear the handler once the coroutine resumes:

```tcl
proc asyncGets {ch} {
    while {1} {
        set line ""
        set count [gets $ch line]
        if {$count >= 0} {
            return $line
        }
        if {[eof $ch]} {
            return ""
        }
        chan event $ch readable [list [info coroutine]]
        yield
        chan event $ch readable {}
    }
}
```

Clearing the handler with `{}` ensures the channel does not trigger extra resumes while the coroutine is busy doing other work.

### Coordinating with `vwait`

Remember that `after` and `chan event` callbacks only fire while the event loop is active.
Start the coroutine, then enter `vwait` on a global status variable that the coroutine sets when its work completes.
