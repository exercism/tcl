# About Regular Expressions

Tcl ships with a fast, deterministic regular expression engine built on Henry Spencer's NFA/DFA hybrid library.
Unlike backtracking engines in many languages, Tcl's engine avoids catastrophic backtracking on complex patterns.

## Advanced Regular Expressions (ARE)

Tcl defaults to Advanced Regular Expressions (ARE), which extends POSIX Extended Regular Expressions with Perl-style conveniences:

- Character shorthands: `\d` (digit), `\D` (non-digit), `\w` (word character: letter, digit, or underscore), `\W` (non-word), `\s` (whitespace), `\S` (non-whitespace).
- Anchors: `^` and `$` (start and end of string, or line with `-line`), `\A` and `\Z` (always start and end of string), `\y` (word boundary), `\m` (start of word), `\M` (end of word).
- Quantifiers: `*`, `+`, `?`, `{m}`, `{m,}`, `{m,n}`, plus non-greedy variants `*?`, `+?`, `??`, `{m,n}?`.
- Groups: `(...)` (capturing) and `(?:...)` (non-capturing).
- Lookaheads: `(?=...)` (positive lookahead) and `(?!...)` (negative lookahead).

Note that Tcl's ARE engine supports lookaheads, not lookbehinds (`(?<=...)` raises a pattern compilation error).

```tcl
# Non-greedy quantifier stops at the first closing tag
puts [regexp -inline {<.*?>} "<b>one</b> <i>two</i>"]
# => <b>

# Word boundaries with \y
puts [regexp {\ylog\y} "error log entry"]
# => 1
puts [regexp {\ylog\y} "catalog entry"]
# => 0
```

## Bracing Patterns and `--`

Always brace `{...}` literal patterns.
Without braces, Tcl interprets `[0-9]` as command substitution and consumes backslashes like `\d` before `regexp` or `regsub` runs.

```tcl
# Braced: Tcl passes \d+ directly to regexp
puts [regexp {\d+} "id42"]
# => 1
```

If you need variable interpolation inside a pattern, use double quotes and escape regex backslashes, or build the pattern with `string cat`.
Always pass `--` before the pattern when the pattern starts with `-` or comes from a variable, so Tcl does not treat it as a switch.

```tcl
set flag "-v"
puts [regexp -- $flag "cmd -v"]
# => 1
```

## `regexp` Options

`regexp` supports several switches before `--`:

- `-nocase`: Match ASCII letters case-insensitively.
- `-all`: Count all non-overlapping matches (returns the count instead of `0`/`1`).
- `-inline`: Return a list of matched substrings instead of writing to variables.
- `-indices`: Store `{start end}` index pairs instead of matched substrings (works with both match variables and `-inline`).
- `-start offset`: Begin matching at character index `offset`.
- `-line`: Make `^` and `$` match around `\n` and prevent `.` and `[^...]` from matching `\n` (combines `-lineanchor` and `-linestop`).
- `-expanded`: Ignore unescaped whitespace and `#` comments inside the pattern (equivalent to embedding `(?x)`).

```tcl
# Count matches with -all
puts [regexp -all {\d+} "10, 20, 30"]
# => 3

# Extract {start end} index pairs with -indices
regexp -indices {(\d+)} "id=42" full num
puts $full
# => 3 4
puts $num
# => 3 4

# Case-insensitive matching
puts [regexp -nocase {error} "ERROR: timeout"]
# => 1
```

## Capture Groups and `-inline`

When using `-inline` with capture groups, each match appends the full match followed by every capture group in order.
If a capture group did not participate in a match, its slot in the returned list is an empty string `""`.

```tcl
set pairs [regexp -all -inline {(\w+)=(\d+)} "x=10 y=20"]
puts $pairs
# => x=10 x 10 y=20 y 20
```

To keep the returned list clean when you only need grouping for alternation or quantifiers, use non-capturing groups `(?:...)`.

```tcl
puts [regexp -all -inline {(?:http|https)://\S+} "visit https://tcl-lang.org or http://example.com"]
# => https://tcl-lang.org http://example.com
```

## `regsub` Signatures and `subSpec`

`regsub` has two forms depending on whether you pass a trailing `varName`:

```tcl
# Without varName: returns the modified string
set cleaned [regsub -all {\s+} "a   b   c" " "]
puts $cleaned
# => a b c

# With varName: stores the modified string in varName and returns the replacement count
set count [regsub -all {\d} "a1b2c3" "*" masked]
puts $count
# => 3
puts $masked
# => a*b*c*
```

Inside `subSpec`, `&` and `\0` expand to the full matched substring, and `\1` through `\9` expand to the corresponding capture groups.
Brace `subSpec` as `{...}` when it contains `&` or `\1` so Tcl does not consume the backslash before `regsub` sees it.

```tcl
puts [regsub {(\w+)@(\w+\.\w+)} "mail alice@example.com" {\1 [at] \2}]
# => mail alice [at] example.com
```

## Common Pitfalls

- Forgetting braces around `[abc]` or `\d+`: Tcl runs `[abc]` as a command or turns `\d` into `d`.
- Omitting `--` when a pattern starts with `-` or comes from a variable: `regexp {-foo} "-foo"` treats `-foo` as an unknown switch and raises an error.
- Mixing up the two `regsub` return values: passing a `varName` returns the replacement count, while omitting `varName` returns the updated string.
- Expecting `regexp -all -inline` with capture groups to return only the groups: it always includes the full match before each group's captures.
