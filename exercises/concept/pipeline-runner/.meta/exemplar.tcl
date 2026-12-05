proc _readAndRemove {path} {
    set fh [open $path "r"]
    try {
        return [read -nonewline $fh]
    } finally {
        close $fh
        file delete -- $path
    }
}

proc runCapture {script} {
    close [file tempfile outPath]
    close [file tempfile errPath]
    set exitCode 0
    try {
        exec [info nameofexecutable] << $script > $outPath 2> $errPath
    } trap {CHILDSTATUS} {} {
        set exitCode [lindex $::errorCode 2]
    }
    set outText [_readAndRemove $outPath]
    set errText [_readAndRemove $errPath]
    return [list $exitCode $outText $errText]
}

proc streamPipeline {script} {
    set pipe [open [list | [info nameofexecutable] << $script] "r"]
    set lines [list]
    try {
        while {[gets $pipe line] >= 0} {
            lappend lines $line
        }
    } finally {
        close $pipe
    }
    return $lines
}

proc cliSummary {} {
    return [list $::argv0 $::argc $::argv]
}

proc runBackground {scripts} {
    set prevAutopurge [tcl::process autopurge]
    tcl::process autopurge 0
    try {
        set pids [list]
        foreach script $scripts {
            lappend pids [exec [info nameofexecutable] << $script &]
        }
        set codes [list]
        foreach pid $pids {
            set statusMap [tcl::process status -wait $pid]
            set entry [lindex $statusMap 1]
            if {$entry eq "0"} {
                lappend codes 0
            } else {
                lappend codes [lindex $entry 2 2]
            }
            tcl::process purge $pid
        }
        return $codes
    } finally {
        tcl::process autopurge $prevAutopurge
    }
}
