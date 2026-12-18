# Hints

## General

- Each task can be solved with one query, from the [Query Expressions concept][concept-query-expressions], using the clauses in the introduction.
- The [Aggregation][ref-bbe-aggregation] example shows `collect` and `group by`.

## 1. Sort items by price

- An `order by` clause sorts the items; it is stable, so items with equal prices keep their order.

## 2. Find the cheapest items

- An `order by` clause can have more than one key.
- A `limit` clause keeps only the first items.
- A limit below 1 panics, so handle that case before the query, with an `if` statement from the [Conditionals concept][concept-conditionals].

## 3. Count the stock

- A query that ends in `collect` gives a single value.
- The aggregate function must be given a variable of the query, not a field: declare one with `let`, or with a binding pattern.

## 4. Count the stock by category

- A `group by` clause makes one group for each category.
- After `group by`, the quantity variable stands for all the quantities in the group.
- A record literal in the `select` clause builds each `CategoryStock`, and an `order by` clause after `group by` sorts the groups.

## 5. Restock items that are running low

- A query that ends in `do` runs a block for each item, and a `where` clause chooses the items.
- Records are shared, not copied, as in the [Records concept][concept-records], so changing a field changes the item in the inventory.

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[ref-bbe-aggregation]: https://ballerina.io/learn/by-example/aggregation/
