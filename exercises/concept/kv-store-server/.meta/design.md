# Design

## Goal

The goal of this exercise is to introduce TCP client and server sockets in Tcl, ephemeral port binding, line-buffered non-blocking socket configuration, and event-driven request/response handling.

## Learning objectives

- Open a loopback TCP server on an ephemeral port using `socket -server ... -myaddr 127.0.0.1 0` and retrieve the assigned port from `chan configure ... -sockname`.
- Open asynchronous TCP client connections with `socket -async`.
- Configure sockets with `-blocking 0 -buffering line` for line-oriented protocols.
- Handle concurrent client/server I/O in a single-threaded process using `chan event` and `vwait`.

## Out of scope

- TLS/SSL sockets (`tls` extension).
- Multi-process or threaded socket servers.
- Binary framing protocols and `chan copy` file streaming.

## Concepts

The Concepts this exercise unlocks are:

- `network-io`

## Prerequisites

- `event-loop`
