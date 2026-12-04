proc simpleOperation {operand1 operand2 operation} {
    switch -- $operation {
        "+" {
            return [expr {$operand1 + $operand2}]
        }
        "*" {
            return [expr {$operand1 * $operand2}]
        }
        "/" {
            return [expr {$operand1 / $operand2}]
        }
        "" {
            throw {CALCULATOR EMPTY_OPERATION} "operation cannot be empty"
        }
        default {
            throw {CALCULATOR UNSUPPORTED_OPERATION} "unsupported operation: $operation"
        }
    }
}

proc calculate {operand1 operand2 operation} {
    try {
        set result [simpleOperation $operand1 $operand2 $operation]
    } trap {ARITH DIVZERO} {} {
        return "Division by zero is not allowed."
    } trap {CALCULATOR EMPTY_OPERATION} {} {
        return "Operation cannot be empty."
    } trap {CALCULATOR UNSUPPORTED_OPERATION} {} {
        return "Unsupported operation: $operation."
    } on error {msg} {
        return "Calculation failed: $msg"
    }
    return "$operand1 $operation $operand2 = $result"
}

proc calculateWithAudit {operand1 operand2 operation auditProc} {
    try {
        return [simpleOperation $operand1 $operand2 $operation]
    } finally {
        $auditProc
    }
}
