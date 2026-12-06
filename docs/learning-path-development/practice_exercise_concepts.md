# Practice Exercise Concept Mapping

This document maps each of the 140 practice exercises in the Tcl track to the concepts from the 39-concept syllabus that are **very relevant** to it, based on inspecting each exercise's `.meta/example.tcl` reference solution.

> [!NOTE]
> Per `LEARNING_PATH_ROADMAP.md`, `practices` arrays for concept exercises should only include practice exercises with `difficulty <= 6` (124 of the 140 exercises), keep array sizes under 10, and minimize duplication.
> All 140 exercises are listed below, split into `difficulty <= 6` (eligible) and `difficulty > 6` (above threshold, included for completeness).

## Eligible Practice Exercises (`difficulty <= 6`, 124 exercises)

### Difficulty 1

| Slug | Diff | Very Relevant Concepts | Rationale |
| :--- | :--- | :--- | :--- |
| `hello-world` | 1 | `basics` | Minimal `proc` definition returning a double-quoted string literal. |
| `leap` | 1 | `numbers`, `booleans` | Uses `expr` modulo arithmetic (`%`) combined with `&&` and `||` boolean operators. |
| `micro-blog` | 1 | `strings`, `procedures` | Uses `string range` for Unicode-safe slicing and a default argument (`{size 5}`). |
| `resistor-color` | 1 | `dictionaries`, `namespaces`, `error-handling` | Encapsulates a `dict` inside `namespace eval` and uses `try`/`on error` with `error`. |
| `rna-transcription` | 1 | `strings-and-lists` | Uses `string map` for direct character-to-character translation. |
| `two-fer` | 1 | `procedures`, `quoting-and-substitution` | Uses a default parameter (`{name "you"}`) and `$name` interpolation in double quotes. |

### Difficulty 2

| Slug | Diff | Very Relevant Concepts | Rationale |
| :--- | :--- | :--- | :--- |
| `all-your-base` | 2 | `numbers`, `error-handling`, `variable-scope`, `lists` | Performs base conversion via `expr`, validates inputs with `error`, and uses `upvar 1` + `linsert`. |
| `anagram` | 2 | `strings-and-lists`, `lists`, `string-comparison` | Normalizes words via `split`/`lsort`/`join` and compares strings with `ne`/`eq`. |
| `collatz-conjecture` | 2 | `numbers`, `uplevel-and-control-structures`, `error-handling` | Defines `tcl::mathfunc::even` with `expr` ternary `?:`, recurses via `tailcall`, and validates input with `error`. |
| `darts` | 2 | `numbers`, `conditionals` | Computes Euclidean distance with `expr {hypot($x, $y)}` and scores via multi-branch `if`/`else`. |
| `difference-of-squares` | 2 | `numbers`, `loops` | Accumulates sums and squares using `for` loops, `incr`, and `expr` exponentiation (`**`). |
| `gigasecond` | 2 | `time-and-dates`, `error-handling` | Parses, adds seconds to, and formats UTC timestamps with `clock scan`/`add`/`format` inside nested `try`/`on error`. |
| `hamming` | 2 | `strings`, `string-comparison`, `error-handling` | Compares character positions with `string length`, `string range`, and `ne`, raising `error` on mismatched lengths. |
| `house` | 2 | `namespaces`, `lists`, `strings-and-lists` | Uses `namespace eval`/`export`/`import`, nested `lindex` indexing, and `join` to assemble verses. |
| `isbn-verifier` | 2 | `regular-expressions`, `strings-and-lists`, `lists` | Strips hyphens with `string map`, validates format with `regexp`, and manipulates digits via `split`, `lindex`, and `lset`. |
| `isogram` | 2 | `regular-expressions`, `lists`, `strings` | Extracts letters via `regexp -all -inline` on `string tolower` output and checks uniqueness with `lsort -unique` and `llength`. |
| `line-up` | 2 | `string-formatting`, `conditionals`, `namespaces` | Uses `format` for message templating, `switch` for ordinal suffixes, and `namespace eval`/`export`/`import`. |
| `matching-brackets` | 2 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `arrays`, `lists` | Implements a `Stack` class with `oo::class` and instance `variable data`, alongside `array set` and list stack operations. |
| `nucleotide-count` | 2 | `dictionaries`, `error-handling`, `strings-and-lists` | Counts characters from `split` using `dict exists`/`dict incr` and raises `error` on invalid nucleotides. |
| `raindrops` | 2 | `list-iteration`, `variable-scope`, `numbers` | Uses multi-list `foreach` over divisors and sounds, `%` modulo checks, and `info exists` on the result variable. |
| `resistor-color-duo` | 2 | `lists`, `list-iteration`, `namespaces`, `procedures` | Looks up colors with `lsearch -exact`, transforms pairs via `lmap` inside `namespace eval`, and accepts variadic `args`. |
| `resistor-color-trio` | 2 | `lists`, `list-iteration`, `namespaces`, `numbers` | Uses `lsearch -exact`, `lindex`, multi-var `foreach`, `namespace eval`, and `expr` (`**`, `/`, `%`) for unit scaling. |
| `reverse-string` | 2 | `strings`, `uplevel-and-control-structures`, `procedures` | Uses `string range`, `string cat`, and `string index` with `tailcall` recursion and a default accumulator argument. |
| `roman-numerals` | 2 | `dictionaries`, `argument-expansion` | Builds a lookup table with `dict create {*}` and iterates in insertion order with `dict for`. |
| `rotational-cipher` | 2 | `list-iteration`, `lists`, `strings-and-lists` | Rotates the alphabet with `lrange`, builds a map via 4-list `foreach`, and applies `string map`. |
| `scrabble-score` | 2 | `glob-matching`, `conditionals`, `strings-and-lists` | Splits uppercased characters and scores them using `switch -glob` character classes. |
| `series` | 2 | `strings`, `error-handling` | Slices substrings with `string length` and `string range`, validating edge cases with `error`. |
| `space-age` | 2 | `quoting-and-substitution`, `dynamic-evaluation`, `dictionaries` | Iterates planets with `dict for` and dynamically defines `proc "on$planet"` using double-quoted body escaping (`\[`, `\$`). |
| `sublist` | 2 | `dictionaries`, `lists`, `namespaces` | Unpacks dictionary keys into local variables via `dict with` and compares slices using `llength` and `lindex` inside a namespace. |
| `sum-of-multiples` | 2 | `dictionaries`, `loops` | Deduplicates multiples using a dict as a set (`dict exists`/`dict set`) inside nested `foreach`/`while` loops with `continue`. |
| `triangle` | 2 | `lists`, `conditionals`, `namespaces` | Uses `lsort -real -unique`, `lassign`, `lindex`, and nested `switch -exact` inside `namespace eval`. |

