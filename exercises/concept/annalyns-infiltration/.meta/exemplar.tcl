# Return 1 if a fast attack can be made (when the knight is sleeping).
proc canFastAttack {knightIsAwake} {
    expr {!$knightIsAwake}
}

# Return 1 if at least one person in the camp is awake.
proc canSpy {knightIsAwake archerIsAwake prisonerIsAwake} {
    expr {$knightIsAwake || $archerIsAwake || $prisonerIsAwake}
}

# Return 1 if the prisoner is awake and the archer is sleeping.
proc canSignalPrisoner {archerIsAwake prisonerIsAwake} {
    expr {!$archerIsAwake && $prisonerIsAwake}
}

# Return 1 if Annalyn can free the prisoner with or without her dog.
proc canFreePrisoner {knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent} {
    expr {
        ($petDogIsPresent && !$archerIsAwake) ||
        (!$petDogIsPresent && $prisonerIsAwake && !$knightIsAwake && !$archerIsAwake)
    }
}

# Return 1 if all four scout report entries are non-empty Tcl boolean literals.
proc isValidReport {knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent} {
    expr {
        [string is boolean -strict $knightIsAwake] &&
        [string is boolean -strict $archerIsAwake] &&
        [string is boolean -strict $prisonerIsAwake] &&
        [string is boolean -strict $petDogIsPresent]
    }
}
