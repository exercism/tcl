# Instructions

In this exercise, you are helping an arcade run its weekly events using its score board.
You will format the board, hand out a Monday bonus, announce who is still playing, find a player who needs encouragement, and show off the leaders.

Each procedure below takes a score board dictionary, which maps player names to scores.

## 1. Format the score board

Implement `formatBoard`, which takes a `board` and returns a list of `"player: score"` strings in the board's insertion order.

```tcl
formatBoard {{The Best Ever} 1000000 Ada 2500}
# => {The Best Ever: 1000000} {Ada: 2500}
```

## 2. Apply a Monday bonus

Implement `applyMondayBonus`, which takes a `board` and returns a new board where every player's score is increased by `100`.

```tcl
applyMondayBonus {{The Best Ever} 1000000 Ada 2500}
# => {The Best Ever} 1000100 Ada 2600
```

## 3. List active players

Implement `activePlayers`, which takes a `board` and returns a list of the names of players whose score is not `0`, in insertion order.

```tcl
activePlayers {Ada 2500 Grace 0 Linus 100}
# => Ada Linus
```

## 4. Find the first player below a minimum

Implement `firstPlayerBelow`, which takes a `board` and a `minimum` score.
It returns the name of the first player, in insertion order, whose score is below `minimum`, or an empty string if there is no such player.

```tcl
firstPlayerBelow {Ada 2500 Grace 400 Linus 100} 500
# => Grace

firstPlayerBelow {Ada 2500 Grace 400} 100
# => ""
```

## 5. Keep the top players

Implement `topPlayers`, which takes a `board` and a `minimum` score.
It returns a new board containing only the players whose score is at least `minimum`.

```tcl
topPlayers {Ada 2500 Grace 400 Linus 100} 400
# => Ada 2500 Grace 400
```
