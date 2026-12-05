# Instructions

You are building a lightweight route and tag matcher for an HTTP router.
Rather than compiling full regular expressions for every request, the router uses Tcl glob patterns to classify paths and tags.

Implement five procedures using `string match` and glob pattern syntax.

## 1. Match a path against a glob pattern

Implement `matchesRoute`, which takes `pattern` and `path`.
It returns `1` if `path` matches `pattern` using glob rules, or `0` otherwise.

```tcl
matchesRoute {/api/*} "/api/v1/users"
# => 1

matchesRoute {/users/?/profile} "/users/42/profile"
# => 0
```

## 2. Match a path case-insensitively

Implement `matchesRouteCaseInsensitive`, which takes `pattern` and `path`.
It returns `1` if `path` matches `pattern` ignoring ASCII letter case, or `0` otherwise.

```tcl
matchesRouteCaseInsensitive {/api/users/*} "/API/Users/42"
# => 1
```

## 3. Check for a versioned API path

Implement `isVersionedApiPath`, which takes `path`.
It returns `1` if `path` begins with `"/api/v"` followed by a single ASCII digit (`0` through `9`) and `"/"`, or `0` otherwise.

```tcl
isVersionedApiPath "/api/v1/users"
# => 1

isVersionedApiPath "/api/v10/users"
# => 0
```

## 4. Detect a wildcard route

Implement `isWildcardRoute`, which takes `route`.
It returns `1` if `route` contains a literal `"*"` character anywhere in the string, or `0` otherwise.

```tcl
isWildcardRoute "/static/*"
# => 1

isWildcardRoute "/users/42"
# => 0
```

## 5. Validate a bracketed tag

Implement `isBracketedTag`, which takes `tag`.
It returns `1` if `tag` starts with `"["`, ends with `"]"`, and contains at least one character between the brackets, or `0` otherwise.

```tcl
isBracketedTag {[beta]}
# => 1

isBracketedTag {[]}
# => 0
```