### Difficulty 3

| Slug | Diff | Very Relevant Concepts | Rationale |
| :--- | :--- | :--- | :--- |
| `acronym` | 3 | `regular-expressions`, `list-iteration`, `strings-and-lists` | Extracts words with `regexp -all -inline`, maps initials via `lmap`, and joins with `join`. |
| `affine-cipher` | 3 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `regular-expressions`, `numbers` | Uses `oo::class` with `unexport`ed helper methods, `regsub`/`regexp`, and `tcl::mathfunc::gcd` with `tailcall`. |
| `armstrong-numbers` | 3 | `string-comparison`, `numbers`, `lists` | Validates integer input via `string is entier -strict`, computes `log10`/`ceil`/`**`, and unpacks `divmod` with `lassign`. |
| `atbash-cipher` | 3 | `namespaces`, `regular-expressions`, `strings-and-lists` | Exposes commands via `namespace ensemble create`, cleans/groups text with `regsub`/`regexp`, and translates with `string map`. |
| `bank-account` | 3 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `error-handling` | Uses `oo::class` with `constructor`, `variable`, `method`, `my`, and `error` validation checks. |
| `beer-song` | 3 | `namespaces`, `string-formatting`, `conditionals` | Uses `namespace eval`/`export`/`import`, `format` templates, `switch`, and ternary `?:`. |
| `bob` | 3 | `glob-matching`, `conditionals`, `strings` | Uses `string match` (including `-nocase`), `switch -glob`, and `string trimright`. |
| `bottle-song` | 3 | `namespaces`, `lists`, `strings` | Uses `namespace eval`/`variable`, `lindex`/`lrange`, and `string tolower`. |
| `clock` | 3 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `string-formatting` | Uses `oo::class`, `self`, `forward`, `export`, and `format "%02d:%02d"`. |
| `complex-numbers` | 3 | `tcloo-basics`, `numbers`, `variable-scope` | Uses `oo::class`, `expr` math (`hypot`, `exp`, `cos`, `sin`), custom `::tcl::mathfunc` procs, and `upvar 1`. |
| `diamond` | 3 | `string-formatting`, `substrings`, `list-iteration`, `strings-and-lists` | Uses `scan`/`format %c`, `string replace`, `lmap`, `lreverse`, and `join`. |
| `diffie-hellman` | 3 | `namespaces`, `numbers` | Uses `namespace eval` and `expr` modular exponentiation (`**`, `%`) plus `rand()`. |
| `dnd-character` | 3 | `namespaces`, `dictionaries`, `lambdas-and-apply`, `numbers` | Uses `namespace ensemble create`, `dict create`/`set`/`get`, `apply` lambda for dice rolls, and `rand()`/`floor()`. |
| `eliuds-eggs` | 3 | `numbers` | Uses bitwise `&` and `>>` operations in `expr` to count set bits. |
| `error-handling` | 3 | `error-handling`, `uplevel-and-control-structures` | Demonstrates `error`, `throw`, `catch`, `try`/`on`/`trap`, and `uplevel 1` script evaluation. |
| `etl` | 3 | `dictionaries`, `argument-expansion`, `error-handling` | Uses `dict create {*}`, `dict for`, `dict set`, and `try`/`on error`. |
| `flatten-array` | 3 | `argument-expansion`, `uplevel-and-control-structures`, `lists` | Uses `concat {*}$input` and `tailcall` recursion on nested lists. |
| `grains` | 3 | `namespaces`, `numbers`, `error-handling` | Uses `namespace ensemble create`, bitwise `<<` in `expr`, and `error` bounds checks. |
| `high-scores` | 3 | `tcloo-basics`, `lists`, `argument-expansion`, `procedures` | Uses `oo::class`, variadic `args`, `{*}$args`/`{*}$scores`, `lsort -integer -decreasing`, and `::tcl::mathfunc::max`. |
| `kindergarten-garden` | 3 | `list-iteration`, `strings-and-lists`, `regular-expressions`, `dictionaries` | Uses multi-list `lmap`, `split`, `regexp -all -inline`, and `dict get`. |
| `largest-series-product` | 3 | `numbers`, `argument-expansion`, `regular-expressions`, `error-handling` | Uses `::tcl::mathop::*` and `::tcl::mathfunc::max` with `{*}`, `regexp {\D}` validation, and `error`. |
| `luhn` | 3 | `regular-expressions`, `strings-and-lists`, `lists` | Uses `regsub -all`/`regexp`, `split`, `lreverse`, and nested `lindex`. |
| `markdown` | 3 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `regular-expressions` | Uses `oo::class` with `unexport` private methods and `regexp -expanded`/`regsub -all`. |
| `matrix` | 3 | `tcloo-basics`, `list-iteration`, `strings-and-lists` | Uses `oo::class`, nested `lmap` over `split`, and `lindex`. |
| `meetup` | 3 | `time-and-dates`, `error-handling`, `string-formatting` | Uses `clock scan`/`clock format` with `-locale C`, `try`/`on error`, and `format`. |
| `pangram` | 3 | `strings-and-lists`, `substrings`, `strings` | Uses `split`, `string tolower`, and `string first` to check alphabet coverage. |
| `perfect-numbers` | 3 | `numbers`, `namespaces`, `error-handling` | Uses `namespace eval`, `isqrt()` and modulo arithmetic in `expr`, and `error`. |
| `phone-number` | 3 | `regular-expressions`, `glob-matching`, `error-handling`, `conditionals` | Uses `regsub`/`regexp` capture groups, `string match`, `switch -glob`, and `error` checks. |
| `pig-latin` | 3 | `regular-expressions`, `glob-matching`, `strings-and-lists` | Uses `split`/`join`, `switch -glob -nocase`, and `regsub -nocase -expanded`. |
| `prime-factors` | 3 | `numbers`, `lists` | Uses `expr` (`**`, `%`, `/`) factorization and `lappend`. |
| `protein-translation` | 3 | `dictionaries`, `namespaces`, `strings` | Uses `namespace eval`, `dict exists`/`dict get` lookup table, and `string range`. |
| `proverb` | 3 | `lists` | Uses `llength`, `lrange`, `lassign`, `lindex`, and `lappend`. |
| `queen-attack` | 3 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `error-handling` | Uses `oo::class`, `info object isa`/`info object methods` introspection, and `error` validation. |
| `robot-name` | 3 | `tcloo-inheritance-and-mixins`, `tcloo-state-and-encapsulation`, `variable-scope`, `string-formatting` | Uses `superclass oo::class`, `next`, `self mixin`, `unexport`, `forward`, `upvar 1`, and `format`. |
| `sieve` | 3 | `lists`, `numbers` | Uses `lrepeat`, `lindex`, `lset`, `lappend`, and `sqrt()`. |
| `simple-cipher` | 3 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `substrings`, `dynamic-evaluation` | Uses `oo::class`, `my variable`, `forward`, `string first`, `rand()`, and quoted `expr` operator substitution. |
| `spiral-matrix` | 3 | `coroutines`, `lists` | Uses `coroutine`, `yield`, `info coroutine`, `lrepeat`, and `lset`/`lindex`. |
| `square-root` | 3 | `numbers` | Uses `expr` (`**`, `floor`, `log`, `/`) for binary numeral square root calculation. |
| `strain` | 3 | `uplevel-and-control-structures`, `variable-scope`, `procedures` | Uses `uplevel 1`, `tailcall`, `upvar 1`, and a default parameter `{keep true}`. |
| `twelve-days` | 3 | `lists`, `strings-and-lists`, `string-formatting` | Uses `lrange`, `lreverse`, `lset`, `lindex`, `join`, and `format` to assemble each verse and stanza. |
| `variable-length-quantity` | 3 | `numbers`, `string-formatting`, `list-iteration` | Uses bitwise shifts/masks (`<<`, `>>`, `&`, `|`, `0b...`), `format` for hex output, and `lmap`. |
| `word-count` | 3 | `regular-expressions`, `dictionaries`, `strings` | Uses `regexp -all -inline -expanded`, `dict incr`, and `string tolower`. |

