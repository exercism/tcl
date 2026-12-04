# Instructions

In this exercise, you are implementing a high score board to keep track of players and their scores at an arcade.

Each procedure below takes or returns a score board dictionary.
Because Tcl dictionaries are values, procedures that modify a board update their local parameter and return the new board.

## 1. Create a new high score board

Implement `createScoreBoard`, which takes no arguments and returns a new dictionary containing an initial entry: `"The Best Ever"` with a score of `1000000`.

```tcl
createScoreBoard
# => {The Best Ever} 1000000
```

## 2. Add players to the score board

Implement `addPlayer`, which takes a `board`, a `player` name, and a `score`.
Add the player with that score (or overwrite their existing score) and return the updated board.

```tcl
set board [createScoreBoard]
addPlayer $board "Ada Lovelace" 2500
# => {The Best Ever} 1000000 {Ada Lovelace} 2500
```

## 3. Remove players from the score board

Implement `removePlayer`, which takes a `board` and a `player` name.
Remove the player from the board (doing nothing if the player is not on the board) and return the updated board.

```tcl
set board [addPlayer [createScoreBoard] "Ada" 2500]
removePlayer $board "The Best Ever"
# => Ada 2500
```

## 4. Update a player's score

Implement `updateScore`, which takes a `board`, a `player` name, and an integer number of `points` to add.
Increase the player's score by `points` (starting from `0` if the player is not yet on the board) and return the updated board.

```tcl
set board [addPlayer [createScoreBoard] "Ada" 2500]
updateScore $board "Ada" 500
# => {The Best Ever} 1000000 Ada 3000
```

## 5. Read a score and check if a player exists

Implement `getScore`, which takes a `board` and a `player` name, and returns the player's score or `0` if the player is not on the board.
Also implement `hasPlayer`, which takes a `board` and a `player` name, and returns `1` if the player is on the board or `0` otherwise.

```tcl
getScore [createScoreBoard] "Nobody"
# => 0

hasPlayer [createScoreBoard] "The Best Ever"
# => 1
```

## 6. List players and scores

Implement `listPlayers`, which takes a `board` and returns a list of all player names on the board in insertion order.
Also implement `listScores`, which takes a `board` and returns a list of all scores on the board in insertion order.

```tcl
set board [addPlayer [createScoreBoard] "Ada" 2500]
listPlayers $board
# => {The Best Ever} Ada

listScores $board
# => 1000000 2500
```

## 7. Apply a Monday bonus

Implement `applyMondayBonus`, which takes a `board` and returns a new board where every player's score is increased by `100`.

```tcl
set board [addPlayer [createScoreBoard] "Ada" 2500]
applyMondayBonus $board
# => {The Best Ever} 1000100 Ada 2600
```

## 8. Format the score board

Implement `formatBoard`, which takes a `board` and returns a list of `"player: score"` strings in the board's insertion order.

```tcl
set board [addPlayer [createScoreBoard] "Ada" 2500]
formatBoard $board
# => {The Best Ever: 1000000} {Ada: 2500}
```

## 9. Track best scores per game

Implement `recordBestScore`, which takes a `board`, a `game` name, a `player` name, and a `score`, stores the score in a nested dictionary under `game` and `player`, and returns the updated board.
Also implement `getBestScore`, which takes a `board`, a `game` name, and a `player` name, and returns the player's score for that game, or `0` if either the game or player is not present.

```tcl
set board [recordBestScore [dict create] "Tetris" "Ada" 9900]
getBestScore $board "Tetris" "Ada"
# => 9900

getBestScore $board "Galaga" "Ada"
# => 0
```
