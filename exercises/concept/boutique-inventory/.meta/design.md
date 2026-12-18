# Design

## Goal

Teach the `query-aggregation` concept: sorting with `order by`, shortening with `limit`, totals with `collect` and `group by`, and query actions with `do`.

## Learning objectives

- Sort a query's result with `order by`, and know that the sort is stable.
- Sort by several keys.
- Keep the first members with `limit`, and handle a limit below 1, which panics.
- Work out a single total with `collect` and `sum`, on a variable bound by `let` or a binding pattern.
- Group members with `group by`, total each group, and sort the groups.
- Change records in place with a query action, `do`, and `where`.

## Out of scope

- `descending`: taught in the introduction, but no task needs it.
- `count`, `max`, `min` and `avg`, which the introduction and `about.md` cover.
- `group by` with a key declared in the clause, and list constructors in `collect` and `select`, which `about.md` covers.

## Concepts

- `query-aggregation`: `order by`, `limit`, `collect`, `group by` and `do`.

## Prerequisites

- `query-expressions`, for `from`, `where`, `let` and `select`.
- `sorting`, for stable sorts and ordered types, which `order by` shares with `sort`.

## Notes for maintainers

- Adapted from `elixir/boutique-inventory`, with its story and item names.
- Elixir's items are maps, with a map of quantities by size; here an item is a record with one `quantity`, since maps are not up the prerequisite chain, and a `category` field for `group by`.
  The stub declares `Item` and `CategoryStock`, since the tests build them.
- Elixir's tasks map as follows:
  - `sort_by_price` becomes `sortByPrice`.
  - `total_quantity`, for one item's sizes, becomes `totalQuantity`, for the whole inventory.
  - `increase_quantity` becomes `restock`, which changes items in place with `do`, and only those below a threshold.
  - `with_missing_price` and `update_names` are dropped: they practise filtering and string replacement, not this concept.
- `cheapestItems` and `stockByCategory` are new, for `limit`, several keys, and `group by`.
- `cheapestItems` with a count of 0 returns an empty array, which needs a check before the query, since `limit 0` panics in Ballerina 2201.13.
- The tests share an inventory through the function `boutiqueTestInventory`, whose name no student is likely to use.
