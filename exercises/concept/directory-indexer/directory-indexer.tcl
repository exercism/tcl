# Implement the procedures for Directory Indexer below.
#
# Practice manipulating cross-platform paths, inspecting and managing
# directories, and finding files with `file` and `glob`.

# 1. buildPath rootDir subDir fileName
#    Combine rootDir, subDir, and fileName into a single path using `file join`.
proc buildPath {rootDir subDir fileName} {
    # join the three path components
}

# 2. splitPath path
#    Return a list of the individual path components using `file split`.
proc splitPath {path} {
    # split path into its components
}

#    pathLocation path
#    Return a two-element list containing the parent directory (`file dirname`)
#    and the final component (`file tail`) of path.
proc pathLocation {path} {
    # return a list with dirname and tail
}

# 3. normalizePath baseDir relativePath
#    Join baseDir and relativePath, then resolve any `.` or `..` segments
#    into a canonical absolute path using `file normalize`.
proc normalizePath {baseDir relativePath} {
    # join baseDir and relativePath, then normalize
}

# 4. prepareStagingDir dirPath
#    Create dirPath (including any missing parents) with `file mkdir` and
#    return 1 if it exists as a directory (0 otherwise).
proc prepareStagingDir {dirPath} {
    # create the directory and check with file isdirectory
}

#    removeStagingDir dirPath
#    Remove dirPath and all its contents with `file delete -force`, then
#    return 1 if it does not exist (0 otherwise).
proc removeStagingDir {dirPath} {
    # delete the directory tree and check with file exists
}

# 5. listMatchingFiles dir pattern
#    Return a sorted list of filenames (relative to dir) for regular files
#    inside dir matching pattern. Return an empty list if none match.
proc listMatchingFiles {dir pattern} {
    # use glob with -nocomplain, -directory, -types f, -tails, and sort with lsort
}