### Difficulty 4

| Slug | Diff | Very Relevant Concepts | Rationale |
| :--- | :--- | :--- | :--- |
| `allergies` | 4 | `numbers`, `uplevel-and-control-structures`, `list-iteration` | Uses bitwise flag checks (`1 << $idx`, `&`) and a custom `filter` control structure with `upvar`/`uplevel`/`lmap`. |
| `binary-search` | 4 | `lists`, `numbers` | Uses `llength`, `lindex`, and `expr` midpoint arithmetic for binary search. |
| `circular-buffer` | 4 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `lists` | Implements `CircularBuffer` class with instance `variable`s, default args, and `lassign`/`lappend` queue operations. |
| `crypto-square` | 4 | `regular-expressions`, `list-iteration`, `strings-and-lists` | Uses `regsub -all`, `regexp -all -inline`, `lmap` transposition, and `join`. |
| `custom-set` | 4 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `dictionaries` | Implements `Set` class backed by a `dict` (`dict set`, `dict exists`, `dict keys`, `dict size`, `dict for`). |
| `dominoes` | 4 | `lists` | Heavy nested list manipulation (`lindex` with multiple indices, `lreplace`, `linsert`, `lreverse`, `ni`). |
| `food-chain` | 4 | `dictionaries`, `list-iteration`, `strings-and-lists` | Uses nested `dict` data (`dict keys`, `dict exists`, `dict get`), `lmap`, and `join`. |
| `grade-school` | 4 | `namespaces`, `dictionaries`, `error-handling` | Uses `namespace ensemble create`, `dict lappend`/`get`/`keys`, and `try ... on error`. |
| `linked-list` | 4 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `uplevel-and-control-structures` | Two-class `LinkedList`/`Node` design with `args` options and a custom `for` method using `upvar`/`uplevel`. |
| `nth-prime` | 4 | `coroutines`, `numbers` | Uses `coroutine`, `yield`, and `info coroutine` for prime generation, plus `expr {int(sqrt($n))}`. |
| `ocr-numbers` | 4 | `dictionaries`, `list-iteration`, `strings-and-lists` | Maps joined OCR patterns via `dict`, slicing rows with `lmap` and `join`. |
| `pascals-triangle` | 4 | `numbers`, `uplevel-and-control-structures`, `variable-scope` | Defines `tcl::mathfunc` functions using `tailcall` and `info level 0` for recursion. |
| `rational-numbers` | 4 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `numbers` | `Rational` class with `my variable` and custom `tcl::mathfunc` (`gcd`, `nthroot`) + `expr` math. |
| `run-length-encoding` | 4 | `regular-expressions`, `dynamic-evaluation`, `strings` | Uses `regsub -all` backreferences paired with `subst -novariables -nobackslashes` and `string length`/`repeat`. |
| `scale-generator` | 4 | `tcloo-basics`, `lists`, `dictionaries` | `Scale` class rotating note lists (`lsearch`, `lrange`, `concat`) and looking up interval steps in a `dict`. |
| `secret-handshake` | 4 | `lambdas-and-apply`, `numbers`, `lists` | Uses `apply` lambda for bitwise bitmask testing and `lreverse`/`lappend`. |
| `simple-linked-list` | 4 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `uplevel-and-control-structures` | `Node`/`SimpleLinkedList` classes with `[self]`/`[self class]` and a custom `foreach` method (`upvar`/`uplevel`). |
| `swift-scheduling` | 4 | `time-and-dates`, `conditionals`, `regular-expressions` | Heavy `clock scan`/`format`/`add` usage dispatched via `switch -regexp -matchvar`. |
| `transpose` | 4 | `list-iteration`, `argument-expansion`, `string-formatting` | Uses `lmap`, `{*}` expansion with `max`, and `format {%-*s}` for line padding. |
| `wordy` | 4 | `regular-expressions`, `strings-and-lists`, `dynamic-evaluation` | Parses questions with `regexp`/`regsub` and `string map`, then evaluates left-to-right via `subst` and `tcl::mathop`. |
| `yacht` | 4 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `dictionaries` | `Yacht` class using `forward`, `method unknown`, and `dict` frequency counts. |

