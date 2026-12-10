# Instructions

You are building an in-memory key-value store server and client over local loopback TCP sockets.
Your server will listen on an ephemeral port on `127.0.0.1` and respond to line-oriented `SET`, `GET`, and `DEL` commands.

## 1. Start and stop the server

Implement `startServer` (taking no arguments) and `stopServer` (taking `serverSock`):

- `startServer`: initialize an empty key-value store, open a TCP server socket on `127.0.0.1` port `0` using `socket -server`, and return a two-element list `{serverSock port}` immediately (do not call `vwait` in `startServer`), where `port` is obtained from `chan configure $serverSock -sockname`.
- `stopServer serverSock`: close `serverSock`.

## 2. Send a single command

Implement the server's client connection handling (the `socket -server` accept callback) and `sendCommand` taking `port` and `command`:

- In the server's accept callback, configure each accepted client socket with `-blocking 0` and `-buffering line`, and attach a `readable` `chan event` handler.
- On each line received from a client, respond with:
  - `"SET key value"`: store `value` under `key` and reply `"OK"`.
  - `"GET key"`: reply `"VALUE <val>"` if `key` exists, or `"NOT_FOUND"`.
  - `"DEL key"`: remove `key` and reply `"DELETED"` if it existed, or `"NOT_FOUND"`.
  - Any other command: reply `"ERR unknown command"`.
- On EOF (`eof`), clear the `readable` handler and close the client socket.
- `sendCommand port command`: connect asynchronously to `127.0.0.1` on `port` (`socket -async`), configure `-blocking 0 -buffering line`, send `command`, wait for the single response line using `chan event` and `vwait` (triggering `vwait` as soon as the line is read, rather than waiting for EOF), close the client socket, and return the response line.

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
- Otherwise, open a single client connection to `127.0.0.1` on `port`, send every command in `commands`, collect one response line per command via `chan event` and `vwait` (finishing once all expected replies have arrived, since the server keeps the connection open until the client closes), close the client socket, and return the list of responses.
