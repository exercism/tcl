proc readFileText {path {encoding "utf-8"}} {
    set fh [open $path "r"]
    try {
        chan configure $fh -encoding $encoding -profile strict
        return [read $fh]
    } finally {
        close $fh
    }
}

proc writeCsvLines {path lines {translation "lf"}} {
    set fh [open $path "w"]
    try {
        chan configure $fh -encoding utf-8 -profile strict -translation $translation
        set i 0
        set count [llength $lines]
        while {$i < $count} {
            puts $fh [lindex $lines $i]
            incr i
        }
        flush $fh
    } finally {
        close $fh
    }
}

proc countDataLines {path} {
    set fh [open $path "r"]
    try {
        chan configure $fh -encoding utf-8 -profile strict
        set count 0
        while {[gets $fh line] >= 0} {
            if {[string trim $line] ne ""} {
                incr count
            }
        }
        return $count
    } finally {
        close $fh
    }
}

proc filterCsvRows {inPath outPath prefix} {
    set in [open $inPath "r"]
    try {
        chan configure $in -encoding utf-8 -profile strict
        set out [open $outPath "w"]
        try {
            chan configure $out -encoding utf-8 -profile strict -translation lf
            set written 0
            if {[gets $in header] >= 0} {
                puts $out $header
                incr written
                set prefixLen [string length $prefix]
                while {[gets $in line] >= 0} {
                    if {[string equal -length $prefixLen $prefix $line]} {
                        puts $out $line
                        incr written
                    }
                }
            }
            flush $out
            return $written
        } finally {
            close $out
        }
    } finally {
        close $in
    }
}

proc copyStream {inPath outPath} {
    set in [open $inPath "rb"]
    try {
        set out [open $outPath "wb"]
        try {
            return [chan copy $in $out]
        } finally {
            close $out
        }
    } finally {
        close $in
    }
}
