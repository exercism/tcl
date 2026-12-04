# Locate the "://" scheme separator in uri, or -1 if absent.
proc schemeSeparatorIndex {uri} {
    string first "://" $uri
}

# Locate delimiter in uri starting from startIndex, or -1 if absent.
proc findDelimiterFrom {uri delimiter startIndex} {
    string first $delimiter $uri $startIndex
}

# Locate the last "/" in uri at or before lastIndex, or -1 if absent.
proc lastSlashAtOrBefore {uri lastIndex} {
    string last "/" $uri $lastIndex
}

# Replace the inclusive range first..last in uri with replacement.
proc replaceSpan {uri first last replacement} {
    string replace $uri $first $last $replacement
}

# Remove the inclusive range first..last from uri.
proc deleteSpan {uri first last} {
    string replace $uri $first $last
}

# Insert fragment into uri immediately before index.
proc insertAt {uri index fragment} {
    string insert $uri $index $fragment
}
