# Implement the procedures for Route Matcher below.
#
# Practice matching route paths and tags with `string match` and glob patterns
# (`*`, `?`, `[chars]`, and backslash escaping).

# 1. matchesRoute pattern path
#    Return 1 if path matches the glob pattern, or 0 otherwise.
proc matchesRoute {pattern path} {
    # match path against pattern
}

# 2. matchesRouteCaseInsensitive pattern path
#    Return 1 if path matches pattern ignoring ASCII case, or 0 otherwise.
proc matchesRouteCaseInsensitive {pattern path} {
    # match path against pattern case-insensitively
}

# 3. isVersionedApiPath path
#    Return 1 if path starts with "/api/v" followed by a single digit (0-9)
#    and "/", or 0 otherwise.
proc isVersionedApiPath {path} {
    # brace the glob pattern using a digit character class and wildcard
}

# 4. isWildcardRoute route
#    Return 1 if route contains a literal "*" character anywhere, or 0 otherwise.
proc isWildcardRoute {route} {
    # escape the literal asterisk inside a braced glob pattern
}

# 5. isBracketedTag tag
#    Return 1 if tag starts with "[", ends with "]", and has at least one
#    character between the brackets, or 0 otherwise.
proc isBracketedTag {tag} {
    # escape the literal brackets and require at least one inner character
}