### Difficulty 5

| Slug | Diff | Very Relevant Concepts | Rationale |
| :--- | :--- | :--- | :--- |
| `accumulate` | 5 | `uplevel-and-control-structures`, `variable-scope` | Implements a custom control structure using `upvar 1` and `uplevel 1`. |
| `bowling` | 5 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `error-handling` | Stateful `Bowling` class with private helper methods and `error` validation for frame/roll rules. |
| `change` | 5 | `lists`, `error-handling`, `numbers` | Dynamic programming using `lrepeat`, `lset`, `lindex`, `lassign`, `Inf` arithmetic, and `error` checks. |
| `flower-field` | 5 | `lists`, `list-iteration`, `strings-and-lists` | Splits rows into a 2D list via `lmap`/`split`, updates with `lset`, and rejoins with `join`. |
| `game-of-life` | 5 | `lists`, `conditionals` | 2D list indexing (`lindex $matrix $r+$dr $c+$dc`), `lrepeat`, `lset`, and `switch`. |
| `killer-sudoku-helper` | 5 | `variable-scope`, `dictionaries`, `lists` | Recursive self-call via `info level 0`, deduplicating combinations in a `dict` with `lsort`/`concat`/`ni`. |
| `knapsack` | 5 | `arrays`, `dictionaries`, `numbers` | Uses a 2D associative `array` (`maxVal($i,$w)`), `dict get` on items, and `expr {max(...)}`. |
| `list-ops` | 5 | `lambdas-and-apply`, `uplevel-and-control-structures`, `argument-expansion` | Implements higher-order list operations using `apply`, `uplevel 1`/`upvar 1`, and `{*}` expansion. |
| `minesweeper` | 5 | `lists`, `list-iteration`, `strings-and-lists` | Splits rows into a 2D list via `lmap`/`split`, updates with `lset`, and rejoins with `join`. |
| `parallel-letter-frequency` | 5 | `dictionaries`, `regular-expressions`, `strings-and-lists` | Uses `dict incr`, `regsub -all`, and `split`/`string tolower` (alongside `Thread`/`tsv`). |
| `poker` | 5 | `tcloo-basics`, `dictionaries`, `lists` | `Card`/`PokerHand` classes using `dict` groupings and stride-sorting (`lsort -index ... -stride 2`) on dicts. |
| `pythagorean-triplet` | 5 | `numbers`, `namespaces`, `lists` | Uses `tcl::mathfunc::gcd`, `sqrt`, `**`, and `expr` math inside `namespace eval`; unpacks triplets with `lassign`/`lappend`. |
| `relative-distance` | 5 | `dictionaries`, `lists` | Builds an adjacency `dict` (`dict create`/`exists`/`get`/`getdef`/`set`/`lappend`/`for`) and runs BFS with list queue operations. |
| `saddle-points` | 5 | `list-iteration`, `argument-expansion`, `lists` | Uses `lmap` to compute row maxima and extract columns, `{*}$row`/`{*}$col` with `max`/`min`, and 2D `lindex`. |
| `satellite` | 5 | `dictionaries`, `lists`, `error-handling` | Recursively builds a nested `dict` tree, slices/searches traversal lists (`lsearch`, `lrange`, `lsort -uniq`), and validates with `error`. |
| `split-second-stopwatch` | 5 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `time-and-dates`, `string-formatting` | `Stopwatch` `oo::class` with instance `variable`s, `clock seconds` elapsed tracking, and `format` `HH:MM:SS` output. |
| `state-of-tic-tac-toe` | 5 | `numbers`, `namespaces`, `variable-scope`, `error-handling` | Binary bitmask encoding (`0b...`, `<<`, `&`, `|`, `>>`), `namespace eval` `variable`s, `upvar 1`, and `error` checks. |
| `tournament` | 5 | `tcloo-basics`, `file-io`, `dictionaries`, `string-formatting` | `Tournament` `oo::class` reads records via `open`/`gets`/`close`, aggregates stats with `dict update`/`incr`/`with`, and formats tables. |
| `two-bucket` | 5 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `numbers` | `TwoBucket` and `Bucket` `oo::class`es with `variable`s and `self`/`my`, `tcl::mathfunc::gcd`, and `min`. |

