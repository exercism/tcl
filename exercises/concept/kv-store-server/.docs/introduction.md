# Introduction

## Network I/O

Tcl's `socket` command creates TCP client and server channels that work with `gets`, `puts`, `chan configure`, and `chan event` just like file channels.

### Creating a TCP Server with `socket -server`

Pass `-server callback` to `socket` to listen for incoming TCP connections on a port.
Passing port `0` asks the operating system to pick an available ephemeral port, and `-myaddr 127.0.0.1` restricts connections to the local loopback interface:

```tcl
proc onAccept {sock clientAddr clientPort} {
    chan configure $sock -blocking 0 -buffering line
    chan event $sock readable [list handleClient $sock]
}

set srv [socket -server onAccept -myaddr 127.0.0.1 0]
set port [lindex [chan configure $srv -sockname] 2]
```

`chan configure $srv -sockname` returns a three-element list `{address hostname port}`, so index `2` gives the actual port number assigned by the OS.

### Connecting as a TCP Client

Use `socket ?-async? host port` to open a client connection to a server.
In a single-threaded event-driven program (such as when a client and server run in the same `tclsh` process), pass `-async` and `-blocking 0` so neither side stalls the event loop:

```tcl
set cli [socket -async 127.0.0.1 $port]
chan configure $cli -blocking 0 -buffering line
```

### Buffering and Event-Driven Request/Response

By default, sockets use `full` buffering, meaning `puts $sock "PING"` may sit in memory until the buffer fills or the socket closes.
Set `-buffering line` on request/response sockets (or call `flush $sock` explicitly) so each newline-terminated message is sent immediately:

```tcl
proc handleClient {sock} {
    if {[gets $sock line] >= 0} {
        puts $sock "ECHO: $line"
    } elseif {[eof $sock]} {
        chan event $sock readable {}
        close $sock
    }
}
```

Enter the event loop with `vwait` so the server's accept callback and client `readable` handlers can run, and close both client and server sockets when finished.
