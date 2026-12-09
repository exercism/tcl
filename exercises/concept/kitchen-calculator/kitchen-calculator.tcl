# Organize kitchen unit conversions inside the `kitchen` namespace and expose
# the public API as a namespace ensemble (`kitchen <subcommand> ...`).

namespace eval kitchen {
    # Export the public subcommands:
    # toMilliliter, fromMilliliter, convert, cupSize, setCupSize, namespaceName
    # and create the namespace ensemble.

    # Declare a namespace variable `cupMl` initialized to 240.

    # 1. toMilliliter unit amount
    #    Convert `amount` from `unit` (cup, fluid_ounce, teaspoon, tablespoon,
    #    or milliliter) to milliliters. Link to `cupMl` with `variable`.
    proc toMilliliter {unit amount} {
        # convert amount in unit to milliliters
    }

    # 2. fromMilliliter milliliters unit
    #    Convert `milliliters` to the target `unit` as a floating-point number.
    proc fromMilliliter {milliliters unit} {
        # convert milliliters to target unit
    }

    # 3. convert amount fromUnit toUnit
    #    Convert `amount` from `fromUnit` to `toUnit`.
    proc convert {amount fromUnit toUnit} {
        # convert fromUnit -> milliliters -> toUnit
    }

    # 4. cupSize / setCupSize ml
    #    Return or update the namespace variable `cupMl`.
    proc cupSize {} {
        # return current cupMl
    }

    proc setCupSize {ml} {
        # update cupMl to ml and return the new value
    }

    # 5. namespaceName
    #    Return the fully qualified name of the current namespace.
    proc namespaceName {} {
        # return the current namespace's fully qualified name
    }
}
