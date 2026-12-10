# Implement the procedures for KV Store Server below.
#
# Practice building an event-driven loopback TCP server and client using
# `socket`, `chan configure`, `chan event`, and `vwait`.

# 1. Start and stop the server
#    startServer:
#      Initialize an empty key-value store, open a TCP server socket on
#      127.0.0.1 with an ephemeral port (0) using `socket -server`, and
#      return a two-element list {serverSock port}.
proc startServer {} {
    # initialize store, open server socket on 127.0.0.1 port 0,
    # inspect -sockname for port, and return {serverSock port}
}

#    stopServer serverSock:
#      Close the listening server socket.
proc stopServer {serverSock} {
    # close serverSock
}

# 2. Send a single command
#    In the `socket -server` accept callback, configure each accepted client
#    socket with -blocking 0 and -buffering line, and handle each incoming line:
#      - "SET key value" -> store value for key and reply "OK"
#      - "GET key"       -> reply "VALUE <val>" if present, or "NOT_FOUND"
#      - "DEL key"       -> delete key and reply "DELETED" if present, or "NOT_FOUND"
#      - anything else   -> reply "ERR unknown command"
#    On EOF, clear the readable handler and close the client socket.
#
#    sendCommand port command:
#      Connect asynchronously to 127.0.0.1 on port, send command, wait via
#      chan event and vwait for the single-line response, close the client
#      socket, and return the response line.
proc sendCommand {port command} {
    # open async client socket, configure -blocking 0 -buffering line,
    # send command, wait for reply, close socket, and return reply
}

# 3. Send a batch of commands
#    sendBatch port commands:
#      If commands is empty, return an empty list.
#      Otherwise, open a single client connection to 127.0.0.1 on port, send
#      each command in commands, collect one response line per command, close
#      the client socket, and return the list of responses.
proc sendBatch {port commands} {
    # send all commands over one connection and collect all responses
}
