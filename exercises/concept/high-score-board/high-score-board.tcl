# Implement the procedures for High Score Board below.
#
# Practice working with Tcl dictionaries: creating dictionaries (`dict create`),
# adding and updating entries (`dict set`, `dict unset`, `dict incr`), reading
# with defaults and checking keys (`dict getwithdefault`, `dict exists`),
# inspecting keys and values (`dict keys`, `dict values`), iterating and
# transforming (`dict for`, `dict map`), and nested dictionaries.

# 1. createScoreBoard
#    Return a dictionary with "The Best Ever" mapped to 1000000.
proc createScoreBoard {} {
    # create and return the initial score board dictionary
}

# 2. addPlayer board player score
#    Add player with score (or update their score) and return the updated board.
proc addPlayer {board player score} {
    # set player to score in board and return board
}

# 3. removePlayer board player
#    Remove player from board (no-op if absent) and return the updated board.
proc removePlayer {board player} {
    # unset player in board and return board
}

# 4. updateScore board player points
#    Increase player's score by points (starting from 0 if absent) and return
#    the updated board.
proc updateScore {board player points} {
    # increment player's score in board by points and return board
}

# 5. getScore board player
#    Return player's score, or 0 if player is not on the board.
proc getScore {board player} {
    # read player's score with a default of 0
}

#    hasPlayer board player
#    Return 1 if player is on the board, or 0 otherwise.
proc hasPlayer {board player} {
    # check whether player exists in board
}

# 6. listPlayers board
#    Return a list of all player names on the board.
proc listPlayers {board} {
    # return the keys of board
}

#    listScores board
#    Return a list of all scores on the board.
proc listScores {board} {
    # return the values of board
}

# 7. applyMondayBonus board
#    Return a new score board with 100 added to every player's score.
proc applyMondayBonus {board} {
    # map over board and add 100 to each score
}

# 8. formatBoard board
#    Return a list of "player: score" strings in insertion order.
proc formatBoard {board} {
    # iterate over board with dict for and append formatted strings to a list
}

# 9. recordBestScore board game player score
#    Record player's score under game in a nested dictionary and return the
#    updated board.
proc recordBestScore {board game player score} {
    # set the nested key path game -> player to score in board and return board
}

#    getBestScore board game player
#    Return player's score for game, or 0 if either game or player is absent.
proc getBestScore {board game player} {
    # read the nested key path game -> player with a default of 0
}
