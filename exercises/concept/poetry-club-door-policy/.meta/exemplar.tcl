# Return the first character of the line.
proc frontDoorResponse {line} {
    string index $line 0
}

# Capitalize the first character and lowercase the rest of the word.
proc frontDoorPassword {word} {
    string totitle $word
}

# Trim surrounding whitespace and return the last character of the line.
proc backDoorResponse {line} {
    string index [string trim $line] end
}

# Format a polite password by capitalizing the word and appending ", please".
proc backDoorPassword {word} {
    string cat [frontDoorPassword $word] ", please"
}
