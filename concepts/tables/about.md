# About

A *table* is a collection of records, like the rows of a database table.
Each record can be found by a *key*: the value of one or more of its fields, which no other record in the table shares.
So a table works like an array of records, kept in the order they were added, and like a map from the [Maps concept][concept-maps], looked up by key, at the same time.

Few languages have anything like it built in.
The closest are a dictionary of objects keyed by one of their fields, as in Python or C#, or a table in SQL with a primary key.
The [Table][ref-bbe-table] and [Table types][ref-bbe-table-types] examples give a short tour.

## Table types

A table type names the type of its records, from the [Records concept][concept-records], and the field that is its key:

```ballerina
type Player record {|
    readonly string name;
    int score;
|};

table<Player> key(name) board = table [];
```

`table<Player> key(name)` is a table of `Player` records, each found by its `name`.
`table []` is an empty table.

A key field must be marked `readonly`: once a record is in the table, its key cannot change, or the table could no longer find it.
Leaving out `readonly` is a compile error, `field 'name' used in key specifier must be a readonly field`, and so is assigning to a key field:

```ballerina
Player player = board.get("Dave");
player.name = "David"; // compile error: cannot update 'readonly' record field 'name'
```

A key can have several fields, as in `key(firstName, lastName)`, each of them `readonly`.
Then a lookup takes a tuple of the values, from the [Tuples concept][concept-tuples]: `board.get(["Ada", "Lovelace"])`.

A table type with no `key` part, such as `table<Player>`, has no key: it can hold records with equal fields, and has no lookup by key.

A type definition can give a table type a shorter name:

```ballerina
type ScoreBoard table<Player> key(name);
```

## Table constructors

A table constructor lists the records between `table [` and `]`:

```ballerina
table<Player> key(name) board = table [
    {name: "Dave", score: 0},
    {name: "José", score: 486373}
];
```

Two records with the same key are a compile error here, such as `duplicate key found in table row key('name') : 'Dave'`.

## Adding records

`add` adds a record at the end, and panics if a record with the same key is already there:

```ballerina
board.add({name: "Rose", score: 5});
board.add({name: "Rose", score: 7}); // panics: KeyConstraintViolation
```

`put` adds a record too, but replaces any record with the same key, in its place, instead of panicking:

```ballerina
board.put({name: "Rose", score: 7});
board.get("Rose").score // => 7
```

## Looking up records

There are two ways to look up a record by its key, as for a map:

- `board.get(key)` gives the record, and panics if there is none, with the error `KeyNotFound`.
- `board[key]` gives the record or nil, so its type is optional, `Player?`, as in the [Nil concept][concept-nil].

```ballerina
board.get("Dave")     // => {name: "Dave", score: 0}
board["Nobody"]       // => ()
board["Dave"]?.score  // => 0
```

`hasKey` says whether a key is there, `keys()` gives an array of all the keys, in order, and `length()` gives the number of records:

```ballerina
board.hasKey("Dave")   // => true
board.keys()           // => ["Dave", "José", "Rose"]
board.length()         // => 3
```

## Changing records

Like an array or a map, a table is shared, not copied, when it is assigned or passed to a function.
A table holds its records by reference, as an array does, so changing a field of a record that `get` gave changes the record in the table:

```ballerina
Player dave = board.get("Dave");
dave.score += 100;
board.get("Dave").score // => 100
```

The record must be put into a variable first: `board.get("Dave").score += 100` is a compile error in Ballerina 2201.13, `invalid expr in compound assignment lhs`.

## Removing records

`remove` removes the record with a key and returns it, and panics if there is none.
`removeIfHasKey` does nothing if the key is missing, and returns nil:

```ballerina
Player rose = board.remove("Rose");
board.removeIfHasKey("Nobody") // => ()
```

## Looping over a table

`foreach` goes through the records in order, as for an array:

```ballerina
foreach Player player in board {
    player.score += 100;
}
```

Since the records are shared, this changes the scores in the table.

## Comparing and converting

`==` compares two tables record by record, in order, so two tables with the same records in different orders are not equal.

`toArray()` gives an array of the records, in order.
The array holds the same records, not copies.

## Tables and queries

A table can be the source of a query, from the [Query Expressions concept][concept-query-expressions], and a query can build a table: `table key(name) from Player player in board where player.score > 100 select player`.
The `table key(name)` before `from` says to build a table with that key, rather than an array.

Tables also have `map`, `filter`, `forEach` and `reduce`, as arrays do in the [Higher-Order Functions concept][concept-higher-order-functions], but `map` must return records too, since its result is a table.

## When to use a table

Use a table for records that have a natural key, such as a name or an id, and that are looked up by it.
A map of records also works, but repeats the key outside the record, and nothing checks that the two agree.
An array of records is simpler when there is no key, or when records are only looped over.

[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-table]: https://ballerina.io/learn/by-example/table/
[ref-bbe-table-types]: https://ballerina.io/learn/by-example/table-types/
