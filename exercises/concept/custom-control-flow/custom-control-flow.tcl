# Temporarily set varName in the caller's frame to tempValue, evaluate body
# in the caller's frame, and restore varName afterward (or unset it if it
# did not exist beforehand), even on errors or non-local returns.
proc with_temp_state {varName tempValue body} {
    # Use upvar 1 to link varName, save its prior state if it exists,
    # run uplevel 1 $body inside catch, restore state, and propagate
    # non-zero return codes with dict incr opts -level and return -options.
}

# Evaluate body in the caller's frame up to maxAttempts times.
# Retry only on error (code 1); return immediately on success (code 0),
# and propagate return/break/continue immediately without retrying.
proc retry {maxAttempts body} {
    # Validate maxAttempts >= 1, then loop and catch uplevel 1 $body.
}

# Execute body in the caller's frame at least once, repeating until condition
# evaluates to true in the caller's frame. Handle break (exit loop) and
# continue (proceed to condition check), and propagate error/return.
proc repeat_until {body condition} {
    # Evaluate body in the caller's frame, handle loop/control codes,
    # and repeat until condition evaluates to true.
}

# Compute acc + 1 + 2 + ... + n using tailcall so large n does not overflow
# the call stack. Return acc when n <= 0.
proc sum_tail {n {acc 0}} {
    # Base case: n <= 0 returns acc.
    # Recursive step: tailcall sum_tail ...
}
