proc buildPath {rootDir subDir fileName} {
    return [file join $rootDir $subDir $fileName]
}

proc splitPath {path} {
    return [file split $path]
}

proc pathLocation {path} {
    return [list [file dirname $path] [file tail $path]]
}

proc normalizePath {baseDir relativePath} {
    return [file normalize [file join $baseDir $relativePath]]
}

proc prepareStagingDir {dirPath} {
    file mkdir $dirPath
    return [file isdirectory $dirPath]
}

proc removeStagingDir {dirPath} {
    file delete -force -- $dirPath
    return [expr {![file exists $dirPath]}]
}

proc listMatchingFiles {dir pattern} {
    return [lsort [glob -nocomplain -directory $dir -types f -tails -- $pattern]]
}
