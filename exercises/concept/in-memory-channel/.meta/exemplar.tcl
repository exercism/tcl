oo::class create MemChannelHandler {
    constructor {{initial ""}} {
        variable buf $initial
        variable pos 0
    }

    method initialize {chan mode} {
        return {initialize finalize watch read write seek}
    }

    method finalize {chan} {
        my destroy
    }

    method watch {chan events} {}

    method read {chan count} {
        variable buf
        variable pos
        set chunk [string range $buf $pos [expr {$pos + $count - 1}]]
        incr pos [string length $chunk]
        return $chunk
    }

    method write {chan data} {
        variable buf
        append buf $data
        return [string length $data]
    }

    method seek {chan offset base} {
        variable buf
        variable pos
        switch -exact -- $base {
            "start"   { set newPos $offset }
            "current" { set newPos [expr {$pos + $offset}] }
            "end"     { set newPos [expr {[string length $buf] + $offset}] }
        }
        if {$newPos < 0} {
            error "invalid seek offset"
        }
        set pos $newPos
        return $pos
    }
}

proc openMemoryChannel {{initial ""}} {
    return [chan create {read write} [MemChannelHandler new $initial]]
}

oo::class create UpperTransform {
    method initialize {chan mode} {
        return {initialize finalize write read}
    }

    method finalize {chan} {
        my destroy
    }

    method write {chan data} {
        return [string toupper $data]
    }

    method read {chan data} {
        return [string toupper $data]
    }
}

proc pushUppercase {channel} {
    chan push $channel [UpperTransform new]
    return $channel
}

proc popTransform {channel} {
    chan pop $channel
}
