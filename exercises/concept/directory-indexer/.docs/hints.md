# Hints

## General

- Refer to the [Tcl `file` manual page][file-man] and the [Tcl `glob` manual page][glob-man] for full details on subcommands and options.
- Always pass `--` before variable paths or patterns in commands like `file delete` and `glob` so values starting with `-` are not treated as options.

## 1. Build a path from components

- Use `file join` with all three arguments to combine them with the platform separator.

## 2. Inspect path components

- `file split` returns a list of path components.
- Combine `list`, `file dirname`, and `file tail` to build the two-element result for `pathLocation`.

## 3. Normalize paths

- First combine `baseDir` and `relativePath` with `file join`, then pass the result to `file normalize`.

## 4. Prepare and remove a staging directory

- `file mkdir` creates any missing parent directories automatically.
- `file isdirectory` checks whether a path exists and is a directory.
- `file delete -force -- $dirPath` removes a directory even if it is not empty.
- `file exists` returns `1` if a path exists and `0` if it does not.
- Negate the result of `file exists` with `!` inside `expr {...}` to return `1` when the directory does not exist.

## 5. List matching files

- Pass `-nocomplain` to `glob` so an unmatched pattern returns an empty list instead of raising an error.
- Use `-directory $dir` to search inside `dir`, `-types f` to match only regular files (excluding subdirectories), and `-tails` to return filenames without the directory prefix.
- Wrap the `glob` result in `lsort` to guarantee deterministic alphabetical order.

[file-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/file.html
[glob-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/glob.html
