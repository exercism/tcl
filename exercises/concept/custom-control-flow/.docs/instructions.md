# Instructions

You are building a small toolkit of custom control-flow commands in Tcl.
Each procedure evaluates caller-supplied scripts in the caller's stack frame, handles return codes cleanly, or eliminates stack growth with `tailcall`.

## 1. Run a block with temporary state

Implement `with_temp_state {varName tempValue body}` to temporarily set `varName` in the caller's frame to `tempValue`, evaluate `body` in the caller's frame, and restore `varName` afterward:

- If `varName` existed before the call, restore its original value when `body` finishes.
- If `varName` did not exist before the call, unset it when `body` finishes.
- Always restore or unset `varName`, even if `body` raises an error or executes `return`, `break`, or `continue`.
- Return `body`'s result on normal completion, and propagate errors, `return`, `break`, and `continue` to the caller.

```tcl
set mode "prod"
with_temp_state mode "debug" {
    # $mode is "debug" here
}
# $mode is "prod" again
```

## 2. Retry a failing block

Implement `retry {maxAttempts body}` to evaluate `body` in the caller's frame up to `maxAttempts` times:

- If `maxAttempts` is less than `1`, raise an error with the message `"maxAttempts must be at least 1"`.
- If `body` completes normally, return its result immediately without further attempts.
- If `body` raises an error (`error`, `throw`, or `return -code error`), retry until an attempt succeeds or `maxAttempts` attempts have failed, then re-throw the last error (preserving its options such as `-errorcode`).
- If `body` executes `return`, `break`, or `continue`, propagate it immediately without retrying.

```tcl
set attempts 0
retry 3 {
    incr attempts
    if {$attempts < 2} {
        error "not ready"
    }
    set out "ready"
}
# => "ready" (after 2 attempts)
```

## 3. Implement a post-test `repeat_until` loop

Implement `repeat_until {body condition}` to evaluate `body` in the caller's frame at least once, repeating until `condition` (an expression) evaluates to true in the caller's frame:

- Evaluate `body` first, then check `condition` in the caller's frame.
- If `body` executes `break`, exit `repeat_until` cleanly without running further iterations.
- If `body` executes `continue`, skip the remainder of `body` for that iteration and proceed to check `condition`.
- If `body` raises an error or executes `return`, propagate it immediately to the caller.

```tcl
set count 0
repeat_until {
    incr count
} {$count >= 3}
# $count is now 3
```

## 4. Compute a tail-recursive sum with `tailcall`

Implement `sum_tail {n {acc 0}}` to compute `acc + 1 + 2 + ... + n` using `tailcall` so large values of `n` run in constant stack space:

- When `n <= 0`, return `acc`.
- Otherwise, tail-call `sum_tail` with `n - 1` and `acc + n`.

```tcl
sum_tail 10
# => 55
sum_tail 5000
# => 12502500
```
