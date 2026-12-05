# Instructions

You are building an in-memory key-value store server and client over local loopback TCP sockets.
Your server will listen on an ephemeral port on `127.0.0.1` and respond to line-oriented `SET`, `GET`, and `DEL` commands.

## 1. Start and stop the server

Implement `startServer` (taking no arguments) and `stopServer` (taking `serverSock`):

- `startServer`: initialize an empty key-value store, open a TCP server socket on `127.0.0.1` port `0` using `socket -server`, and return a two-element list `{serverSock port}` where `port` is obtained from `chan configure $serverSock -sockname`.
- Configure each accepted client socket with `-blocking 0` and `-buffering line`, and attach a `readable` `chan event` handler.
- On each line received from a client, respond with:
  - `"SET key value"`: store `value` under `key` and reply `"OK"`.
  - `"GET key"`: reply `"VALUE <val>"` if `key` exists, or `"NOT_FOUND"`.
  - `"DEL key"`: remove `key` and reply `"DELETED"` if it existed, or `"NOT_FOUND"`.
  - Any other command: reply `"ERR unknown command"`.
- On EOF (`eof`), clear the `readable` handler and close the client socket.
- `stopServer serverSock`: close `serverSock`.

## 2. Send a single command

Implement `sendCommand` taking `port` and `command`:

- Connect asynchronously to `127.0.0.1` on `port` (`socket -async`), configure `-blocking 0 -buffering line`, send `command`, wait for the single response line using `chan event` and `vwait`, close the client socket, and return the response line.

```tcl
lassign [startServer] srv port
sendCommand $port "SET lang tcl"
# => OK
sendCommand $port "GET lang"
# => VALUE tcl
stopServer $srv
```

## 3. Send a batch of commands

Implement `sendBatch` taking `port` and `commands`:

- If `commands` is empty, return an empty list without connecting.
- Otherwise, open a single client connection to `127.0.0.1` on `port`, send every command in `commands`, collect one response line per command via `chan event` and `vwait`, close the client socket, and return the list of responses.
