# Design

## Goal

The goal of this exercise is to introduce parsing and formatting timestamps, performing calendar arithmetic, handling timezones, and reading system time with Tcl's `clock` command.

## Learning objectives

- Parse structured date/time strings into Unix epoch timestamps with `clock scan -format ... -timezone :UTC`.
- Format epoch timestamps into human-readable strings with `clock format`.
- Perform positive and negative calendar arithmetic with `clock add`.
- Convert and format timestamps across IANA timezones with `-timezone :Area/Location`.
- Measure elapsed time in seconds using `clock seconds` and `expr`.

## Out of scope

- Free-form `clock scan` without `-format`.
- Sub-second benchmarking with `clock clicks` or `clock microseconds`.
- Localized weekday/month formatting with `-locale`.
- Error handling on malformed date strings (`error-handling`).

## Concepts

The Concepts this exercise unlocks are:

- `time-and-dates`

## Prerequisites

- `strings`
- `numbers`
