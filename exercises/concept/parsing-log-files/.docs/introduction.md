# Introduction

## Regular Expressions

Tcl includes a built-in regular expression engine powered by two core commands: `regexp` for matching and extracting text, and `regsub` for replacing text.
By default, both commands use Tcl's Advanced Regular Expressions (ARE) syntax, which supports modern shorthands like `\d`, `\w`, `\s`, non-capturing groups, and non-greedy quantifiers.

### Bracing Patterns and Using `--`

Always wrap literal regex patterns in braces `{...}` so Tcl passes backslashes (`\d`, `\s`), square brackets (`[0-9]`), and `$` directly to the regex engine without substituting them first.

```tcl
puts [regexp {^\d{4}-\d{2}-\d{2}$} "2026-04-15"]
# => 1
```

Both `regexp` and `regsub` accept option flags starting with `-`.
If your pattern starts with `-` or comes from a variable, pass `--` right before the pattern to mark the end of options.

```tcl
set pattern "-warn"
puts [regexp -- $pattern "-warn: disk almost full"]
# => 1
```

### Regular Expression Syntax

This concept is not meant to teach regular expressions in full, only how Tcl uses them.
As a quick reference, Tcl's ARE syntax uses the following building blocks:

- Anchors and boundaries: `^` matches the start of the string (or line with `-line`), `$` matches the end, and `\y` matches a word boundary.
- Character shorthands: `.` matches any character, `\d` a digit, `\w` a word character, `\s` whitespace, and `\S` non-whitespace.
- Quantifiers:
  - Greedy (match as much as possible): `*` (zero or more), `+` (one or more), `?` (zero or one), and `{n}` or `{m,n}` (exact or bounded count).
  - Non-greedy (match as little as possible): append `?` to any quantifier (`*?`, `+?`, `??`, `{m,n}?`).
- Character classes: `[...]` matches any one character in the set, while `[^...]` matches any character not in the set (such as `[^"]` meaning "a character that is not a double quote").
  Inside `[...]`, `-` defines a range when placed between two characters (such as `[0-9]` or `[a-z]`), so put `-` at the start or end (or escape it as `\-`) to match a literal hyphen.
- Escaping: precede regular expression metacharacters such as `[`, `]`, `.`, or `*` with `\` to match them literally.
- Alternation: use `|` to match one of several alternatives (often grouped with `(?:...)` or `(...)`).

For the complete syntax reference, see the [`re_syntax` manual page][re-syntax].

### Matching and Extracting with `regexp`

`regexp ?switches? pattern string ?matchVar? ?subMatchVar ...?` returns `1` if `pattern` matches anywhere in `string`, and `0` otherwise.

Parentheses `(...)` create capture groups.
When you pass variable names after `string`, `regexp` stores the entire match in the first variable and each capture group in the following variables.

```tcl
set line {[ERROR] Disk full}
regexp {^\[(\w+)\]\s+(.+)$} $line full level message
puts $level
# => ERROR
puts $message
# => Disk full
```

Use `(?:...)` for a non-capturing group when you need grouping or alternation without creating a capture variable.

```tcl
regexp {^(?:INFO|WARN|ERROR): (.+)$} "WARN: low memory" full msg
puts $msg
# => low memory
```

### Returning Matches as a List with `-inline` and `-all`

Pass `-inline` to make `regexp` return a list of matched strings instead of `1` or `0` (or an empty list if nothing matches).
Combine `-all` and `-inline` to collect every match in `string` into a single list.

```tcl
puts [regexp -all -inline {\d+} "ports 80, 443, and 8080"]
# => 80 443 8080
```

When a pattern has capture groups, `-inline` includes the full match followed by each captured group for every match.
Use `(?:...)` for groups you do not want included in the returned list.

```tcl
puts [regexp -all -inline {user=(\w+)} "user=alice user=bob"]
# => user=alice alice user=bob bob
```

### Replacing Text with `regsub`

`regsub ?switches? pattern string subSpec ?varName?` replaces matches of `pattern` in `string` with `subSpec`.
When you omit `varName`, `regsub` returns the modified string directly.

```tcl
puts [regsub {password=\S+} "user=alice password=secret" "password=***"]
# => user=alice password=***
```

By default, `regsub` replaces only the first match.
Pass `-all` to replace every match in `string`.

```tcl
puts [regsub -all {\s+} "one   two\tthree" ":"]
# => one:two:three
```

In `subSpec`, `&` (or `\0`) inserts the entire match, and `\1` through `\9` insert the corresponding capture groups.

```tcl
puts [regsub -all {(\w+)=(\w+)} "a=1 b=2" {\2->\1}]
# => 1->a 2->b
```

[re-syntax]: https://www.tcl-lang.org/man/tcl9.0/TclCmd/re_syntax.html
