# Design

## Goal

The goal of this exercise is to introduce Tcl's channel-based file I/O, explicit encoding and translation configuration, streaming line-by-line processing, and safe `try ... finally` resource cleanup.

## Learning objectives

- Open and close file channels safely using `open`, `close`, and `try ... finally`.
- Configure channel `-encoding`, `-translation`, and Tcl 9 `-profile strict` via `chan configure`.
- Read whole files with `read` and stream line-oriented files with `while {[gets $fh line] >= 0}`.
- Write lines with `puts` and flush buffered output with `flush`.
- Copy raw binary streams directly between channels with `chan copy`.

## Out of scope

- Non-blocking I/O, `chan event`, and the Tcl event loop.
- Network sockets and external command pipelines (`open |...`).
- Reflected/stacked virtual channels (`chan create`, `chan push`).

## Concepts

The Concepts this exercise unlocks are:

- `file-io`

## Prerequisites

- `files-and-paths`
- `error-handling`
