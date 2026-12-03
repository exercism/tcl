#!/usr/bin/env tclsh

# This script runs in the tcl-test-runner!
# Test locally with:
# ```
# $ cat > Dockerfile
# FROM exercism/tcl-test-runner:latest
# COPY . .
# ENTRYPOINT ["bin/verify-in-test-runner.tcl"]
# ^D
#
# $ docker build -t tcl-verifier .
#
# $ pr_number=432
# $ docker run tcl-verifier $pr_number
#

package require json

############################################################
proc run_tests {dir} {
    set slug [file tail $dir]

    prepare_exercise $dir

    exec /opt/test-runner/bin/run.tcl $slug $dir $dir

    lassign [get_test_status $dir] status output
    set last [lindex [split [string trim $output] \n] end]
    regexp {\S+:\s+Total\s+(\d+)\s+Passed\s+(\d+)\s+Skipped\s+(\d+)\s+Failed\s+(\d+)} $last -> total passed skipped failed

    if {$status eq "pass"} {
        verification_stats $slug $total $passed $skipped $failed
    } else {
        puts "******"
        puts "$slug => $status"
        puts $output
        exit 1
    }
}

proc verification_stats {slug total passed skipped failed} {
    puts [format {%-30s %5s %5s %5s %5s} $slug $total $passed $skipped $failed]
}

proc prepare_exercise {dir} {
    set cwd [pwd]
    cd $dir

    set fh [open ./.meta/config.json r]
    set config [::json::json2dict [read $fh]]
    close $fh

    set files [dict get $config files]
    if {[dict exists $files example]} {
        set examples [dict get $files example]
    } elseif {[dict exists $files exemplar]} {
        set examples [dict get $files exemplar]
    } else {
        error "No example or exemplar file in $dir/.meta/config.json"
    }
    set solutions [dict get $files solution]

    foreach example $examples solution $solutions {
        file copy -force $example $solution
    }
    cd $cwd
}

proc get_test_status {dir} {
    set fh [open $dir/results.json r]
    set result [::json::json2dict [read $fh]]
    close $fh

    set fh [open $dir/results.out r]
    set output [read $fh]
    close $fh

    list [dict get $result status] $output
}

############################################################
proc get_dirs {pr_number} {
    set url "https://api.github.com/repos/exercism/tcl/pulls/$pr_number/files"
    set json_string [exec wget --quiet --output-document=- $url]
    set file_info [::json::json2dict $json_string]

    set regex {(exercises/(?:concept|practice)/[^/]+)/.*(?:tcl|test|toml)$}
    set exercise_dirs [lmap item $file_info {
        set filename [dict get $item filename]
        if {[regexp $regex $filename -> dir]} {
            string cat $dir
        } else continue
    }]

    lsort -unique $exercise_dirs
}

############################################################
proc main {argc argv} {
    set start [clock seconds]

    if {$argc == 0} {
        # CI -- test all exercises
        set dirs [glob -types d -nocomplain exercises/practice/* exercises/concept/*]
    } else {
        # PR -- first argument is PR number
        set dirs [get_dirs [lindex $argv 0]]
    }
    if {[llength $dirs] > 0} {
        verification_stats Slug Total Pass Skip Fail
    }

    foreach dir [lsort $dirs] {
        run_tests $dir
    }

    set duration [expr {[clock seconds] - $start}]
    puts "\n[llength $dirs] exercises verified in $duration seconds."
}

main $argc $argv
