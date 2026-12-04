# Instructions

In this exercise, you will build a simple calculator that signals structured errors for invalid operations and handles errors gracefully using `try`, `trap`, `on error`, and `finally`.
No `proc` skeletons are provided in `calculator-conundrum.tcl`, so define each procedure yourself using the exact procedure and parameter names given in each task.

You have three tasks.

## 1. Perform basic calculations and raise structured errors

Implement the `simpleOperation` procedure taking `operand1`, `operand2`, and `operation`:

- Support `"+"` (addition), `"*"` (multiplication), and `"/"` (integer division).
- If `operation` is the empty string `""`, raise an error with `-errorcode` `{CALCULATOR EMPTY_OPERATION}`.
- If `operation` is anything else, raise an error with `-errorcode` `{CALCULATOR UNSUPPORTED_OPERATION}`.
- Do not catch division by zero inside `simpleOperation`; Tcl's `expr` naturally raises `{ARITH DIVZERO}` for integer division by `0`.

```tcl
simpleOperation 16 51 "+"
# => 67

simpleOperation 10 2 "-"
# raises {CALCULATOR UNSUPPORTED_OPERATION}
```

## 2. Format and handle calculation errors

Implement the `calculate` procedure taking `operand1`, `operand2`, and `operation`.
Call `simpleOperation` inside a `try` block and handle outcomes as follows:

- On success, return `"$operand1 $operation $operand2 = $result"`.
- On `{ARITH DIVZERO}`, return `"Division by zero is not allowed."`.
- On `{CALCULATOR EMPTY_OPERATION}`, return `"Operation cannot be empty."`.
- On `{CALCULATOR UNSUPPORTED_OPERATION}`, return `"Unsupported operation: $operation."`.
- On any other error, return `"Calculation failed: $msg"` where `$msg` is the error message.

```tcl
calculate 16 51 "+"
# => 16 + 51 = 67

calculate 512 0 "/"
# => Division by zero is not allowed.
```

## 3. Run a calculation with guaranteed audit logging

Implement the `calculateWithAudit` procedure taking `operand1`, `operand2`, `operation`, and `auditProc`.
Call `simpleOperation` inside a `try` block and return its numeric result.
Use a `finally` block to invoke `$auditProc` with no arguments whether `simpleOperation` succeeds or raises an error (allowing any error to propagate to the caller).
In Tcl, writing `$auditProc` as a command invokes the procedure whose name is stored in `auditProc`.

```tcl
proc record_audit {} {
    # records that a calculation ran
}

calculateWithAudit 6 7 "*" record_audit
# => 42 (and record_audit was called)
```