### Difficulty 6

| Slug | Diff | Very Relevant Concepts | Rationale |
| :--- | :--- | :--- | :--- |
| `alphametics` | 6 | `uplevel-and-control-structures`, `dynamic-evaluation`, `dictionaries`, `regular-expressions` | Custom `any` control structure (`upvar`/`uplevel`), `string map` + unquoted `if $expression`, `dict` tables, and `regexp -all -inline`. |
| `baffling-birthdays` | 6 | `time-and-dates`, `numbers`, `dictionaries` | Uses `clock scan`/`format`/`seconds`, `rand()`/`int()` simulation, and `dict incr`/`get` collision detection. |
| `binary-search-tree` | 6 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `uplevel-and-control-structures` | Recursive `BinarySearchTree` `oo::class` using `[self class] new`, `variable` + `info exists`, and custom `map`/`foreach` (`upvar`/`uplevel`). |
| `forth` | 6 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `string-comparison`, `error-handling` | `Forth` and `Stack` `oo::class`es with `variable`s, `string is integer -strict` token classification, and `error` checks. |
| `grep` | 6 | `file-io`, `regular-expressions`, `procedures`, `namespaces` | Reads files via `open`/`gets`/`close`, matches lines with `regexp`, parses variadic `args` with `{*}$args`, inside `namespace eval`. |
| `intergalactic-transmission` | 6 | `string-formatting`, `strings-and-lists`, `lists` | Converts bytes/bits via `format %08b` and `format "0x%02x"`, `split`/`join`, and chunks lists via `lrange` and `{*}`. |
| `palindrome-products` | 6 | `namespaces`, `uplevel-and-control-structures`, `numbers` | Uses `namespace ensemble create`, a custom `foreachInRange` control structure (`upvar`/`uplevel`), and `**`/`sqrt` math. |
| `piecing-it-together` | 6 | `dictionaries`, `numbers`, `error-handling` | Queries/builds jigsaw property `dict`s (`exists`/`get`/`getdef`), solves constraints, and raises `error` on invalid data. |
| `prism` | 6 | `numbers`, `dictionaries`, `list-iteration` | Defines `tcl::mathfunc` trig/rounding helpers (`tan`, `cos`, `sin`, `atan`, `fmod`) and transforms `dict` inputs via `lmap`. |
| `rail-fence-cipher` | 6 | `coroutines`, `namespaces`, `regular-expressions` | Uses `coroutine` and `yield` for the zig-zag rail sequence, `namespace ensemble create`, and dynamic `regexp -inline`. |
| `robot-simulator` | 6 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `dictionaries` | `Robot` `oo::class` with default constructor arg, `unexport`ed helpers, and nested `dict`s for state transitions. |

---

## Above-Threshold Practice Exercises (`difficulty > 6`, 16 exercises)

Included for completeness; per `LEARNING_PATH_ROADMAP.md`, these are above the `difficulty <= 6` cutoff for `practices` arrays.

