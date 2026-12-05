proc expandTemplate {__template __bindings} {
    foreach {__k __v} $__bindings {
        set $__k $__v
    }
    return [subst -nocommands -nobackslashes $__template]
}

proc buildSetter {varName value} {
    return [list set $varName $value]
}

proc assignInCaller {varName value} {
    return [uplevel 1 [buildSetter $varName $value]]
}

proc invokeCallback {cmdPrefix args} {
    return [{*}$cmdPrefix {*}$args]
}

proc runAssignments {pairs} {
    set script ""
    foreach {k v} $pairs {
        append script [buildSetter $k $v] "\n"
    }
    if {$script ne ""} {
        uplevel 1 $script
    }
    return [expr {[llength $pairs] / 2}]
}
