# Instructions

You are building a lightweight directory indexer for a developer tool that needs to work reliably across operating systems.
Your task is to implement five sets of path and directory helpers using Tcl's `file` and `glob` commands.

## 1. Build a path from components

Implement `buildPath` taking `rootDir`, `subDir`, and `fileName`, and returning them combined into a single cross-platform path.

```tcl
buildPath "docs" "guides" "intro.md"
# => docs/guides/intro.md
```

## 2. Inspect path components

Implement two procedures to inspect a path's structure:

- `splitPath path`: return a list of the individual path components.
- `pathLocation path`: return a two-element list containing the parent directory and the final filename component.

```tcl
splitPath "/var/log/app/server.log"
# => / var log app server.log

pathLocation "/var/log/app/server.log"
# => /var/log/app server.log
```

## 3. Normalize paths

Implement `normalizePath` taking `baseDir` and `relativePath`.
Combine them and resolve any `.` or `..` segments into a canonical absolute path.

```tcl
normalizePath "/tmp/workspace/src" "../lib/helper.tcl"
# => /tmp/workspace/lib/helper.tcl
```

(On macOS, `/tmp` may resolve to `/private/tmp` because `file normalize` resolves symbolic links.)

## 4. Prepare and remove a staging directory

Implement two procedures for managing a temporary staging directory:

- `prepareStagingDir dirPath`: create `dirPath` (including any missing parent directories) and return `1` if it exists as a directory, or `0` otherwise.
- `removeStagingDir dirPath`: delete `dirPath` and any contents inside it, then return `1` if the directory does not exist, or `0` otherwise.

## 5. List matching files

Implement `listMatchingFiles` taking `dir` and `pattern`.
Return a sorted list of filenames (relative to `dir`, not full paths) for regular files inside `dir` that match `pattern`.
Return an empty list if no files match.

```tcl
listMatchingFiles "/tmp/project" "*.tcl"
# => alpha.tcl zebra.tcl
```
