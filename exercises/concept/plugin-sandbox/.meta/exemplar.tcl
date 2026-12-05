proc evalSandboxed {script {commandLimit 0}} {
    set box [interp create -safe]
    try {
        if {$commandLimit > 0} {
            interp limit $box commands -value $commandLimit
        }
        return [interp eval $box $script]
    } finally {
        interp delete $box
    }
}

proc _sandboxConfigGet {configPairs key} {
    foreach {k v} $configPairs {
        if {$k eq $key} {
            return $v
        }
    }
    error "unknown config key: $key"
}

proc _sandboxEmit {varName msg} {
    upvar #0 $varName log
    lappend log $msg
}

proc runPluginWithApi {script configPairs} {
    set ::_sandboxEmitted [list]
    set box [interp create -safe]
    try {
        interp alias $box config_get {} _sandboxConfigGet $configPairs
        interp alias $box emit {} _sandboxEmit ::_sandboxEmitted
        set result [interp eval $box $script]
        return [list $result $::_sandboxEmitted]
    } finally {
        interp delete $box
        unset -nocomplain ::_sandboxEmitted
    }
}

proc runPluginWithPipe {script} {
    lassign [chan pipe] readEnd writeEnd
    set box [interp create -safe]
    try {
        interp transfer {} $writeEnd $box
        interp eval $box [list set out $writeEnd]
        try {
            interp eval $box $script
        } finally {
            interp delete $box
        }
        return [read -nonewline $readEnd]
    } finally {
        close $readEnd
    }
}
