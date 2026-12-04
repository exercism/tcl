# Implement the procedures for Tracks on Tracks on Tracks below.
#
# Practice Tcl list iteration: `lseq` for numeric sequences, `lmap` for
# transforming lists, `lfilter` for selecting elements, and multi-variable /
# multi-list `foreach`.

# 1. generateTrackIds count
#    Return a list of integer track IDs from 1 through count (or {} if count <= 0).
proc generateTrackIds {count} {
    # return {} when $count <= 0; otherwise generate 1..$count with `lseq`
}

# 2. formatTrackTitles tracks
#    Return a new list with each lowercase track slug converted to title case.
proc formatTrackTitles {tracks} {
    # transform each element of $tracks using `lmap` and `string totitle`
}

# 3. filterActiveTracks tracks counts minExercises
#    Given parallel lists of track slugs and exercise counts, return a list of
#    tracks whose exercise count is at least minExercises.
proc filterActiveTracks {tracks counts minExercises} {
    # iterate over $tracks and $counts in parallel using `lfilter`
}

# 4. summarizeTrackPairs pairs
#    Given a flat list of alternating track names and exercise counts, return a
#    list of strings formatted as "<track>: <count> exercises".
proc summarizeTrackPairs {pairs} {
    # unpack two elements per step using multi-variable `foreach`
}

# 5. pairTracksWithRanks tracks
#    Given a list of track names, return a list of "#<rank> <track>" strings
#    with 1-based ranks.
proc pairTracksWithRanks {tracks} {
    # generate 1-based ranks with `lseq` and combine with $tracks using `lmap`
}
