# Hints

## General

- The [Table][ref-bbe-table] example shows how to build and use a table.
- A table is shared, not copied, when it is passed to a function, so the functions can change the board they are given.

## 1. Create a new high score board

- A table constructor lists records between `table [` and `]`.
- The function's return type tells the constructor which kind of table to build.

## 2. Add players to a score board

- Of the two ways to add a record, only one replaces a record with the same key instead of panicking.
- If a variable has the same name as a field, a record literal can name the variable alone, as in the [Records concept][concept-records].

## 3. Remove players from a score board

- One of the two ways to remove a record does nothing when the key is missing.
- A function's result must be used; assign it to `_` to discard it, as in the [Arrays concept][concept-arrays].

## 4. Increase a player's score

- `hasKey` says whether the player is on the board.
- The record from `get` is the one in the table, so changing its field changes the board; put it in a variable first.

## 5. Apply Monday bonus points

- A `foreach` loop goes through every record in the table.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[ref-bbe-table]: https://ballerina.io/learn/by-example/table/
