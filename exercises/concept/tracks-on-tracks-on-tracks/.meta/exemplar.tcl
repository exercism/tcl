proc generateTrackIds {count} {
    if {$count <= 0} {
        return {}
    }
    return [lseq 1 to $count]
}

proc formatTrackTitles {tracks} {
    return [lmap track $tracks {string totitle $track}]
}

proc filterActiveTracks {tracks counts minExercises} {
    return [lfilter track $tracks count $counts {
        expr {$count >= $minExercises}
    }]
}

proc summarizeTrackPairs {pairs} {
    set summaries {}
    foreach {track count} $pairs {
        lappend summaries "$track: $count exercises"
    }
    return $summaries
}

proc pairTracksWithRanks {tracks} {
    if {[llength $tracks] == 0} {
        return {}
    }
    set ranks [lseq 1 to [llength $tracks]]
    return [lmap rank $ranks track $tracks {
        string cat "#" $rank " " $track
    }]
}
