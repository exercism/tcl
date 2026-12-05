# Hints

## General

- Refer to the [Tcl `oo::define` manual page][define-man], [Tcl `next` manual page][next-man], [Tcl `oo::abstract` manual page][abstract-man], and [Tcl `oo::singleton` manual page][singleton-man].
- Remember that `next` advances to the next implementation in the method resolution order (filters, then mixins, then the class and its superclasses).

## 1. Abstract base and concrete service

- Use `oo::abstract create BaseService` so direct instantiation fails.
- In `EchoService`, declare `superclass BaseService` and call `next` in the constructor to initialize the parent's instance variable.

## 2. Validation mixin

- Use `string trim` to strip whitespace, raise `"empty payload"` with `error` when empty, and otherwise return the result of `next` with the trimmed value.

## 3. Logging mixin

- Mixin constructors do not run when attached to an existing object via `oo::objdefine`, so declare `variable log` at the class level and check `info exists log` in `logs` before returning it.
- Call `next` before appending to `log` so failed calls (such as validation errors) are not recorded.

## 4. Audited service with `filter`

- Inside `_audit {args}`, `lassign [self target] _ methodName` extracts the invoked method name.
- Forward the call with `next {*}$args` and register the filter with `filter _audit`.

## 5. Singleton service registry

- Declare `oo::singleton create ServiceRegistry` with a `variable` list initialized in `constructor`.

[define-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/define.html
[next-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/next.html
[abstract-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/abstract.html
[singleton-man]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/singleton.html