| Slug | Diff | Very Relevant Concepts | Rationale |
| :--- | :--- | :--- | :--- |
| `camicia` | 7 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `dictionaries` | `Camicia` `oo::class` with `variable`s, `tailcall` recursion, and `dict` state/loop tracking. |
| `connect` | 7 | `lists`, `list-iteration`, `namespaces` | Represents and transposes the hex grid with `lmap`, `lindex`, `lset`, and `lrange` inside `namespace eval`. |
| `dot-dsl` | 7 | `child-interpreters`, `tcloo-basics`, `regular-expressions` | Evaluates DOT input in `interp create -safe` using `interp share`, `interp alias` to a `Graph` `oo::class`, and `regexp`/`regsub`. |
| `rectangles` | 7 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `uplevel-and-control-structures`, `regular-expressions` | `Rectangles` and `Vertex` `oo::class`es with `unexport`, `vertexSubset` (`upvar`/`uplevel`), and `regexp` edge checks. |
| `rest-api` | 7 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `dictionaries` | `RestAPI` `oo::class` using `forward` delegation and nested `dict` updates (`update`, `incr`, `unset`, `lappend`). |
| `word-search` | 7 | `tcloo-basics`, `glob-matching`, `lambdas-and-apply`, `lists` | `WordSearch` `oo::class` filtering with `lsearch -glob -inline -all`, sorting with `lsort -command`, and 2D list indexing. |
| `zipper` | 7 | `tcloo-basics`, `tcloo-state-and-encapsulation` | `Zipper` `oo::class` maintaining `tree`, `focus`, and `parent` `variable`s, returning new instances with `self`. |
| `book-store` | 8 | `namespaces`, `lists`, `dictionaries` | `namespace eval` with `interp alias`, `dict` + `lsort -stride 2`, and sublist manipulation (`lrepeat`, `lreplace`, `{*}`). |
| `go-counting` | 8 | `tcloo-basics`, `lists`, `dictionaries` | `GoBoard`, `Queue`, and `Set` `oo::class`es using 2D list indexing and `dict`-backed sets/territories. |
| `paasio` | 8 | `virtual-channels`, `tcloo-basics`, `file-io`, `network-io` | `PlatformIO` `oo::class` wraps `::open` and `::socket` handles with `::chan push` channel transforms. |
| `pov` | 8 | `tcloo-basics`, `lists`, `dictionaries` | `Tree` `oo::class` using `self` and `my` to reparent nodes, manipulating paths via list commands and `dict`s. |
| `react` | 8 | `tcloo-inheritance-and-mixins`, `tcloo-state-and-encapsulation`, `lambdas-and-apply`, `tcloo-basics` | `superclass Cell`, `next`, and `unexport` across `InputCell`/`ComputeCell`, invoking callbacks with `apply`. |
| `say` | 8 | `namespaces`, `numbers`, `string-formatting` | Imports `tcl::mathfunc::int` and `tcl::mathop` into `namespace eval`, splits magnitudes, and formats with `format`. |
| `sgf-parsing` | 8 | `strings`, `conditionals`, `dictionaries`, `regular-expressions` | State-machine parser using `string index`/`range`, nested `switch -exact`, `regexp`, and `dict lappend`/`set`. |
| `hangman` | 9 | `network-io`, `event-loop`, `variable-scope`, `arrays` | TCP server via `socket -server` and `chan configure`, `chan event` and `vwait`, `global` state, and `$::env`. |
| `zebra-puzzle` | 9 | `tcloo-basics`, `tcloo-state-and-encapsulation`, `lists` | `ZebraPuzzle` `oo::class` storing house/attribute `variable`s and destructuring permutation lists with `lassign`. |

---

## Reverse Index by Concept (`difficulty <= 6` only)

Quick reference showing which eligible (`difficulty <= 6`) practice exercises are very relevant to each of the 39 concepts:

