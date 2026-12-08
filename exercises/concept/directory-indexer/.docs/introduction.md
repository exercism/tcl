# Introduction

## Files and Paths

Tcl provides two built-in commands for working with the filesystem across platforms: `file` for path manipulation and filesystem operations, and `glob` for finding matching files on disk.
Forward slashes `/` work as path separators on all platforms in Tcl, including Windows.

### Building and Inspecting Paths

Use `file join` to combine path segments with the platform's separator instead of concatenating strings manually:

```tcl
set configPath [file join "etc" "app" "settings.conf"]
puts $configPath
# => etc/app/settings.conf
```

Use `file split`, `file dirname`, and `file tail` to break a path into its parts:

```tcl
set path "/var/log/app/server.log"

puts [file split $path]
# => / var log app server.log

puts [file dirname $path]
# => /var/log/app

puts [file tail $path]
# => server.log
```

Use `file normalize` to turn a relative path into an absolute path and resolve `.` and `..` segments:

```tcl
puts [file normalize [file join "src" ".." "README.md"]]
# => /current/working/dir/README.md
```

### Checking and Managing Files

Use `file exists` and `file isdirectory` to inspect whether a path exists and whether it is a directory (both return `1` or `0`):

```tcl
puts [file exists "README.md"]
puts [file isdirectory "src"]
```

Use `file mkdir` to create a directory (including any missing parent directories), and `file delete` to remove a file or empty directory:

```tcl
file mkdir [file join "build" "reports"]
file delete [file join "build" "reports"]
```

Pass `-force` to `file delete` when removing a non-empty directory tree.

### Finding Files with `glob`

The `glob` command searches the filesystem for paths matching one or more glob patterns and returns them as a list.
By default, `glob` raises an error if no files match, so pass `-nocomplain` when an empty list is acceptable:

```tcl
set tclFiles [glob -nocomplain -directory "src" -- *.tcl]
```

Common options for `glob` include:

- `-nocomplain` returns an empty list instead of raising an error when no files match.
- `-directory dir` searches inside `dir` instead of the current working directory.
- `-types f` restricts matches to regular files, while `-types d` restricts matches to directories.
- `-tails` returns only the filename portion relative to `-directory` rather than full paths.
- `--` marks the end of options so a pattern starting with `-` is not treated as an option.

Because `glob` returns entries in filesystem order, wrap the result in `lsort` when you need deterministic ordering:

```tcl
set dirs [lsort [glob -nocomplain -directory "." -types d -- *]]
```
