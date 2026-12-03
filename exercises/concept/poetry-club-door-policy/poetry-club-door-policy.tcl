# Implement the procedures for Poetry Club Door Policy below.
#
# Practice working with Tcl strings: indexing characters with `string index`
# (including `end`), trimming whitespace with `string trim`, converting case
# with `string totitle` / `string toupper` / `string tolower`, and concatenating
# strings with `string cat`.

# 1. frontDoorResponse line
#    Return the first character of the line.
proc frontDoorResponse {line} {
    # return the character at index 0
}

# 2. frontDoorPassword word
#    Capitalize the first character of word and lowercase the remaining
#    characters.
proc frontDoorPassword {word} {
    # convert word to title case (first character upper, rest lower)
}

# 3. backDoorResponse line
#    Trim leading and trailing whitespace from line, then return its last
#    character.
proc backDoorResponse {line} {
    # trim whitespace first, then index the final character with `end`
}

# 4. backDoorPassword word
#    Capitalize word as in frontDoorPassword and append ", please".
proc backDoorPassword {word} {
    # format the capitalized word and concatenate ", please"
}
