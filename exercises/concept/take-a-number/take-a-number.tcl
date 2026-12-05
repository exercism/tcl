# Implement the procedures for Take-a-Number below.
#
# Practice building stateful coroutines and generators using `coroutine`,
# `yield`, `yieldto`, and `info coroutine`.

# 1. createMachine name
#    Start a coroutine named `name` that maintains a ticket counter starting at 0.
#    When resumed with:
#      - "report_state": yield the current counter without changing it.
#      - "take_a_number": increment the counter by 1 and yield the new number.
#      - "who": yield the running coroutine's name using `info coroutine`.
#      - "stop": return "stopped" to end the coroutine.
#      - any other message: yield the current counter unchanged.
#    Return `name`.
proc createMachine {name} {
    # create the coroutine in the caller's context and return name
}

# 2. reportState machine
#    Query the machine coroutine with "report_state" and return its result.
proc reportState {machine} {
    # resume machine with "report_state"
}

#    takeNumber machine
#    Send "take_a_number" to the machine coroutine and return the new ticket number.
proc takeNumber {machine} {
    # resume machine with "take_a_number"
}

# 3. stopMachine machine
#    Send "stop" to the machine coroutine so it terminates cleanly, and return
#    its final return value.
proc stopMachine {machine} {
    # resume machine with "stop"
}

# 4. createBatchDispenser name
#    Start a coroutine named `name` using `yieldto` so callers can pass zero
#    or more integer ticket counts on each call (e.g. `dispenser 2 3`).
#    Maintain a running total starting at 0, add all passed counts to the
#    total on each call, and return the updated total.
#    Return `name`.
proc createBatchDispenser {name} {
    # create a coroutine using yieldto return -level 0 to accept multiple args
}
