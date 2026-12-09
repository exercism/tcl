# Instructions

You are building an automated ticket-dispenser system for a busy customer-service counter.
Each dispenser runs as a stateful Tcl coroutine that keeps track of the last ticket number issued.

## 1. Start a ticket-dispenser machine

Implement `createMachine` taking a command name `name`.
Create a coroutine named `name` (in the caller's context) whose counter starts at `0`, pauses immediately on creation, and responds to messages:

- `"report_state"`: yield the current counter without changing it.
- `"take_a_number"`: increment the counter by `1` and yield the new counter.
- `"who"`: yield the running coroutine's own command name via `info coroutine`.
- `"stop"`: return `"stopped"` so the coroutine finishes and deletes its command.
- Any other message: yield the current counter unchanged.

You can implement the coroutine's command using either a helper procedure or a lambda (`apply`).
Return `name`.

```tcl
createMachine "desk1"
# => desk1
desk1 "who"
# => ::desk1
```

## 2. Report state and dispense tickets

Implement two helper procedures that interact with a running machine coroutine:

- `reportState machine`: send `"report_state"` to `machine` and return the current counter.
- `takeNumber machine`: send `"take_a_number"` to `machine` and return the new ticket number.

```tcl
createMachine "desk1"
takeNumber "desk1"
# => 1
reportState "desk1"
# => 1
```

## 3. Stop the machine

Implement `stopMachine` taking `machine`.
Send `"stop"` to `machine` so the coroutine exits cleanly and its command is deleted, returning `"stopped"`.

## 4. Batch dispenser with `yieldto`

Implement `createBatchDispenser` taking a command name `name`.
Start a coroutine named `name` that uses `yieldto` so callers can pass zero or more integer ticket counts on each invocation.
Maintain a running total starting at `0`, add all passed counts to the total on each call, and yield the updated total.
Return `name`.

```tcl
createBatchDispenser "batch1"
batch1 2 3
# => 5
batch1
# => 5
```
