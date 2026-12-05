# Introduction

## Glob Matching

Glob matching tests whether an entire string fits a wildcard pattern.
In Tcl, `string match` is the primary command for glob matching, offering a fast and readable alternative to regular expressions for simple wildcard checks.

### Pattern Syntax

A glob pattern combines literal characters with four special constructs:

- `*` matches zero or more of any character.
- `?` matches any single character.
- `[chars]` matches any single character listed inside the brackets, including ranges such as `[a-z]` or `[0-9]`.
- `\x` matches the literal character `x`, removing any special meaning from `*`, `?`, `[`, `]`, or `\`.

Unlike substring searches, glob patterns are anchored to the whole string.
The pattern `log` matches only `"log"`, while `*log*` matches any string containing `"log"`.

### Matching Strings with `string match`

`string match ?-nocase? pattern string` returns `1` if `string` matches `pattern` and `0` otherwise.

Always brace `{...}` literal glob patterns so Tcl does not treat `[...]` as command substitution or consume `\` before `string match` sees the pattern:

```tcl
puts [string match {/api/*} "/api/v1/users"]
# => 1

puts [string match {v?.?} "v1.2"]
# => 1

puts [string match {v[123].*} "v2.0-rc1"]
# => 1

puts [string match {\*literal\*} "*literal*"]
# => 1
```

Pass `-nocase` before `pattern` to match ASCII letters case-insensitively:

```tcl
puts [string match -nocase {error:*} "Error: timeout"]
# => 1
```

Note that Tcl glob character classes do not support negation: `[!a]` matches `!` or `a`, not "any character except `a`".
