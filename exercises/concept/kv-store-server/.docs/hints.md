# Hints

## General

- Refer to the [Tcl `socket` manual page][socket-man] and the [Tcl `chan` manual page][chan-man].
- Always set `-buffering line` and `-blocking 0` on both server-accepted sockets and client sockets so `puts` flushes each line and `gets` never stalls the event loop.
- `startServer` should return immediately without calling `vwait`: the Tcl event loop runs during `vwait` in `sendCommand` and `sendBatch`, servicing both the server's `socket -server` accept callback and `chan event` handlers in the same process.

## 1. Start and stop the server

- Bind to loopback with `socket -server ... -myaddr 127.0.0.1 0` and read index `2` of `chan configure $srv -sockname` for the assigned ephemeral port.

## 2. Send a single command

- In the server's `readable` handler, loop with `while {[gets $sock line] >= 0}` so all buffered lines are drained, and check `if {[eof $sock]}` afterward (rather than `elseif`) to clear the handler and close the client socket.
- `lassign [string trim $line] cmd key val` and `switch -exact --` provide a clean way to parse and dispatch `SET`, `GET`, and `DEL` (remember that `lassign` assigns one element per variable and returns any remaining elements).
- A single command is just a one-element batch (`lindex [sendBatch $port [list $command]] 0` so `sendCommand` returns the line string rather than a list), or a client socket that sets its `vwait` flag as soon as one line is read.

## 3. Send a batch of commands

- Open the client with `socket -async`, attach a `readable` handler that appends each response line to a global list and triggers `vwait` once the expected number of lines (`[llength $commands]`) has arrived, then close the client socket.
- Do not wait solely for `eof` on the client socket: because the server keeps the connection open until the client closes, waiting for `eof` without counting replies (or half-closing with `chan close $cli write`) will deadlock.

[socket-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/socket.html
[chan-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/chan.html
