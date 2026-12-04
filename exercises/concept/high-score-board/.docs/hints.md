# Hints

## General

- Subcommands that read or return a new dictionary take the dictionary **value** (`$board`), while subcommands that modify a dictionary in place take the **variable name** (`board`, without `$`).
- See the [Tcl 9.0 `dict` manual][tcl-dict] and the [Dictionaries concept][concept-dicts] for details.

## 1. Create a new high score board

- Use `dict create` with `"The Best Ever"` and `1000000`.
- Remember that `proc` returns the result of its last command automatically.

## 2. Add players to the score board

- `dict set` takes a variable name (`board`, without `$`), a key, and a value.
- After mutating `board`, return `$board`.

## 3. Remove players from the score board

- `dict unset` takes a variable name (`board`, without `$`) and a key.
- It does nothing if the key is missing, so you do not need to check whether the player exists first.

## 4. Update a player's score

- `dict incr` takes a variable name (`board`, without `$`), a key, and an integer increment.
- If the key is not yet in the dictionary, `dict incr` initializes it to `0` before adding the increment.

## 5. Read a score and check if a player exists

- Use `dict getwithdefault` (or `dict getdef`) to return `0` when a key is missing.
- Use `dict exists` to check whether a key is present.

## 6. List players and scores

- `dict keys` returns a list of keys, and `dict values` returns a list of values.
- Both take the dictionary value (`$board`).

## 7. Apply a Monday bonus

- Use `dict map` with a two-variable iteration header such as `{player score}` and `$board`.
- Inside the body, use `expr` to add `100` to `$score`.

## 8. Format the score board

- Start with an empty list (`set lines {}`), then use `dict for` to iterate over `$board`.
- Inside the loop body, use `lappend` to append `"$player: $score"` to `lines`, then return `$lines`.

## 9. Track best scores per game

- `dict set` accepts multiple keys before the value (such as `$game $player $score`) and creates missing intermediate dictionaries automatically.
- `dict getwithdefault` also accepts a key path before the fallback value (`$game $player 0`).

[tcl-dict]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/dict.html
[concept-dicts]: https://exercism.org/tracks/tcl/concepts/dictionaries
