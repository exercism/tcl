# Design

## Goal

The goal of this exercise is to practice safe dynamic evaluation in Tcl using `subst -nocommands -nobackslashes`, `list` as a command builder, `eval`/`uplevel`, and `{*}` while preventing double-substitution vulnerabilities.

## Learning objectives

- Expand variable placeholders in untrusted templates safely with `subst -nocommands -nobackslashes`.
- Construct injection-safe dynamic commands with `list`.
- Evaluate dynamic scripts and callbacks safely with `uplevel`, `eval`, and `{*}`.

## Out of scope

- Sandboxed child interpreters (`interp create -safe`), covered in `child-interpreters`.

## Concepts

The Concepts this exercise unlocks are:

- `dynamic-evaluation`

## Prerequisites

- `argument-expansion`
- `uplevel-and-control-structures`
