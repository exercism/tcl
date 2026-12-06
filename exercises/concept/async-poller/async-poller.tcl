# Pause the currently running coroutine for ms milliseconds without blocking
# the event loop. Raise an error if called outside a coroutine.
proc asyncSleep {ms} {
    # Check [info coroutine], schedule it with after, and yield.
}

# Poll checkCmd (invoked with {*}) up to maxAttempts times, sleeping
# intervalMs milliseconds via asyncSleep between failed attempts.
# Return 1 if checkCmd returns true within maxAttempts, or 0 otherwise.
proc pollUntil {checkCmd intervalMs maxAttempts} {
    # Handle maxAttempts <= 0, loop attempts, and sleep only between failures.
}

# Asynchronously read one line from non-blocking channel ch inside a coroutine.
# Return {ok <line>} on success or {eof ""} at end-of-file.
# Raise an error if called outside a coroutine.
proc asyncGets {ch} {
    # Check [info coroutine], loop gets/eof, and await chan event readable.
}

# Run each command prefix in tasks concurrently in its own coroutine, wait via
# vwait until all complete, and return their results in the original order.
proc runAll {tasks} {
    # Handle empty tasks, spawn one coroutine per task, vwait until done,
    # and assemble results in index order.
}
