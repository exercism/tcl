# Instructions

You are helping maintain an Exercism-style catalog of programming language tracks.
Each track has a slug, a display name, and an exercise count, and you need to generate, transform, filter, and combine track lists using Tcl's list iteration commands.

You have five tasks to implement.

## 1. Generate a sequence of track IDs

Define the `generateTrackIds` procedure that takes an integer `count` and returns a list of 1-based integer IDs from `1` through `count`.
If `count` is `0` or negative, return an empty list `{}`.

```tcl
generateTrackIds 5
# => 1 2 3 4 5

generateTrackIds 0
# =>
```

## 2. Format track titles

Define the `formatTrackTitles` procedure that takes a list of lowercase track slugs (`tracks`) and returns a new list with each slug converted to title case.

```tcl
formatTrackTitles {tcl python elixir rust}
# => Tcl Python Elixir Rust
```

## 3. Filter active tracks

Define the `filterActiveTracks` procedure that takes a list of track slugs (`tracks`), a parallel list of exercise counts (`counts`), and a minimum threshold (`minExercises`).
Return a list containing only the tracks whose corresponding exercise count is at least `minExercises`.

```tcl
filterActiveTracks {tcl python elixir rust} {85 140 120 95} 100
# => python elixir
```

## 4. Summarize track pairs

Define the `summarizeTrackPairs` procedure that takes a flat list of alternating track names and exercise counts (`pairs`).
Return a list of summary strings formatted as `"<track>: <count> exercises"`.

```tcl
summarizeTrackPairs {Tcl 85 Python 140}
# => {Tcl: 85 exercises} {Python: 140 exercises}
```

## 5. Pair tracks with ranks

Define the `pairTracksWithRanks` procedure that takes a list of track names (`tracks`) ordered from highest to lowest rank.
Return a list of strings formatted as `"#<rank> <track>"`, starting with rank `1`.

```tcl
pairTracksWithRanks {Tcl Elixir Python}
# => {#1 Tcl} {#2 Elixir} {#3 Python}
```
