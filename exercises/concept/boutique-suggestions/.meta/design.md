# Design

## Goal

Teach the `query-expressions` concept: building arrays with `from`, `where`, `let` and `select`, and combinations with several `from` clauses.

## Learning objectives

- Write a query with `from` and `select`, and return its result from a function.
- Build a record for each member in the `select` clause.
- Combine two arrays with two `from` clauses, and know the order of the result.
- Keep only some members with `where`.
- Name a value with `let`, and use it in both `where` and `select`.

## Out of scope

- `order by`, `limit`, `collect`, `group by` and `do`, which the `query-aggregation` concept teaches.
- `join`, queries over maps and strings, and binding patterns in `from`, which `about.md` mentions.

## Concepts

- `query-expressions`: `from`, `where`, `let` and `select`, and several `from` clauses.

## Prerequisites

- `records`, for the `ClothingItem` and `Outfit` records and the field shorthand `{top, bottom}`.
- `higher-order-functions`, since `about.md` compares queries with `map` and `filter`; through it, `loops`, `arrays` and `strings`.

## Notes for maintainers

- Adapted from `julia/boutique-suggestions`, with its clothing items, given whole-number prices as in its task 3.
- Julia's clothing items are dictionaries, and outfits are tuples, neither of which is up the prerequisite chain; here both are records, which the stub declares, since the tests build them.
- Julia's task 1, building an item from tuples of keys and values, does not fit records, so it is replaced by `itemNames`, a first query with only `from` and `select`.
- Julia's combinations form a matrix; here they form an array, in the order of the two `from` clauses.
- Task 5, `affordableOutfits`, is new, to practise `let` along with every other clause.
- The tests share two items arrays through the functions `boutiqueTestTops` and `boutiqueTestBottoms`, whose names no student is likely to use.
