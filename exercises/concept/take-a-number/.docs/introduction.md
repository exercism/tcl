# Introduction

## Coroutines

A **coroutine** in Tcl is a command with its own suspended call stack.
Unlike a regular procedure that starts fresh on every call, a coroutine pauses at `yield`, returns a value to its caller, and later resumes right where it left off with its local variables intact.

### Creating and Resuming a Coroutine

Use `coroutine name cmd ?arg ...?` to create a coroutine and run `cmd` until its first `yield`:

```tcl
proc counterBody {start} {
    set n $start
    yield
    while {1} {
        yield $n
        incr n
    }
}

coroutine nextId counterBody 10
puts [nextId]
# => 10
puts [nextId]
# => 11
```

Notice two things in this example:

- `coroutine` creates a command named `nextId` and runs `counterBody 10` up to its initial `yield`, pausing immediately.
- Calling `nextId` resumes `counterBody`, enters the loop to `yield $n`, and on subsequent calls increments `n` and yields the next value.

When the coroutine's body returns normally (or raises an uncaught error), the coroutine finishes and its command is automatically deleted.
To stop a coroutine early, delete its command with `rename nextId ""`.

### Two-Way Communication with `yield`

`yield ?value?` sends `value` back to the caller and evaluates to the argument passed when the coroutine is resumed:

```tcl
proc accumulatorBody {} {
    set total 0
    set delta [yield $total]
    while {1} {
        incr total $delta
        set delta [yield $total]
    }
}

coroutine acc accumulatorBody
puts [acc 5]
# => 5
puts [acc 3]
# => 8
```

If you resume a coroutine with no argument, `yield` evaluates to `""`.

### `yieldto` and `info coroutine`

- `info coroutine` returns the fully-qualified name of the currently running coroutine, or `""` if called outside any coroutine.
- `yieldto cmd ?arg ...?` suspends the coroutine like `yield`, but instead of returning a value to the caller, it tail-calls `cmd` in the caller's context.
  When the coroutine is later resumed with one or more arguments, `yieldto` returns those arguments as a list.
