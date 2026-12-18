# Hints

## General

- The [Query expressions][ref-bbe-query-expressions] example shows the clauses of a query.
- A function can return the result of a query directly.

## 1. List the item names

- A query with a `from` clause and a `select` clause is enough.

## 2. Suggest combinations

- Use one `from` clause for the tops and another for the bottoms.
- The `select` clause can build a record with a record literal, as in the [Records concept][concept-records].

## 3. Add up outfit prices

- An outfit's fields are records too, so a field of a field can be read with two dots.

## 4. Filter out clashing outfits

- A `where` clause keeps only the members for which its condition is `true`.

## 5. Suggest affordable outfits

- This combines the ideas of tasks 2 to 4 in one query.
- A `let` clause can name the price, so that both the `where` clause and the `select` clause can use it.
- `toString()` converts a number to a string, as in the [Strings concept][concept-strings].

[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-query-expressions]: https://ballerina.io/learn/by-example/query-expressions/
