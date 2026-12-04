# Instructions

You are an avid bird watcher who keeps track of how many birds have visited your garden each day.
Usually you tally visits in a notebook, and at the end of each period you transcribe those daily counts into a Tcl list of integers.

You have five tasks to help analyze and maintain your bird count logs.

## 1. Calculate the total number of visiting birds

Define the `totalBirdCount` procedure that takes a list of daily bird counts (`birdsPerDay`) and returns the total number of birds counted so far.

```tcl
totalBirdCount {2 5 0 7 4 1 3 0 2 5 0 1 3 1}
# => 34
```

## 2. Calculate the number of visiting birds in a specific week

Define the `birdsInWeek` procedure that takes `birdsPerDay` and a 1-based `week` number (`1` is the first seven days, `2` is the second seven days, and so on).
Return the total number of birds counted during that seven-day week.
You may assume the log always contains enough days to cover the requested week.

```tcl
birdsInWeek {2 5 0 7 4 1 3 0 2 5 0 1 3 1} 2
# => 12
```

## 3. Fix a counting mistake

You realized that one shy bird was hiding in a corner of the garden and was missed by your tally.
It visited **every second day**, starting on the very first day (indices `0`, `2`, `4`, and so on).

Define the `fixBirdCountLog` procedure that takes `birdsPerDay`, increments the count on every second day by `1`, and returns the updated list.

```tcl
fixBirdCountLog {2 5 0 7 4 1}
# => 3 5 1 7 5 1
```

## 4. Find how many days it took to reach a target bird count

Define the `daysToTarget` procedure that takes `birdsPerDay` and an integer `target`, and returns how many days from the start of the log it took for the cumulative bird count to reach at least `target`.

- If `target` is `0` or negative, return `0`.
- If the cumulative count never reaches `target` by the end of the log, return `-1`.

```tcl
daysToTarget {2 5 0 7 4 1} 10
# => 4

daysToTarget {2 5 0 7 4 1} 30
# => -1
```

## 5. Sum bird counts on busy days before a camera outage

To automate your counts, you set up a motion-activated garden camera.
In its daily log:

- A **busy day** is a day with `5` or more birds.
- Quiet days (`0` to `4` birds) should be ignored.
- A value of `-1` means the camera battery died, ending valid data for the rest of the log.

Define the `busyDayTotal` procedure that takes `birdsPerDay` and returns the sum of bird counts on busy days prior to any `-1` outage.

```tcl
busyDayTotal {6 2 5 4 -1 8 9}
# => 11
```
