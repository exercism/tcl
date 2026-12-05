# Network I/O

Because Tcl represents TCP connections as standard channels, everything you know about `gets`, `puts`, `flush`, `chan configure`, `chan event`, and `chan copy` applies directly to sockets.

## Server Sockets (`socket -server`)

`socket -server acceptProc ?-myaddr addr? port` opens a listening TCP socket and invokes `acceptProc chan clientAddr clientPort` whenever a client connects:

- Use `-myaddr 127.0.0.1` for local-only services and tests.
- Use port `0` to bind an ephemeral port, then read `[lindex [chan configure $srv -sockname] 2]` to discover the assigned port.
- Close the listening socket (`close $srv`) when you want to stop accepting new connections (existing client sockets remain open until closed).

## Client Sockets (`socket`)

`socket ?-myaddr addr? ?-myport port? ?-async? host port` opens a TCP connection to `host:port`:

- Without `-async`, `socket` blocks until the TCP handshake completes or fails.
- With `-async`, `socket` returns immediately; wait for a `writable` event and check `chan configure $sock -error` (empty string means connected, non-empty gives the error message).

## Socket `chan configure` Options

- `-sockname`: returns `{addr host port}` for the local endpoint of the socket.
- `-peername`: returns `{addr host port}` for the remote peer (only on connected sockets).
- `-buffering full|line|none`: defaults to `full` on sockets.
  Set `-buffering line` for line-oriented text protocols so `puts` sends each line immediately.
- `-blocking 0|1`: set `0` for event-driven I/O with `chan event`.
- `-error`: returns and clears any pending asynchronous socket error.

## `chan pending` and `chan copy` Over Sockets

- `chan pending input $sock` returns the number of buffered unread bytes currently waiting in Tcl's input buffer, while `chan pending output $sock` returns the number of bytes queued for writing.
- `chan copy $inSock $outSock ?-size n? ?-command callback?` streams data between sockets (or between a file and a socket).
  Passing `-command callback` makes `chan copy` non-blocking and invokes `callback bytes ?error?` when the transfer completes.

## Event-Driven Request/Response Pitfalls

- **Deadlock on synchronous `gets`**: If a server and client run in the same single-threaded `tclsh` process, a blocking `gets` on the client prevents the event loop from running the server's `acceptProc`.
  Use `-blocking 0` and `chan event` with `vwait` (or `-async` on the client).
- **Missing `flush` or `-buffering line`**: Waiting for a response that was never flushed is the most common socket bug.
  Always configure `-buffering line` or call `flush` after writing a request or response.
- **Forgetting to clean up on `eof`**: Always clear `chan event $sock readable {}` and `close $sock` when `[eof $sock]` becomes `1`.
