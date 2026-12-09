# Instructions

You are building a composable middleware pipeline for services in TclOO.
Your pipeline will use an abstract base class, concrete subclasses, validation and logging mixins, a method-auditing filter, and a singleton service registry.

## 1. Abstract base and concrete service

Define two classes:

- `BaseService` using `oo::abstract`:
  - `constructor {name}`: store `name` in an instance variable.
  - `method name {}`: return the stored service name.
  - `method handle {payload}`: raise an error `"not implemented"`.
- `EchoService` using `oo::class`:
  - Inherit from `BaseService` with `superclass`.
  - `constructor {name}`: delegate to `BaseService`'s constructor via `next`.
  - `method handle {payload}`: return `"[my name]:$payload"`.

```tcl
set svc [EchoService new "echo"]
$svc handle "ping"
# => echo:ping
```

## 2. Validation mixin

Define `ValidateMixin` (`oo::class`) with `method handle {payload}`:

- Trim leading and trailing whitespace from `payload`.
- If the trimmed string is empty, raise an error `"empty payload"`.
- Otherwise, forward the trimmed payload down the chain with `next`.

## 3. Logging mixin

Define `LogMixin` (`oo::class`) with two methods:

- `method handle {payload}`: call `next` with `payload`, append `payload` to an instance variable `log`, and return the result from `next`.
- `method logs {}`: return the list of recorded payloads, or an empty list if none have been recorded yet (remember that a mixin attached to an existing object does not run its constructor).

## 4. Audited service with `filter`

Define `AuditedService` (`oo::class`) inheriting from `EchoService`:

- `constructor {name}`: initialize `callCount` to `0` and delegate to `next`.
- `filter _audit`: inspect `[self target]` and increment `callCount` whenever the target method is `"handle"`, then forward the call with `next {*}$args`.
- `method handleCount {}`: return `callCount`.

## 5. Singleton service registry

Define `ServiceRegistry` using `oo::singleton`:

- `constructor {}`: initialize an empty list of registered service names.
- `method register {serviceName}`: append `serviceName` to the list.
- `method services {}`: return the list of registered service names.
