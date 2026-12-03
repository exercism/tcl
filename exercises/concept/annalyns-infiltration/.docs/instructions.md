# Instructions

In this exercise, you will implement the quest logic for a new RPG game that a friend is developing.
The game's main character is Annalyn, a brave girl with a fierce and loyal pet dog.
Unfortunately, disaster strikes: her best friend was kidnapped while searching for berries in the forest.
Annalyn tracks the kidnappers -- a mighty knight and a cunning archer -- to a small camp.

Having found the kidnappers, Annalyn considers which of the following actions she can take, and she also double-checks raw field notes sent back by her scouts.

In Tasks 1 through 4, each boolean argument may be passed as any valid Tcl boolean literal (such as `true`, `false`, `1`, `0`, `yes`, `no`, `on`, or `off`).
Every procedure must return canonical `1` for true or `0` for false.

You have five tasks to implement.

## 1. Check if a fast attack can be made

Define the `canFastAttack` procedure that takes a boolean value `knightIsAwake` indicating whether the knight is awake.
A fast attack can be made if the knight is sleeping, as it takes time for him to get his armor on, leaving him vulnerable.
Return `1` if a fast attack can be made, or `0` otherwise.

```tcl
canFastAttack true
# => 0
```

## 2. Check if the group can be spied upon

Define the `canSpy` procedure that takes three boolean values indicating whether the knight, archer, and prisoner, respectively, are awake (`knightIsAwake`, `archerIsAwake`, and `prisonerIsAwake`).
The camp can be spied upon if at least one of them is awake -- otherwise, spying is a waste of time.
Return `1` if the group can be spied upon, or `0` otherwise.

```tcl
canSpy false true false
# => 1
```

## 3. Check if the prisoner can be signaled

Define the `canSignalPrisoner` procedure that takes two boolean values indicating whether the archer and the prisoner, respectively, are awake (`archerIsAwake` and `prisonerIsAwake`).
The prisoner can be signaled using bird sounds if the prisoner is awake and the archer is sleeping, because archers are trained in bird signaling and could intercept the message.
Return `1` if the prisoner can be signaled, or `0` otherwise.

```tcl
canSignalPrisoner false true
# => 1
```

## 4. Check if the prisoner can be freed

Define the `canFreePrisoner` procedure that takes four boolean values: `knightIsAwake`, `archerIsAwake`, `prisonerIsAwake`, and `petDogIsPresent` (whether Annalyn's pet dog is with her).
Annalyn can try sneaking into the camp to free the prisoner, which succeeds in one of two ways:

- If Annalyn has her pet dog with her, she can rescue the prisoner as long as the archer is sleeping.
  The knight is scared of the dog, and the archer will not have time to get ready before Annalyn and the prisoner escape.
- If Annalyn does not have her dog, she and the prisoner must be very sneaky!
  Annalyn can free the prisoner if the prisoner is awake and both the knight and archer are sleeping -- if the prisoner is sleeping, they will be startled by Annalyn's sudden appearance and wake up the knight and archer.

Return `1` if the prisoner can be freed, or `0` otherwise.

```tcl
canFreePrisoner false true false false
# => 0
```

## 5. Validate a scout report

Before acting on a written scout report, Annalyn checks that none of its four status entries are blank, smudged, or arbitrary numbers.
Define the `isValidReport` procedure that takes four raw string values (`knightIsAwake`, `archerIsAwake`, `prisonerIsAwake`, and `petDogIsPresent`) and returns `1` if **all four** values are non-empty Tcl boolean literals, or `0` otherwise.

```tcl
isValidReport true no 1 OFF
# => 1

isValidReport true maybe 1 off
# => 0

isValidReport true "" 1 off
# => 0
```
