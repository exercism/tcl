# Tcl Track Learning Path Roadmap

This document defines the proposed Concept Tree (concept map) and Concept Exercise roadmap for the Exercism Tcl track.
Its goal is to provide a meaningful concept map of ideas from simple to complex, forming a pathway toward fluency in Tcl.
It targets experienced developers learning Tcl, using Tcl 9.x as the first-class baseline and emphasizing Tcl's mental model early.
The structure follows a granular, single-responsibility DAG inspired by the Exercism Elixir track.

## Design Principles

- **Mental model first**: Introduce basic command syntax and procedures first, then immediately teach the Dodekalogue (quoting and substitution rules) and Tcl's variable/value model (with a full background on Everything Is a String in `docs/HISTORY.md`).
- **Granular concepts**: Each concept focuses on one cohesive mechanism or idiom rather than bundling unrelated features.
- **Tcl 9.x first-class**: Teach modern Tcl 9.0/9.1 features (`lseq`, `lfilter`, `const`, `dict getwithdefault`, `tcl::process`, UTF-8 defaults, `oo::singleton`, `oo::abstract`) directly.
- **Wide, parallel branching**: After the core trunk, learners can explore collections, text processing, metaprogramming, TclOO, I/O, and concurrency in parallel.
- **Reuse existing Exercism stories**: Prefer established Exercism concept exercise stories where they fit cleanly, and introduce new stories only for Tcl-specific mechanisms.

## Concept Tree Overview

```mermaid
flowchart TD
    basics["basics"] --> quoting["quoting-and-substitution"]
    quoting --> vars["variables"]
    vars --> numbers["numbers"]
    numbers --> booleans["booleans"]
    vars --> strings["strings"]
    vars --> lists["lists"]

    booleans --> conditionals["conditionals"]
    conditionals --> loops["loops"]
    lists --> loops
    conditionals --> procs["procedures"]
    procs --> errors["error-handling"]

    loops --> list_iter["list-iteration"]
    lists --> expansion["argument-expansion"]
    lists --> dicts["dictionaries"]
    dicts --> arrays["arrays"]
    dicts --> dict_iter["dictionary-iteration"]
    loops --> dict_iter
    procs --> lambdas["lambdas-and-apply"]
    list_iter --> lambdas

    strings --> str_cmp["string-comparison"]
    booleans --> str_cmp
    strings --> substrings["substrings"]
    strings --> str_lists["strings-and-lists"]
    lists --> str_lists
    strings --> formatting["string-formatting"]
    numbers --> formatting
    formatting --> time["time-and-dates"]
    str_cmp --> glob["glob-matching"]
    lists --> glob
    glob --> regex["regular-expressions"]

    procs --> scope["variable-scope"]
    scope --> uplevel["uplevel-and-control-structures"]
    errors --> uplevel
    expansion --> dynamic["dynamic-evaluation"]
    uplevel --> dynamic
    scope --> namespaces["namespaces"]

    namespaces --> oo_basics["tcloo-basics"]
    oo_basics --> oo_state["tcloo-state-and-encapsulation"]
    oo_state --> oo_inherit["tcloo-inheritance-and-mixins"]

    glob --> files["files-and-paths"]
    files --> file_io["file-io"]
    errors --> file_io
    file_io --> vchannels["virtual-channels"]
    oo_basics --> vchannels
    file_io --> processes["external-processes"]

    file_io --> event_loop["event-loop"]
    lambdas --> event_loop
    event_loop --> network_io["network-io"]
    procs --> coroutines["coroutines"]
    uplevel --> coroutines
    coroutines --> async_coro["async-coroutines"]
    event_loop --> async_coro
    namespaces --> interps["child-interpreters"]
    dynamic --> interps
```

## Branch 0: Core Trunk (Mental Model and Primitives)

This trunk establishes Tcl's syntax, evaluation model, and primitive data representations.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Command syntax (`command arg1 arg2`), `set`, `puts`, `proc`, `return`, and `#` comments.
- **Concept Exercise Idea**: *Lucian's Luscious Lasagna* (existing story: `lucians-luscious-lasagna`) — implement simple helper procedures for lasagna prep and baking times to get comfortable with `proc`, `set`, and `return`.

### `quoting-and-substitution` ✅

