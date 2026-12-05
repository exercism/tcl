namespace eval kitchen {
    namespace export toMilliliter fromMilliliter convert cupSize setCupSize namespaceName
    namespace ensemble create

    variable cupMl 240

    proc unitFactor {unit} {
        variable cupMl
        switch -- $unit {
            cup {return $cupMl}
            fluid_ounce {return 30}
            teaspoon {return 5}
            tablespoon {return 15}
            milliliter {return 1}
        }
    }

    proc toMilliliter {unit amount} {
        set factor [unitFactor $unit]
        return [expr {$amount * $factor}]
    }

    proc fromMilliliter {milliliters unit} {
        set factor [unitFactor $unit]
        return [expr {$milliliters / double($factor)}]
    }

    proc convert {amount fromUnit toUnit} {
        set ml [toMilliliter $fromUnit $amount]
        return [fromMilliliter $ml $toUnit]
    }

    proc cupSize {} {
        variable cupMl
        return $cupMl
    }

    proc setCupSize {ml} {
        variable cupMl
        set cupMl $ml
        return $cupMl
    }

    proc namespaceName {} {
        return [namespace current]
    }
}
