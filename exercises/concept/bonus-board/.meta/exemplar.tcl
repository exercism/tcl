proc formatBoard {board} {
    set lines {}
    dict for {player score} $board {
        lappend lines "$player: $score"
    }
    return $lines
}

proc applyMondayBonus {board} {
    return [dict map {player score} $board {
        expr {$score + 100}
    }]
}

proc activePlayers {board} {
    set players {}
    dict for {player score} $board {
        if {$score == 0} {
            continue
        }
        lappend players $player
    }
    return $players
}

proc firstPlayerBelow {board minimum} {
    set found ""
    dict for {player score} $board {
        if {$score < $minimum} {
            set found $player
            break
        }
    }
    return $found
}

proc topPlayers {board minimum} {
    return [dict filter $board script {player score} {
        expr {$score >= $minimum}
    }]
}
