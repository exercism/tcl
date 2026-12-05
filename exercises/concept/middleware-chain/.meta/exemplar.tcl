oo::abstract create BaseService {
    variable serviceName

    constructor {name} {
        set serviceName $name
    }

    method name {} {
        return $serviceName
    }

    method handle {payload} {
        error "not implemented"
    }
}

oo::class create EchoService {
    superclass BaseService

    constructor {name} {
        next $name
    }

    method handle {payload} {
        return "[my name]:$payload"
    }
}

oo::class create ValidateMixin {
    method handle {payload} {
        set trimmed [string trim $payload]
        if {$trimmed eq ""} {
            error "empty payload"
        }
        return [next $trimmed]
    }
}

oo::class create LogMixin {
    variable log

    method handle {payload} {
        set result [next $payload]
        lappend log $payload
        return $result
    }

    method logs {} {
        if {[info exists log]} {
            return $log
        }
        return [list]
    }
}

oo::class create AuditedService {
    superclass EchoService
    variable callCount

    constructor {name} {
        set callCount 0
        next $name
    }

    method _audit {args} {
        lassign [self target] _ methodName
        if {$methodName eq "handle"} {
            incr callCount
        }
        return [next {*}$args]
    }

    method handleCount {} {
        return $callCount
    }

    filter _audit
}

oo::singleton create ServiceRegistry {
    variable entries

    constructor {} {
        set entries [list]
    }

    method register {serviceName} {
        lappend entries $serviceName
    }

    method services {} {
        return $entries
    }
}
