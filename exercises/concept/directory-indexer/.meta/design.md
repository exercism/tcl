# Design

## Goal

The goal of this exercise is to introduce cross-platform path manipulation, directory management, and filesystem pattern matching using Tcl's `file` and `glob` commands.

## Learning objectives

- Join path segments portably with `file join`.
- Split and inspect path components with `file split`, `file dirname`, and `file tail`.
- Resolve relative segments into canonical absolute paths with `file normalize`.
- Create and remove directory trees with `file mkdir` and `file delete -force`.
- Check filesystem state with `file exists` and `file isdirectory`.
- Match and sort regular files in a directory using `glob` (`-nocomplain`, `-directory`, `-types f`, `-tails`, `--`) and `lsort`.

## Out of scope

- Opening, reading, or writing file contents (`open`, `read`, `gets`, `puts`, `chan`).
- File permissions, timestamps, and symbolic link creation (`file attributes`, `file mtime`, `file link`).
- Recursive directory traversal across arbitrarily nested subdirectories.

## Concepts

The Concepts this exercise unlocks are:

- `files-and-paths`

## Prerequisites

- `glob-matching`
