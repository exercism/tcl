proc createScoreBoard {} {
    return [dict create "The Best Ever" 1000000]
}

proc addPlayer {board player score} {
    dict set board $player $score
    return $board
}

proc removePlayer {board player} {
    dict unset board $player
    return $board
}

proc updateScore {board player points} {
    dict incr board $player $points
    return $board
}

proc getScore {board player} {
    return [dict getwithdefault $board $player 0]
}

proc hasPlayer {board player} {
    return [dict exists $board $player]
}

proc listPlayers {board} {
    return [dict keys $board]
}

proc listScores {board} {
    return [dict values $board]
}

proc applyMondayBonus {board} {
    return [dict map {player score} $board {
        expr {$score + 100}
    }]
}

proc formatBoard {board} {
    set lines {}
    dict for {player score} $board {
        lappend lines "$player: $score"
    }
    return $lines
}

proc recordBestScore {board game player score} {
    dict set board $game $player $score
    return $board
}

proc getBestScore {board game player} {
    return [dict getwithdefault $board $game $player 0]
}