- **`basics`** (1): `hello-world`
- **`quoting-and-substitution`** (2): `two-fer`, `space-age`
- **`variables`** (0): *(none)*
- **`numbers`** (28): `leap`, `all-your-base`, `collatz-conjecture`, `darts`, `difference-of-squares`, `raindrops`, `resistor-color-trio`, `affine-cipher`, `armstrong-numbers`, `complex-numbers`, `diffie-hellman`, `dnd-character`, `eliuds-eggs`, `grains`, `largest-series-product`, `perfect-numbers`, `prime-factors`, `sieve`, `square-root`, `variable-length-quantity`, `allergies`, `binary-search`, `nth-prime`, `pascals-triangle`, `rational-numbers`, `secret-handshake`, `change`, `knapsack`, `pythagorean-triplet`, `state-of-tic-tac-toe`, `two-bucket`, `baffling-birthdays`, `palindrome-products`, `piecing-it-together`, `prism`
- **`booleans`** (1): `leap`
- **`strings`** (10): `micro-blog`, `hamming`, `isogram`, `reverse-string`, `series`, `bob`, `bottle-song`, `pangram`, `protein-translation`, `word-count`, `run-length-encoding`
- **`lists`** (29): `all-your-base`, `anagram`, `house`, `isbn-verifier`, `isogram`, `matching-brackets`, `resistor-color-duo`, `resistor-color-trio`, `rotational-cipher`, `sublist`, `triangle`, `armstrong-numbers`, `bottle-song`, `flatten-array`, `high-scores`, `luhn`, `prime-factors`, `proverb`, `sieve`, `spiral-matrix`, `twelve-days`, `binary-search`, `circular-buffer`, `dominoes`, `scale-generator`, `secret-handshake`, `change`, `flower-field`, `game-of-life`, `killer-sudoku-helper`, `minesweeper`, `poker`, `pythagorean-triplet`, `relative-distance`, `saddle-points`, `satellite`, `intergalactic-transmission`
- **`conditionals`** (7): `darts`, `line-up`, `scrabble-score`, `triangle`, `beer-song`, `bob`, `phone-number`, `swift-scheduling`, `game-of-life`
- **`loops`** (2): `difference-of-squares`, `sum-of-multiples`
- **`procedures`** (5): `micro-blog`, `two-fer`, `resistor-color-duo`, `reverse-string`, `high-scores`, `strain`, `grep`
- **`error-handling`** (18): `resistor-color`, `all-your-base`, `collatz-conjecture`, `gigasecond`, `hamming`, `nucleotide-count`, `series`, `bank-account`, `error-handling`, `etl`, `grains`, `largest-series-product`, `meetup`, `perfect-numbers`, `phone-number`, `queen-attack`, `grade-school`, `bowling`, `change`, `satellite`, `state-of-tic-tac-toe`, `forth`, `piecing-it-together`
- **`list-iteration`** (14): `raindrops`, `resistor-color-duo`, `resistor-color-trio`, `rotational-cipher`, `acronym`, `diamond`, `kindergarten-garden`, `matrix`, `variable-length-quantity`, `allergies`, `crypto-square`, `food-chain`, `ocr-numbers`, `transpose`, `flower-field`, `minesweeper`, `saddle-points`, `prism`
- **`argument-expansion`** (7): `roman-numerals`, `etl`, `flatten-array`, `high-scores`, `largest-series-product`, `transpose`, `list-ops`, `saddle-points`
- **`dictionaries`** (23): `resistor-color`, `nucleotide-count`, `roman-numerals`, `space-age`, `sublist`, `sum-of-multiples`, `dnd-character`, `etl`, `kindergarten-garden`, `protein-translation`, `word-count`, `custom-set`, `food-chain`, `grade-school`, `ocr-numbers`, `scale-generator`, `yacht`, `killer-sudoku-helper`, `knapsack`, `parallel-letter-frequency`, `poker`, `relative-distance`, `satellite`, `tournament`, `alphametics`, `baffling-birthdays`, `piecing-it-together`, `prism`, `robot-simulator`
- **`arrays`** (2): `matching-brackets`, `knapsack`
- **`lambdas-and-apply`** (3): `dnd-character`, `secret-handshake`, `list-ops`
- **`string-comparison`** (4): `anagram`, `hamming`, `armstrong-numbers`, `forth`
- **`substrings`** (3): `diamond`, `pangram`, `simple-cipher`
- **`strings-and-lists`** (21): `rna-transcription`, `anagram`, `house`, `isbn-verifier`, `nucleotide-count`, `rotational-cipher`, `scrabble-score`, `acronym`, `atbash-cipher`, `diamond`, `kindergarten-garden`, `luhn`, `matrix`, `pangram`, `pig-latin`, `twelve-days`, `crypto-square`, `food-chain`, `ocr-numbers`, `wordy`, `flower-field`, `minesweeper`, `parallel-letter-frequency`, `intergalactic-transmission`
- **`string-formatting`** (8): `line-up`, `beer-song`, `clock`, `diamond`, `meetup`, `robot-name`, `twelve-days`, `variable-length-quantity`, `transpose`, `split-second-stopwatch`, `tournament`, `intergalactic-transmission`
- **`time-and-dates`** (5): `gigasecond`, `meetup`, `swift-scheduling`, `split-second-stopwatch`, `baffling-birthdays`
- **`glob-matching`** (4): `scrabble-score`, `bob`, `phone-number`, `pig-latin`
- **`regular-expressions`** (16): `isbn-verifier`, `isogram`, `acronym`, `affine-cipher`, `atbash-cipher`, `kindergarten-garden`, `largest-series-product`, `luhn`, `markdown`, `phone-number`, `pig-latin`, `word-count`, `crypto-square`, `run-length-encoding`, `swift-scheduling`, `wordy`, `parallel-letter-frequency`, `alphametics`, `grep`, `rail-fence-cipher`
- **`variable-scope`** (8): `all-your-base`, `raindrops`, `complex-numbers`, `robot-name`, `strain`, `pascals-triangle`, `accumulate`, `killer-sudoku-helper`, `state-of-tic-tac-toe`
- **`uplevel-and-control-structures`** (12): `collatz-conjecture`, `reverse-string`, `error-handling`, `flatten-array`, `strain`, `allergies`, `linked-list`, `pascals-triangle`, `simple-linked-list`, `accumulate`, `list-ops`, `alphametics`, `binary-search-tree`, `palindrome-products`
- **`dynamic-evaluation`** (4): `space-age`, `simple-cipher`, `run-length-encoding`, `wordy`, `alphametics`
- **`namespaces`** (18): `resistor-color`, `house`, `line-up`, `resistor-color-duo`, `resistor-color-trio`, `sublist`, `triangle`, `atbash-cipher`, `beer-song`, `bottle-song`, `diffie-hellman`, `dnd-character`, `grains`, `perfect-numbers`, `protein-translation`, `grade-school`, `pythagorean-triplet`, `state-of-tic-tac-toe`, `grep`, `palindrome-products`, `rail-fence-cipher`
- **`tcloo-basics`** (23): `matching-brackets`, `affine-cipher`, `bank-account`, `clock`, `complex-numbers`, `high-scores`, `markdown`, `matrix`, `queen-attack`, `simple-cipher`, `circular-buffer`, `custom-set`, `linked-list`, `rational-numbers`, `scale-generator`, `simple-linked-list`, `yacht`, `bowling`, `poker`, `split-second-stopwatch`, `tournament`, `two-bucket`, `binary-search-tree`, `forth`, `robot-simulator`
- **`tcloo-state-and-encapsulation`** (17): `matching-brackets`, `affine-cipher`, `bank-account`, `clock`, `markdown`, `queen-attack`, `robot-name`, `simple-cipher`, `circular-buffer`, `custom-set`, `linked-list`, `rational-numbers`, `simple-linked-list`, `yacht`, `bowling`, `two-bucket`, `binary-search-tree`, `forth`, `robot-simulator`
- **`tcloo-inheritance-and-mixins`** (1): `robot-name`
- **`files-and-paths`** (0): *(none)*
- **`file-io`** (2): `tournament`, `grep`
- **`network-io`** (0): *(none at difficulty <= 6; `paasio` and `hangman` are difficulty 8-9)*
- **`virtual-channels`** (0): *(none at difficulty <= 6; `paasio` is difficulty 8)*
- **`external-processes`** (0): *(none)*
- **`event-loop`** (0): *(none at difficulty <= 6; `hangman` is difficulty 9)*
- **`coroutines`** (3): `spiral-matrix`, `nth-prime`, `rail-fence-cipher`
- **`async-coroutines`** (0): *(none)*
- **`child-interpreters`** (0): *(none at difficulty <= 6; `dot-dsl` is difficulty 7)*


