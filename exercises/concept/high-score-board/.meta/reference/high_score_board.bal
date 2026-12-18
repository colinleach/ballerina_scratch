public type Player record {|
    readonly string name;
    int score;
|};

public function createScoreBoard() returns table<Player> key(name) {
    return table [
        {name: "The Best Ever", score: 1000000}
    ];
}

public function addPlayer(table<Player> key(name) board, string name, int score) {
    board.put({name, score});
}

public function removePlayer(table<Player> key(name) board, string name) {
    _ = board.removeIfHasKey(name);
}

public function updateScore(table<Player> key(name) board, string name, int points) {
    if board.hasKey(name) {
        Player player = board.get(name);
        player.score += points;
    } else {
        board.add({name, score: points});
    }
}

public function applyMondayBonus(table<Player> key(name) board) {
    foreach Player player in board {
        player.score += 100;
    }
}
