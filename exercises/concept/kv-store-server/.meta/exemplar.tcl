proc _kvHandleLine {sock line} {
    set trimmed [string trim $line]
    lassign $trimmed cmd key val
    switch -exact -- $cmd {
        "SET" {
            set ::kvStore($key) $val
            puts $sock "OK"
        }
        "GET" {
            if {[info exists ::kvStore($key)]} {
                puts $sock "VALUE $::kvStore($key)"
            } else {
                puts $sock "NOT_FOUND"
            }
        }
        "DEL" {
            if {[info exists ::kvStore($key)]} {
                unset ::kvStore($key)
                puts $sock "DELETED"
            } else {
                puts $sock "NOT_FOUND"
            }
        }
        default {
            puts $sock "ERR unknown command"
        }
    }
}

proc _kvOnReadable {sock} {
    while {[gets $sock line] >= 0} {
        _kvHandleLine $sock $line
    }
    if {[eof $sock]} {
        chan event $sock readable {}
        close $sock
    }
}

proc _kvOnAccept {sock addr port} {
    chan configure $sock -blocking 0 -buffering line
    chan event $sock readable [list _kvOnReadable $sock]
}

proc startServer {} {
    array unset ::kvStore
    array set ::kvStore {}
    set srv [socket -server _kvOnAccept -myaddr 127.0.0.1 0]
    set port [lindex [chan configure $srv -sockname] 2]
    return [list $srv $port]
}

proc stopServer {serverSock} {
    close $serverSock
}

proc _kvClientReadable {sock} {
    while {[gets $sock line] >= 0} {
        lappend ::kvClientReplies $line
        if {[llength $::kvClientReplies] >= $::kvExpectedReplies} {
            set ::kvClientDone 1
        }
    }
    if {[eof $sock]} {
        chan event $sock readable {}
        set ::kvClientDone 1
    }
}

proc sendBatch {port commands} {
    set count [llength $commands]
    if {$count == 0} {
        return [list]
    }
    set ::kvClientReplies [list]
    set ::kvExpectedReplies $count
    set ::kvClientDone 0
    set cli [socket -async 127.0.0.1 $port]
    chan configure $cli -blocking 0 -buffering line
    chan event $cli readable [list _kvClientReadable $cli]
    foreach cmd $commands {
        puts $cli $cmd
    }
    vwait ::kvClientDone
    chan event $cli readable {}
    close $cli
    return $::kvClientReplies
}

proc sendCommand {port command} {
    return [lindex [sendBatch $port [list $command]] 0]
}