## Disjoint Reverse Index (5 Most Relevant, No Duplication, Active `difficulty <= 6`)

Each eligible active (`difficulty <= 6`, non-deprecated) exercise appears at most once across all 39 concepts, selecting up to the 5 most relevant exercises per concept (117 unique exercises assigned across 31 concepts):

- **`basics`** (0): *(none)*
- **`quoting-and-substitution`** (2): `two-fer`, `space-age`
- **`variables`** (1): `bob`
- **`numbers`** (5): `eliuds-eggs`, `prime-factors`, `square-root`, `binary-search`, `pythagorean-triplet`
- **`booleans`** (1): `leap`
- **`strings`** (5): `isogram`, `series`, `bottle-song`, `protein-translation`, `word-count`
- **`lists`** (5): `proverb`, `sieve`, `dominoes`, `saddle-points`, `satellite`
- **`conditionals`** (4): `darts`, `line-up`, `triangle`, `game-of-life`
- **`loops`** (2): `difference-of-squares`, `sum-of-multiples`
- **`string-comparison`** (4): `anagram`, `hamming`, `armstrong-numbers`, `forth`
- **`procedures`** (5): `micro-blog`, `resistor-color-duo`, `reverse-string`, `high-scores`, `strain`
- **`list-iteration`** (5): `rotational-cipher`, `resistor-color-trio`, `acronym`, `kindergarten-garden`, `matrix`
- **`dictionaries`** (5): `nucleotide-count`, `sublist`, `poker`, `relative-distance`, `prism`
- **`error-handling`** (5): `error-handling`, `grade-school`, `bowling`, `change`, `piecing-it-together`
- **`substrings`** (3): `diamond`, `pangram`, `simple-cipher`
- **`strings-and-lists`** (4): `rna-transcription`, `food-chain`, `ocr-numbers`, `flower-field`
- **`string-formatting`** (4): `clock`, `twelve-days`, `variable-length-quantity`, `intergalactic-transmission`
- **`time-and-dates`** (5): `gigasecond`, `meetup`, `swift-scheduling`, `split-second-stopwatch`, `baffling-birthdays`
- **`variable-scope`** (5): `all-your-base`, `raindrops`, `complex-numbers`, `killer-sudoku-helper`, `state-of-tic-tac-toe`
- **`uplevel-and-control-structures`** (5): `collatz-conjecture`, `allergies`, `pascals-triangle`, `simple-linked-list`, `binary-search-tree`
- **`glob-matching`** (3): `scrabble-score`, `phone-number`, `pig-latin`
- **`regular-expressions`** (5): `isbn-verifier`, `atbash-cipher`, `luhn`, `crypto-square`, `parallel-letter-frequency`
- **`namespaces`** (5): `resistor-color`, `house`, `grains`, `perfect-numbers`, `palindrome-products`
- **`tcloo-basics`** (5): `affine-cipher`, `markdown`, `custom-set`, `rational-numbers`, `yacht`
- **`tcloo-state-and-encapsulation`** (5): `bank-account`, `queen-attack`, `circular-buffer`, `linked-list`, `robot-simulator`
- **`argument-expansion`** (5): `roman-numerals`, `etl`, `flatten-array`, `largest-series-product`, `transpose`
- **`arrays`** (2): `matching-brackets`, `knapsack`
- **`lambdas-and-apply`** (3): `dnd-character`, `secret-handshake`, `list-ops`
- **`dynamic-evaluation`** (3): `run-length-encoding`, `wordy`, `alphametics`
- **`files-and-paths`** (0): *(none)*
- **`file-io`** (2): `tournament`, `grep`
- **`event-loop`** (0): *(none)*
- **`coroutines`** (3): `spiral-matrix`, `nth-prime`, `rail-fence-cipher`
- **`tcloo-inheritance-and-mixins`** (1): `robot-name`
- **`network-io`** (0): *(none)*
- **`external-processes`** (0): *(none)*
- **`virtual-channels`** (0): *(none)*
- **`child-interpreters`** (0): *(none)*
- **`async-coroutines`** (0): *(none)*
