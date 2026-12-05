proc matchesRoute {pattern path} {
    return [string match $pattern $path]
}

proc matchesRouteCaseInsensitive {pattern path} {
    return [string match -nocase $pattern $path]
}

proc isVersionedApiPath {path} {
    return [string match {/api/v[0-9]/*} $path]
}

proc isWildcardRoute {route} {
    return [string match {*\**} $route]
}

proc isBracketedTag {tag} {
    return [string match {\[?*\]} $tag]
}
