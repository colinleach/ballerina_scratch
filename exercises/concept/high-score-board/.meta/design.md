# Design

## Goal

Teach the `tables` concept: keyed tables of records, built with table constructors, changed with `put`, `add` and `removeIfHasKey`, read with `hasKey` and `get`, and looped over with `foreach`.

## Learning objectives

- Read a table type with a key, `table<Player> key(name)`, and know why the key field is `readonly`.
- Build a table with a table constructor.
- Add a record with `put`, which replaces a record with the same key, and with `add`.
- Remove a record by key without panicking, with `removeIfHasKey`, or with `hasKey` and `remove`.
- Look up a record with `hasKey` and `get`, and change it in place.
- Change every record with `foreach`.

## Out of scope

- Writing a table type with a key from scratch: the stub's signatures already give it, since the tests need it to compile.
- Keys with several fields, tables without keys, `toArray`, and queries over tables, which `about.md` covers.
- Lookup with `board[name]` and `?.`: taught in the introduction, but no task needs it.

## Concepts

- `tables`: table types and keys, table constructors, `add`, `put`, `get`, `hasKey`, `remove`, `removeIfHasKey`, and `foreach`.

## Prerequisites

- `records`, for the `Player` record, shared records and the field shorthand.
- `maps`, whose `get`, `hasKey` and `remove` tables share, and through it `arrays`, for discarding a result with `_`.

## Notes for maintainers

- Adapted from `javascript/high-score-board`, with its tasks and test values.
- JavaScript's score board is an object; here it is a table of `Player` records keyed by name.
- JavaScript's functions return the board; here they change it in place and return nothing, since a table is shared.
- Task 2 replaces the score of a player already on the board, which `put` does; JavaScript does not say.
- Task 4 adds a player who is not on the board, which JavaScript does not test; it practises `hasKey`.
- The tests compare tables with `test:assertEquals`, which compares them record by record, in order.
