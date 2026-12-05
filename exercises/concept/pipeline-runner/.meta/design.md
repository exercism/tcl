# Design

## Goal

The goal of this exercise is to teach running external processes safely with `exec`, streaming command pipelines with `open |...`, inspecting CLI argument globals (`argc`, `argv`, `argv0`), and managing background processes with Tcl 9 `tcl::process`.

## Learning objectives

- Capture `stdout`, `stderr`, and exit status separately using `exec` redirections and `try ... trap {CHILDSTATUS}`.
- Stream output from a command pipeline channel (`open [list | ...]`) with `gets` and `try ... finally`.
- Read Tcl's global CLI arguments (`::argv0`, `::argc`, `::argv`).
- Launch background processes (`exec ... &`) and wait for/reap them using `tcl::process status -wait` and `tcl::process purge`.

## Out of scope

- Interactive bidirectional `r+` pipe protocols with `chan event`.
- Signal sending or process-group management.

## Concepts

The Concepts this exercise unlocks are:

- `external-processes`

## Prerequisites

- `file-io`
