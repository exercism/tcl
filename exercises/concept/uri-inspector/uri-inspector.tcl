# Implement the procedures for URI Inspector below.
#
# Practice locating delimiters with `string first` and `string last`,
# splicing and removing segments with `string replace`, and inserting
# text at offsets with Tcl 9's `string insert`.

# 1. schemeSeparatorIndex uri
#    Return the zero-based index of "://" in uri, or -1 if it is not present.
proc schemeSeparatorIndex {uri} {
    # search forward for "://"
}

# 2. findDelimiterFrom uri delimiter startIndex
#    Return the zero-based index of delimiter in uri starting at startIndex,
#    or -1 if delimiter is not found at or after startIndex.
proc findDelimiterFrom {uri delimiter startIndex} {
    # search forward from startIndex
}

# 3. lastSlashAtOrBefore uri lastIndex
#    Return the zero-based index of the last "/" in uri at or before
#    lastIndex, or -1 if none exists within that bound.
proc lastSlashAtOrBefore {uri lastIndex} {
    # search backward up to lastIndex
}

# 4. replaceSpan uri first last replacement
#    Return a copy of uri with the inclusive range first..last replaced by
#    replacement.
proc replaceSpan {uri first last replacement} {
    # replace the inclusive range with replacement
}

# 5. deleteSpan uri first last
#    Return a copy of uri with the inclusive range first..last removed.
proc deleteSpan {uri first last} {
    # remove the inclusive range without supplying a replacement
}

# 6. insertAt uri index fragment
#    Return a copy of uri with fragment inserted immediately before index.
proc insertAt {uri index fragment} {
    # insert fragment before index (including 0, end, or end-N)
}
