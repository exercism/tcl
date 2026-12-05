# Implement the TclOO classes for Middleware Chain below.
#
# Practice inheritance with `superclass` and `next`, composable wrappers with
# `mixin`, cross-cutting interception with `filter`, and Tcl 9 `oo::abstract`
# and `oo::singleton`.

# 1. BaseService (oo::abstract) and EchoService (oo::class)
#    BaseService:
#      - constructor {name}: store name in an instance variable.
#      - method name {}: return the stored service name.
#      - method handle {payload}: raise an error "not implemented".
#    EchoService:
#      - superclass BaseService
#      - constructor {name}: delegate to BaseService's constructor via `next`.
#      - method handle {payload}: return "[my name]:$payload".
oo::abstract create BaseService {
    # declare variable, constructor, name, and handle
}

oo::class create EchoService {
    # inherit BaseService, call next in constructor, override handle
}

# 2. ValidateMixin (oo::class)
#    method handle {payload}:
#      - trim whitespace from payload.
#      - if empty, raise an error "empty payload".
#      - otherwise delegate to `next` with the trimmed payload.
oo::class create ValidateMixin {
    # implement handle {payload}
}

# 3. LogMixin (oo::class)
#    - method handle {payload}: call `next $payload`, record $payload in an
#      instance variable `log`, and return the result from `next`.
#    - method logs {}: return the list of recorded payloads (or empty list if none).
oo::class create LogMixin {
    # declare variable log, implement handle and logs
}

# 4. AuditedService (oo::class)
#    - superclass EchoService
#    - constructor {name}: initialize callCount to 0 and delegate to `next $name`.
#    - filter _audit: when [self target] is for method "handle", increment callCount;
#      always forward with `next {*}$args`.
#    - method handleCount {}: return callCount.
oo::class create AuditedService {
    # superclass EchoService, variable callCount, constructor, _audit filter, handleCount
}

# 5. ServiceRegistry (oo::singleton)
#    - constructor {}: initialize entries to an empty list.
#    - method register {serviceName}: append serviceName to entries.
#    - method services {}: return entries.
oo::singleton create ServiceRegistry {
    # declare variable entries, constructor, register, and services
}
