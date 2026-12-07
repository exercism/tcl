# Implement the procedures for Bonus Board below.
#
# Practice iterating over a dictionary with `dict for` (including `continue`
# and `break`), building a new dictionary with `dict map`, and keeping only
# some pairs with `dict filter`.

# 1. formatBoard board
#    Return a list of "player: score" strings in the board's insertion order.
proc formatBoard {board} {
    # iterate over board with dict for and append formatted strings to a list
}

# 2. applyMondayBonus board
#    Return a new score board with 100 added to every player's score.
proc applyMondayBonus {board} {
    # map over board and add 100 to each score
}

# 3. activePlayers board
#    Return a list of the names of players whose score is not 0, in insertion
#    order.
proc activePlayers {board} {
    # iterate with dict for, skipping players with a score of 0
}

# 4. firstPlayerBelow board minimum
#    Return the name of the first player (in insertion order) whose score is
#    below minimum, or an empty string if there is no such player.
proc firstPlayerBelow {board minimum} {
    # iterate with dict for and stop as soon as a player is found
}

# 5. topPlayers board minimum
#    Return a new board containing only the players whose score is at least
#    minimum.
proc topPlayers {board minimum} {
    # keep only the matching pairs
}
