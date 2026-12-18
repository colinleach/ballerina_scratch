# Introduction

## Tables

A *table* is a collection of records, from the [Records concept][concept-records], like the rows of a database table.
Each record can be found by a *key*: the value of one of its fields, which no other record in the table shares.
So a table works like an array of records, kept in the order they were added, and like a map from the [Maps concept][concept-maps], looked up by key, at the same time.

### Table types

A table type names the type of its records, and the field that is its key:

```ballerina
type Player record {|
    readonly string name;
    int score;
|};

table<Player> key(name) board = table [];
```

`table<Player> key(name)` is a table of `Player` records, each found by its `name`, and `table []` is an empty table.
A key field must be marked `readonly`, so that it cannot change once the record is in the table.

A table constructor can also list records:

```ballerina
table<Player> key(name) board = table [
    {name: "Dave", score: 0},
    {name: "José", score: 486373}
];
```

### Adding records

`add` adds a record at the end, and panics if a record with the same key is already there.
`put` adds a record too, but replaces any record with the same key instead of panicking:

```ballerina
board.add({name: "Rose", score: 5});
board.put({name: "Rose", score: 7}); // replaces Rose's record
```

### Looking up records

As for a map, there are two ways to look up a record by its key:

- `board.get(key)` gives the record, and panics if there is none.
- `board[key]` gives the record, or nil if there is none, so its type is optional, `Player?`.

```ballerina
board.get("Dave")     // => {name: "Dave", score: 0}
board["Nobody"]       // => ()
board["Dave"]?.score  // => 0
```

`?.` reads a field of a value that may be nil: if the value is nil, the result is nil too, instead of a compile error.

`hasKey(key)` says whether a key is there, `keys()` gives an array of the keys, and `length()` gives the number of records.

### Changing records

Like an array or a map, a table is shared, not copied, when it is assigned or passed to a function, so a function can change a table it is given.
The records in a table are shared, not copied, as in the [Records concept][concept-records].
So changing a field of a record from `get` changes the record in the table.
Put the record in a variable first: assigning to `board.get("Dave").score` directly is a compile error.

```ballerina
Player dave = board.get("Dave");
dave.score += 100;
board.get("Dave").score // => 100
```

### Removing records

`remove(key)` removes the record with a key and returns it, and panics if there is none.
`removeIfHasKey(key)` does the same, but returns nil instead of panicking if the key is missing.
Both return a value, which must be used: as with `pop` in the [Arrays concept][concept-arrays], assign an unwanted result to `_`, as in `_ = board.removeIfHasKey("Dave");`.


### Looping over a table

`foreach` goes through the records in the order they were added, as for an array:

```ballerina
foreach Player player in board {
    player.score += 100;
}
```

Since the records are shared, this changes the scores in the table.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
