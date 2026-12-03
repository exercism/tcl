proc newList {} {
    return [list]
}

proc addLanguage {languages lang} {
    return [lappend languages $lang]
}

proc removeLanguage {languages lang} {
    return [lsearch -all -inline -not -exact $languages $lang]
}

proc firstLanguage {languages} {
    return [lindex $languages 0]
}

proc lastLanguage {languages} {
    return [lindex $languages end]
}

proc sliceLanguages {languages first last} {
    return [lrange $languages $first $last]
}

proc insertLanguage {languages index lang} {
    return [linsert $languages $index $lang]
}

proc replaceLanguage {languages index lang} {
    return [lset languages $index $lang]
}

proc countLanguages {languages} {
    return [llength $languages]
}

proc sortLanguages {languages} {
    return [lsort $languages]
}

proc reverseLanguages {languages} {
    return [lreverse $languages]
}

proc splitFirstLanguage {languages} {
    set rest [lassign $languages first]
    return [list $first $rest]
}