- **Prerequisites**: `basics`
- **Teaches**: The Dodekalogue (12 rules): word grouping, braces `{}` (no substitution), double quotes `""` (variable and command substitution), `$var`, `[cmd]`, and backslash escaping `\`.
- **Concept Exercise Idea**: *Template Escaper* (new story) — build strings and literal patterns where learners must choose intentionally between `{}` and `""` to control substitution.
- **Note**: `{*}` is mentioned in `about.md` for completeness under the Dodekalogue, but is not covered in `introduction.md` and will not be practiced in this exercise -- revisit whether to keep it here or defer it entirely to `argument-expansion`.

### `variables` ✅

- **Prerequisites**: `quoting-and-substitution`
- **Teaches**: Untyped variable bindings and value-based types, passing a value (`$var`) vs. passing a variable name (`var`), `set` (2-arg write and 1-arg read/indirection), `append`, `unset` (`-nocomplain`, `--`), and Tcl 9 `const`.
- **Concept Exercise Idea**: *Scratchpad* (new story) -- assemble and update text entries with `append`, look up dynamic bindings with 1-arg `set`, clear entries with `unset -nocomplain`, and protect fixed configuration with `const`.

### `numbers` ✅

- **Prerequisites**: `variables`
- **Teaches**: Arbitrary-precision integers, floating-point numbers, `expr` (and why bracing `{...}` around `expr` prevents double substitution and enables bytecode compilation), `incr`, and `tcl::mathfunc`.
- **Concept Exercise Idea**: *Freelancer Rates* (existing story: `freelancer-rates`) — compute daily rates, monthly discounts, and project budgets using braced `expr` and `incr`.

### `booleans` ✅

- **Prerequisites**: `numbers`
- **Teaches**: Boolean literals (`true`, `false`, `1`, `0`, `yes`, `no`), logical operators in `expr` (`&&`, `||`, `!`), and `string is boolean`.
- **Concept Exercise Idea**: *Annalyn's Infiltration* (existing story: `annalyns-infiltration`) — implement rescue-mission predicates using boolean operators and `string is boolean` validation.

### `strings` ✅

- **Prerequisites**: `variables`
- **Teaches**: Tcl 9 UTF-8 / Unicode codepoint model (`\uXXXX`, `\UXXXXXXXX`, codepoint indexing beyond the BMP), `string length`, `string index` and `string range` (including `end` and `end-N` index arithmetic), `string trim` (`trimleft`, `trimright`), case conversion (`string toupper`, `tolower`, `totitle`), and `string cat` (alongside `"$a$b"` and `append`).
- **Concept Exercise Idea**: *Poetry Club Door Policy* (existing story: `poetry-club-door-policy`) -- slice, trim, and transform lines of poetry using `string` subcommands.

## Branch 1: Control Flow and Procedures

This branch covers branching, looping, procedure signatures, structured error handling, and testing.

### `conditionals` ✅

- **Prerequisites**: `booleans`
- **Teaches**: `if`/`elseif`/`else`, `switch` (`-exact`, `-glob`, `-regexp`, `--`), and the ternary operator `?:` inside `expr`.
- **Concept Exercise Idea**: *Cars, Assemble!* (existing story: `cars-assemble`) — calculate production rates and classify speed bands using `if` and `switch --`.

### `loops` ✅

- **Prerequisites**: `conditionals`, `lists`
- **Teaches**: `while`, `for`, `foreach` (single-list iteration), `break`, and `continue`.
- **Concept Exercise Idea**: *Bird Watcher* (existing story: `bird-watcher`) -- track daily garden bird counts using `foreach`, `for`, and `while` loops with `break` and `continue`.

### `procedures` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: Default parameter values, variadic `args`, `info args`/`info default`, and early `return`.
- **Concept Exercise Idea**: *Lasagna Master* (existing story: `lasagna-master`) — implement recipe helpers with default arguments and variadic `args` for layer lists.

### `error-handling` ✅

- **Prerequisites**: `procedures`
- **Teaches**: `error`, `return -code error`, `try`/`on`/`trap`/`finally`, `catch`, `errorCode`, and `errorInfo`.
- **Concept Exercise Idea**: *Calculator Conundrum* (existing story: `calculator-conundrum`) — handle unsupported operations and division by zero using `try`/`trap`/`finally` and structured `-errorcode` values.

## Branch 2: Collections and Functional Tcl

This branch teaches Tcl's value-based collections and functional idioms.

### `lists` ✅

- **Prerequisites**: `variables`
- **Teaches**: `list`, `lindex`, `lrange`, `llength`, `lappend`, `linsert`, `lreplace`, `lset`, `lsort`, `lsearch`, `lreverse`, and `lassign`.
- **Concept Exercise Idea**: *Language List* (existing story: `language-list`) — create, append, index, and filter a list of programming languages using pure list commands and `lassign`.

### `list-iteration` ✅

- **Prerequisites**: `loops`
- **Teaches**: `foreach` (multi-variable and multi-list iteration), `lmap`, Tcl 9.1 `lfilter`, and Tcl 9 `lseq`.
- **Concept Exercise Idea**: *Tracks on Tracks on Tracks* (existing story: `tracks-on-tracks-on-tracks`) -- iterate, transform, filter, and generate track lists using multi-variable/multi-list `foreach`, `lmap`, `lfilter`, and `lseq`.

### `argument-expansion` ✅

- **Prerequisites**: `lists`
- **Teaches**: The `{*}` expansion operator, passing lists as individual arguments, and avoiding `eval` injection/shimmering bugs.
- **Concept Exercise Idea**: *Command Dispatcher* (new story) — forward dynamically assembled argument lists safely using `{*}`.

### `dictionaries` ✅

- **Prerequisites**: `lists`
- **Teaches**: `dict create`, `get`, `getwithdefault` (Tcl 9), `set`, `unset`, `incr`, `exists`, `keys`, `values`, and nested dictionaries.
- **Concept Exercise Idea**: *High Score Board* (existing story: `high-score-board`) -- manage player scores and updates using `dict incr` and `dict getwithdefault`.

### `dictionary-iteration` ✅

- **Prerequisites**: `loops`, `dictionaries`
- **Teaches**: `dict for`, `dict map` and `dict filter ... script`, including `continue` and `break` inside them.
- **Concept Exercise Idea**: *Bonus Board* (new story: `bonus-board`) -- format an arcade score board with `dict for`, apply a bonus to every score with `dict map`, skip and stop with `continue` and `break`, and keep the top players with `dict filter`.

### `arrays` ✅

- **Prerequisites**: `dictionaries`
- **Teaches**: Associative arrays (`array set`, `get`, `exists`, `names`), `$arr(key)`, `parray`, the global `env` array, and when to choose `array` (mutable, variable-backed) vs `dict` (pass-by-value).
- **Concept Exercise Idea**: *Inventory Management* (existing story: `inventory-management`) — tally warehouse stock in a mutable array and export sorted summaries via `array get`.

### `lambdas-and-apply` ✅

- **Prerequisites**: `procedures`, `list-iteration`
- **Teaches**: Anonymous functions with `apply`, passing lambdas to `lsort -command`, `lmap`, or `lfilter`, and `tcl::prefix`.
- **Concept Exercise Idea**: *Pipeline Filter* (new story) -- compose reusable filter and comparator lambdas using `apply`, `lmap`, and `lfilter`.

## Branch 3: Text, Binary, Formatting, and Time

This branch focuses on formatted text, binary protocols, dates and times, and pattern matching.

### `string-comparison` ✅

- **Prerequisites**: `strings`, `booleans`
- **Teaches**: `string equal` and `string compare` (`-nocase`, `-length`), string comparison operators in `expr` (`eq`, `ne`, `lt`, `gt`, `le`, `ge`), and `string is` character classes (`alpha`, `digit`, `alnum`, `wordchar`, `space`, `ascii`, `-strict`, `-failindex`).
- **Concept Exercise Idea**: *Identifier Validator* (new story) -- validate character classes, check prefixes, and compare normalized identifiers case-insensitively.

### `substrings` ✅

- **Prerequisites**: `strings`
- **Teaches**: Substring lookup (`string first`, `string last`), `string replace`, and Tcl 9 `string insert`.
- **Concept Exercise Idea**: *URI Inspector* (new story) -- locate delimiters with `string first` and `string last`, splice segments with `string replace`, and insert text at offsets with `string insert`.

### `strings-and-lists` ✅

- **Prerequisites**: `strings`, `lists`
- **Teaches**: `split` (including character-set behavior and `split $str ""`), `join`, and `string map` (`-nocase` and single-pass key-value list replacement).
- **Concept Exercise Idea**: *Log Line Sanitizer* (new story) -- split delimited text into lists, apply single-pass `string map` replacements, and `join` normalized output.

### `string-formatting` ✅

- **Prerequisites**: `strings`, `numbers`
- **Teaches**: `format` (`%s`, `%d`, `%0.2f`, positional specifiers), `scan`, `binary format`, and `binary scan`.
- **Concept Exercise Idea**: *Logs, Logs, Logs!* (existing story: `logs-logs-logs`, adapted for `format`/`scan`) — parse structured log records with `scan` and format normalized entries, plus compact binary log headers with `binary format`/`binary scan`.

### `time-and-dates` ✅

- **Prerequisites**: `string-formatting`
- **Teaches**: `clock seconds`, `clock milliseconds`, `clock format`, `clock scan`, `clock add`, and timezone handling.
- **Concept Exercise Idea**: *Booking Up for Beauty* (existing story: `booking-up-for-beauty`) — parse appointment timestamps, format confirmations, and compute date offsets using `clock`.

### `glob-matching` ✅

- **Prerequisites**: `string-comparison`, `lists`
- **Teaches**: Glob patterns (`*`, `?`, `[abc]`, `\`) in `string match`, `lsearch -glob`, `switch -glob`, and `glob`.
- **Concept Exercise Idea**: *Route Matcher* (new story) — match path and tag patterns efficiently using glob rules without reaching for regex.

### `regular-expressions` ✅

- **Prerequisites**: `glob-matching`
- **Teaches**: `regexp`, `regsub`, `-all`, `-inline`, capture groups, non-capturing groups, Advanced Regular Expressions (ARE), and `--`.
- **Concept Exercise Idea**: *Parsing Log Files* (existing story: `parsing-log-files`) — validate log prefixes, split lines, and redact tokens using `regexp -all -inline` and `regsub`.

## Branch 4: Scope, Namespaces, and Metaprogramming

This branch unlocks Tcl's signature stack-frame access, custom control structures, and modularization.

### `variable-scope` ✅

- **Prerequisites**: `procedures`
- **Teaches**: `global`, `variable`, `upvar` (call-by-reference), and interpreter introspection (`info level`, `info exists`, `info commands`, `info vars`).
- **Concept Exercise Idea**: *In-Place Mutator* (new story) — write helper commands like `lpop` or `dict-inc` that mutate a caller's variable via `upvar`.

### `uplevel-and-control-structures` ✅

- **Prerequisites**: `variable-scope`, `error-handling`
- **Teaches**: `uplevel`, building custom control structures (e.g., `with-resource`, custom loops), handling `break`/`continue`/`return` codes, and `tailcall`.
- **Concept Exercise Idea**: *Custom Control Flow* (new story) — implement a `retry` or `with_temp_state` block command using `uplevel` and `return -options`.

### `dynamic-evaluation` ✅

- **Prerequisites**: `argument-expansion`, `uplevel-and-control-structures`
- **Teaches**: `subst`, `eval`, using `list` as a safe command builder, and preventing double-substitution vulnerabilities.
- **Concept Exercise Idea**: *Safe Macro Expander* (new story) — evaluate user-supplied templates or callbacks safely with `subst -nocommands` and `list`.

### `namespaces` ✅

- **Prerequisites**: `variable-scope`
- **Teaches**: `namespace eval`, `namespace export`/`import`, `namespace ensemble`, `namespace path`, `namespace current`, and `variable`.
- **Concept Exercise Idea**: *Kitchen Calculator* (existing story: `kitchen-calculator`, adapted for namespace ensembles) — organize unit conversions inside a namespace and expose a subcommand API via `namespace ensemble`.

## Branch 5: Object-Oriented Tcl (TclOO)

This branch introduces Tcl's built-in object system.

### `tcloo-basics` ✅

- **Prerequisites**: `namespaces`
- **Teaches**: `oo::class create`, `constructor`, `destructor`, `method`, `my`, `self`, and `new`/`create`.
- **Concept Exercise Idea**: *Elon's Toys* (existing story: `elons-toys`) — model remote-controlled cars with constructors, methods, and battery/distance state.

### `tcloo-state-and-encapsulation` ✅

- **Prerequisites**: `tcloo-basics`
- **Teaches**: Instance variables (`variable`), exported vs unexported methods, `oo::define`, `oo::objdefine`, and `unknown` method dispatch.
- **Concept Exercise Idea**: *Need for Speed* (existing story: `need-for-speed`) — encapsulate car and race-track state and customize per-object behavior with `oo::objdefine`.

### `tcloo-inheritance-and-mixins` ✅

- **Prerequisites**: `tcloo-state-and-encapsulation`
- **Teaches**: `superclass`, `next`, `mixin`, `filter`, and Tcl 9 `oo::singleton` / `oo::abstract`.
- **Concept Exercise Idea**: *Middleware Chain* (new story) — compose logging and validation mixins over base service classes using `next`.

## Branch 6: I/O, Processes, and System

This branch covers filesystem operations, Tcl's channel abstraction, and subprocesses.

### `files-and-paths` ✅

- **Prerequisites**: `glob-matching`
- **Teaches**: `file` subcommands (`join`, `split`, `dirname`, `tail`, `exists`, `isdirectory`, `normalize`, `mkdir`, `delete`) and `glob`.
- **Concept Exercise Idea**: *Directory Indexer* (new story) — walk and normalize cross-platform file paths using `file join` and `glob`.

### `file-io` ✅

- **Prerequisites**: `files-and-paths`, `error-handling`
- **Teaches**: Tcl's channel abstraction (`stdin`, `stdout`, `stderr`, `open`, `close`), reading/writing (`gets`, `read`, `puts`, `eof`, `flush`), and `chan` (`configure`, `seek`, `tell`, `copy`, `-encoding`, `-translation`, Tcl 9 `-profile`).
- **Concept Exercise Idea**: *CSV Streamer* (new story) -- stream and transform line-oriented files with explicit encoding and `try`/`finally` cleanup.

### `network-io` ✅

- **Prerequisites**: `event-loop`
- **Teaches**: `socket` (client TCP connections and `-server` accept callbacks), `-myaddr`/`-myport`/`-async`, socket `chan configure` options (`-peername`, `-sockname`, `-buffering`, `-blocking`), `chan pending`/`chan copy` over sockets, and event-driven request/response handling.
- **Concept Exercise Idea**: *KV Store Server* (new story) -- build a local loopback TCP server supporting `GET`/`SET`/`DEL` commands over ephemeral ports.

### `virtual-channels` ✅

- **Prerequisites**: `file-io`, `tcloo-basics`
- **Teaches**: `chan create` (reflected channels with `initialize`, `read`, `write`, `finalize`) and `chan push` (stacked channel transforms).
- **Concept Exercise Idea**: *In-Memory Channel* (new story) — implement a reflected channel handler that behaves like a standard Tcl I/O channel for testing.

### `external-processes` ✅

- **Prerequisites**: `file-io`
- **Teaches**: `exec`, `open |...` command pipelines, CLI arguments (`argc`, `argv`, `argv0`), Tcl 9 `tcl::process`, exit status checking, and stderr handling.
- **Concept Exercise Idea**: *Pipeline Runner* (new story) — invoke external commands, capture stdout/stderr separately, and inspect exit codes cleanly.

## Branch 7: Concurrency, Event Loop, and Isolation

This branch covers Tcl's event-driven concurrency, coroutines, and interpreter sandboxing.

### `event-loop` ✅

- **Prerequisites**: `file-io`, `lambdas-and-apply`
- **Teaches**: `after` (milliseconds, `idle`, `cancel`), `vwait`, `chan event` (`readable`/`writable` on channels), and non-blocking I/O (`-blocking 0`, `chan blocked`).
- **Concept Exercise Idea**: *Debounced Timer* (new story) — schedule, cancel, and coordinate timed callbacks using `after` and `vwait`.

### `coroutines` ✅

- **Prerequisites**: `procedures`, `uplevel-and-control-structures`
- **Teaches**: `coroutine`, `yield`, `yieldto`, `info coroutine`, generators, and cooperative state machines.
- **Concept Exercise Idea**: *Take-a-Number* (existing story: `take-a-number`, adapted for coroutines) — build a stateful ticket-dispenser machine using `coroutine` and `yield`.

### `async-coroutines` ✅

- **Prerequisites**: `coroutines`, `event-loop`
- **Teaches**: Combining `coroutine` with `after` and `chan event` to write sequential-looking asynchronous I/O without callback pyramids.
- **Concept Exercise Idea**: *Async Poller* (new story) — pause and resume a coroutine across timed `after` events without blocking the event loop.

### `child-interpreters` ✅

- **Prerequisites**: `namespaces`, `dynamic-evaluation`
- **Teaches**: `interp create`, `interp eval`, `interp alias`, `interp share`/`transfer`, and `-safe` interpreters for sandboxing untrusted code.
- **Concept Exercise Idea**: *Plugin Sandbox* (new story) — execute untrusted expressions inside a `-safe` child interpreter with a controlled `interp alias` API.

## Potential future concepts

- threads
- sqlite / tdbc
- incrTcl
- Tk would be cool, but no

- `testing-with-tcltest`
    - **Prerequisites**: `error-handling`
    - **Teaches**: Writing tests with `tcltest::test`, `-body`, `-result`, `-returnCodes`, `-match`, and `-setup`/`-cleanup`.
    - **Concept Exercise Idea**: *Test Suite Author* (new story) — write a `tcltest` suite that verifies normal outputs, glob matches, and expected error codes for a given module.

- `packages-and-modules`
    - **Prerequisites**: `namespaces`
    - **Teaches**: `source`, `package provide`/`require`, `pkgIndex.tcl`, Tcl Modules (`.tm` and `tcl::tm::path`), and `auto_path`.
    - **Concept Exercise Idea**: *Plugin Loader* (new story) — structure a versioned Tcl Module (`.tm`) and resolve dependencies via `package require`.

## Cleanup Tasks

After all the concepts/exercises are complete:

- [x] compare the concepts with the tcl tutorial and other online sources to check for completeness
- [ ] review http://phaseit.net/claird/comp.lang.tcl/fmm.html and see what applies to these concepts
- [x] scan the practice exercises to determine which concepts they practice, and populate the practices array for the concept exercises
    - "practices" exercises should be difficulty 6 or less
    - keep the practices array size less than 10: only the most relevant should be there
    - try to keep the duplication to a minimum
- [x] review the instructions.append.md files to check if they have been superceded by concept documentation.
- [ ] update any docs that say the track does _not_ have a learning path
- [x] point the tcl tutorial page to the current one.

## Concept Exercise Icons

Of the 40 concept exercises in `config.json`, 19 reuse existing Exercism stories (18 match an icon name in [exercism/website-icons][website-icons] directly, and `lucians-luscious-lasagna` is an existing story).
The remaining 21 are newly invented concept exercises.

### Mapped reusable icons

These 5 custom concept exercises are mapped in `config.json` to existing icons from [exercism/website-icons][website-icons]:

- `bonus-board` -> `high-score` (arcade score board illustration)
- `log-line-sanitizer` -> `log-levels` (wooden logs with a bow saw, matching the Exercism "logs" pun)
- `custom-control-flow` -> `recursive-functions` (flowchart diamond with a looping arrow)
- `csv-streamer` -> `csv-builder` (document sheet with a green-columned table)
- `debounced-timer` -> `time` (person holding an alarm clock with motion marks)

### Loose matches (not mapped)

These 3 have partial visual overlap with an existing icon, so they were left unmapped (with a suggested dedicated icon scene in Exercism's flat, thick-outlined cartoon style on a pale blue circle if commissioning new artwork):

- `in-place-mutator` (`variable-scope`)
    - Loose existing match: `array-loops` (two boxes connected by bidirectional curved arrows, but lacks the blue circle background).
    - Suggested new scene: Two stacked horizontal tray frames (caller above, helper below), where a mechanical articulated arm reaches up from the lower tray with a wrench to swap two coloured blocks directly inside the upper tray's slots.
- `middleware-chain` (`tcloo-inheritance-and-mixins`)
    - Loose existing match: `doubly-linked-list` (four circles joined in a chain, representing a data structure rather than OO mixins/filters).
    - Suggested new scene: Three translucent coloured archway gates (bearing a check mark, a log sheet, and a magnifying glass) lined up in perspective ahead of a central gear-shaped service core, with a white message capsule passing sequentially through them.
- `plugin-sandbox` (`child-interpreters`)
    - Loose existing match: `secrets` (documents wrapped in a chain with a padlock, rather than a sandbox).
    - Suggested new scene: A wooden sandbox enclosed under a translucent blue protective dome: inside, a small wind-up robot assembles puzzle-piece plugins, while a guarded hatch in the dome passes a single approved token through and a tally counter sits on the rim.

### Exercises needing new icons

The remaining 13 newly invented concept exercises have no strong match in [exercism/website-icons][website-icons].
Each entry below includes a suggested scene description matching the Exercism house style (flat, thick-outlined cartoon illustration centered on a pale blue circle with 2 to 4 focal props):

- `template-escaper` (`quoting-and-substitution`) -- A white document sheet clamped in a wooden stencil frame: the top line is shielded inside bold purple curly braces `{ }` keeping a yellow `$` tag intact, while the bottom line sits inside red double quotes `" "` where the tag has popped into a filled blue badge.
- `scratchpad` (`variables`) -- A yellow spiral-bound notepad tilted in three-quarter view with a pinned purple `NOTE` badge at the top, a pencil appending a fresh ruled line in the middle, and a pink rubber eraser wiping away the bottom line.
- `identifier-validator` (`string-comparison`) -- A wooden clipboard holding stacked ID tag strips (`Aa`, `08`) examined under a round magnifying glass, with a green check badge beside the top strip and a red `✕` badge beside a rejected one.
- `uri-inspector` (`substrings`) -- A browser address bar divided into interlocking coloured puzzle segments (`https://` in blue, host in yellow, `/path` in green), with a magnifying glass over the `://` joint and red-handled scissors lifting out a middle piece.
- `route-matcher` (`glob-matching`) -- A railway-style signal junction in front of a browser window: incoming request envelopes pass a yellow junction sign marked with a bold wildcard asterisk `*` and branch cleanly onto green, blue, and coral tracks.
- `command-dispatcher` (`argument-expansion`) -- A smiling blue-screened robot at a dispatch desk untying a strapped cardboard bundle labelled `{*}`, sending three separate coloured parcel cubes along dotted arrows into individual slots.
- `pipeline-filter` (`lambdas-and-apply`) -- A horizontal funnel-and-chute machine bearing a purple **λ** badge: mixed geometric shapes enter on the left, unwanted shapes drop into a small reject bin underneath, and sorted gold circles roll out on the right.
- `safe-macro-expander` (`dynamic-evaluation`) -- A white form letter where a hand slots a blue name tile into a yellow `$` placeholder, while an adjacent red `[!]` command token sits safely trapped under a glass bell jar with a small green shield badge.
- `directory-indexer` (`files-and-paths`) -- An open filing drawer holding cascading yellow, cyan, and coral folders linked by a dotted tree line, with a small magnifying glass and index tab clipped to the front folder.
- `kv-store-server` (`network-io`) -- A compact dark-grey server rack with green status lights and cubbyholes holding coloured value blocks tagged with brass keys, linked back to its own front socket by a looped green network cable.
- `pipeline-runner` (`external-processes`) -- Flanged grey industrial pipes running left to right and splitting at a Y-junction into a green upper spout (emitting a clean white page) and a red lower valve (emitting a small warning spark), topped by a round status dial.
- `in-memory-channel` (`virtual-channels`) -- A green-and-gold RAM chip with a translucent blue tube passing straight through a clip-on purple filter ring: pale tiles enter the tube on the left and emerge transformed into bright yellow tiles on the right.
- `async-poller` (`async-coroutines`) -- A blue-screened robot calmly seated beside a small radar dish emitting cyan signal rings toward a server beacon, with a stopwatch and a circular pause/resume arrow floating above.

### Requesting new icons

To request a new exercise icon, open an issue in [exercism/website-icons][website-icons-issues] (see [exercism/website-icons#285][website-icons-285] for an example):

- Put the exercise name in the issue title.
- List the track (`Tcl`).
- Include the GitHub URL of the exercise instructions (`https://github.com/exercism/tcl/blob/main/exercises/concept/<slug>/.docs/instructions.md`).
- Include the suggested description of the icon scene.

[website-icons]: https://github.com/exercism/website-icons/tree/main/exercises
[website-icons-issues]: https://github.com/exercism/website-icons/issues
[website-icons-285]: https://github.com/exercism/website-icons/issues/285
