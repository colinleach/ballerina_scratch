public type Player record {|
    readonly string name;
    int score;
|};

public function createScoreBoard() returns table<Player> key(name) {
    panic error("Please implement the 'createScoreBoard' function");
}

public function addPlayer(table<Player> key(name) board, string name, int score) {
    panic error("Please implement the 'addPlayer' function");
}

public function removePlayer(table<Player> key(name) board, string name) {
    panic error("Please implement the 'removePlayer' function");
}

public function updateScore(table<Player> key(name) board, string name, int points) {
    panic error("Please implement the 'updateScore' function");
}

public function applyMondayBonus(table<Player> key(name) board) {
    panic error("Please implement the 'applyMondayBonus' function");
}
