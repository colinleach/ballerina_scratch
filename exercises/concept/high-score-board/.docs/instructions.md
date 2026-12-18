# Instructions

In this exercise, you are keeping track of the high scores for the most popular game in your local arcade hall.

Each player on a high score board is a `Player` record, which the stub already declares:

```ballerina
public type Player record {|
    readonly string name;
    int score;
|};
```

A score board is a table of players, keyed by their names: a `table<Player> key(name)`.

You have five functions to implement.
Apart from the first, each changes the score board it is given, and returns nothing.
The examples show a table as a list of its records, in order.

## 1. Create a new high score board

Implement the `createScoreBoard` function, which takes no arguments.
It returns a new score board, a `table<Player> key(name)`.

For testing purposes, the new board already holds one player: `"The Best Ever"`, with a score of `1000000`.

```ballerina
createScoreBoard() // => [{name: "The Best Ever", score: 1000000}]
```

## 2. Add players to a score board

Implement the `addPlayer` function, which takes a score board, a player's name, a `string`, and a score, an `int`.
It adds the player to the board with that score.

If the player is already on the board, their score is replaced by the new one.

```ballerina
table<Player> key(name) board = table [{name: "Dave Thomas", score: 0}];
addPlayer(board, "José Valim", 486373);
board // => [{name: "Dave Thomas", score: 0}, {name: "José Valim", score: 486373}]
```

## 3. Remove players from a score board

If players break the rules of the arcade hall, they are removed from the high score board.

Implement the `removePlayer` function, which takes a score board and a player's name, a `string`.
It removes the player from the board.
If the player is not on the board, nothing happens.

```ballerina
table<Player> key(name) board = table [{name: "Dave Thomas", score: 0}];
removePlayer(board, "Rose Fanaras");
board // => [{name: "Dave Thomas", score: 0}]
removePlayer(board, "Dave Thomas");
board // => []
```

## 4. Increase a player's score

When a player finishes another game at the arcade hall, the points of that game are added to their score on the board.

Implement the `updateScore` function, which takes a score board, a player's name, a `string`, and the points to add, an `int`.
It adds the points to the player's score.
If the player is not on the board yet, it adds them, with the points as their score.

```ballerina
table<Player> key(name) board = table [{name: "Freyja Ćirić", score: 12771008}];
updateScore(board, "Freyja Ćirić", 73);
board // => [{name: "Freyja Ćirić", score: 12771081}]
```

## 5. Apply Monday bonus points

The arcade hall keeps a separate score board on Mondays.
At the end of the day, each player on that board gets 100 extra points.

Implement the `applyMondayBonus` function, which takes a score board.
It adds 100 points to the score of every player on the board.

```ballerina
table<Player> key(name) board = table [
    {name: "Dave Thomas", score: 44},
    {name: "Freyja Ćirić", score: 539},
    {name: "José Valim", score: 265}
];
applyMondayBonus(board);
board
// => [{name: "Dave Thomas", score: 144}, {name: "Freyja Ćirić", score: 639},
//     {name: "José Valim", score: 365}]
```
