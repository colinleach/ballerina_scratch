import ballerina/test;

// Task 1: Create a new high score board

@test:Config {groups: ["task-1"]}
function createsBoardWithOnePlayer() {
    test:assertEquals(createScoreBoard().length(), 1);
}

@test:Config {groups: ["task-1"]}
function createsBoardWithTheBestEver() {
    table<Player> key(name) expected = table [{name: "The Best Ever", score: 1000000}];
    test:assertEquals(createScoreBoard(), expected);
}

@test:Config {groups: ["task-1"]}
function createsNewBoardEachTime() {
    table<Player> key(name) first = createScoreBoard();
    first.add({name: "Dave Thomas", score: 0});
    test:assertEquals(createScoreBoard().length(), 1);
}

// Task 2: Add players to a score board

@test:Config {groups: ["task-2"]}
function addsPlayerToBoard() {
    table<Player> key(name) board = table [{name: "Dave Thomas", score: 0}];
    addPlayer(board, "José Valim", 486373);
    table<Player> key(name) expected = table [
        {name: "Dave Thomas", score: 0},
        {name: "José Valim", score: 486373}
    ];
    test:assertEquals(board, expected);
}

@test:Config {groups: ["task-2"]}
function addsPlayerToEmptyBoard() {
    table<Player> key(name) board = table [];
    addPlayer(board, "Rose Fanaras", 33);
    table<Player> key(name) expected = table [{name: "Rose Fanaras", score: 33}];
    test:assertEquals(board, expected);
}

@test:Config {groups: ["task-2"]}
function replacesScoreOfPlayerAlreadyOnBoard() {
    table<Player> key(name) board = table [
        {name: "Dave Thomas", score: 0},
        {name: "José Valim", score: 486373}
    ];
    addPlayer(board, "Dave Thomas", 120);
    table<Player> key(name) expected = table [
        {name: "Dave Thomas", score: 120},
        {name: "José Valim", score: 486373}
    ];
    test:assertEquals(board, expected);
}

// Task 3: Remove players from a score board

@test:Config {groups: ["task-3"]}
function removesPlayerFromBoard() {
    table<Player> key(name) board = table [
        {name: "Dave Thomas", score: 0},
        {name: "Rose Fanaras", score: 33}
    ];
    removePlayer(board, "Dave Thomas");
    table<Player> key(name) expected = table [{name: "Rose Fanaras", score: 33}];
    test:assertEquals(board, expected);
}

@test:Config {groups: ["task-3"]}
function removesOnlyPlayerFromBoard() {
    table<Player> key(name) board = table [{name: "Dave Thomas", score: 0}];
    removePlayer(board, "Dave Thomas");
    test:assertEquals(board.length(), 0);
}

@test:Config {groups: ["task-3"]}
function ignoresPlayerNotOnBoard() {
    table<Player> key(name) board = table [{name: "Dave Thomas", score: 0}];
    removePlayer(board, "Rose Fanaras");
    table<Player> key(name) expected = table [{name: "Dave Thomas", score: 0}];
    test:assertEquals(board, expected);
}

// Task 4: Increase a player's score

@test:Config {groups: ["task-4"]}
function increasesScoreOfPlayer() {
    table<Player> key(name) board = table [{name: "Freyja Ćirić", score: 12771008}];
    updateScore(board, "Freyja Ćirić", 73);
    table<Player> key(name) expected = table [{name: "Freyja Ćirić", score: 12771081}];
    test:assertEquals(board, expected);
}

@test:Config {groups: ["task-4"]}
function increasesOnlyScoreOfNamedPlayer() {
    table<Player> key(name) board = table [
        {name: "Dave Thomas", score: 0},
        {name: "José Valim", score: 486373},
        {name: "Rose Fanaras", score: 33}
    ];
    updateScore(board, "José Valim", 10);
    table<Player> key(name) expected = table [
        {name: "Dave Thomas", score: 0},
        {name: "José Valim", score: 486383},
        {name: "Rose Fanaras", score: 33}
    ];
    test:assertEquals(board, expected);
}

@test:Config {groups: ["task-4"]}
function addsPlayerNotOnBoardWithPoints() {
    table<Player> key(name) board = table [{name: "Dave Thomas", score: 0}];
    updateScore(board, "Rose Fanaras", 50);
    table<Player> key(name) expected = table [
        {name: "Dave Thomas", score: 0},
        {name: "Rose Fanaras", score: 50}
    ];
    test:assertEquals(board, expected);
}

// Task 5: Apply Monday bonus points

@test:Config {groups: ["task-5"]}
function addsBonusForEveryPlayer() {
    table<Player> key(name) board = table [
        {name: "Dave Thomas", score: 44},
        {name: "Freyja Ćirić", score: 539},
        {name: "José Valim", score: 265}
    ];
    applyMondayBonus(board);
    table<Player> key(name) expected = table [
        {name: "Dave Thomas", score: 144},
        {name: "Freyja Ćirić", score: 639},
        {name: "José Valim", score: 365}
    ];
    test:assertEquals(board, expected);
}

@test:Config {groups: ["task-5"]}
function addsBonusForOnePlayer() {
    table<Player> key(name) board = table [{name: "Dave Thomas", score: 0}];
    applyMondayBonus(board);
    table<Player> key(name) expected = table [{name: "Dave Thomas", score: 100}];
    test:assertEquals(board, expected);
}

@test:Config {groups: ["task-5"]}
function leavesEmptyBoardEmpty() {
    table<Player> key(name) board = table [];
    applyMondayBonus(board);
    test:assertEquals(board.length(), 0);
}
