# Instructions

You are building a lightweight URI inspection and editing toolkit for an internal proxy service.
Rather than pulling in a full URL parser, the proxy locates delimiters by codepoint index and splices segments directly.

Implement six procedures to search, replace, remove, and insert URI fragments.

## 1. Locate the scheme separator

Implement `schemeSeparatorIndex`, which takes a `uri` string and returns the zero-based index of the `"://"` scheme separator, or `-1` if it is not present.

```tcl
schemeSeparatorIndex "https://example.com/api"
# => 5

schemeSeparatorIndex "/relative/path"
# => -1
```

## 2. Find a delimiter from a starting offset

Implement `findDelimiterFrom`, which takes `uri`, `delimiter`, and `startIndex`.
It returns the zero-based index of the first occurrence of `delimiter` in `uri` at or after `startIndex`, or `-1` if none is found.

```tcl
findDelimiterFrom "https://example.com/api/v1" "/" 8
# => 19

findDelimiterFrom "https://example.com/api/v1" "?" 0
# => -1
```

## 3. Find the last slash within a bound

Implement `lastSlashAtOrBefore`, which takes `uri` and `lastIndex` (which may be an integer or an `end`-relative index).
It returns the zero-based index of the last `"/"` in `uri` at or before `lastIndex`, or `-1` if no `"/"` appears within that bound.

```tcl
lastSlashAtOrBefore "https://example.com/api/v1" end
# => 23

lastSlashAtOrBefore "https://example.com/api/v1" 22
# => 19
```

## 4. Replace a span in a URI

Implement `replaceSpan`, which takes `uri`, `first`, `last`, and `replacement`.
It returns a new string with the inclusive range from `first` through `last` (including `end`-relative indices) replaced by `replacement`.

```tcl
replaceSpan "https://example.com/v1/users" 20 21 "v2"
# => https://example.com/v2/users
```

## 5. Remove a span from a URI

Implement `deleteSpan`, which takes `uri`, `first`, and `last`.
It returns a new string with the inclusive range from `first` through `last` removed.

```tcl
deleteSpan "https://example.com/v1/users?debug=1" 28 end
# => https://example.com/v1/users
```

## 6. Insert a fragment at an offset

Implement `insertAt`, which takes `uri`, `index`, and `fragment`.
It returns a new string with `fragment` inserted immediately before `index` (supporting `0` to prepend, `end` to append, and `end-N` or integer offsets).

```tcl
insertAt "example.com/api" 0 "https://"
# => https://example.com/api

insertAt "https://example.com/api" end "?v=2"
# => https://example.com/api?v=2
```
