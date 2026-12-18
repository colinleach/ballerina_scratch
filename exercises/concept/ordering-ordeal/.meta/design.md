# Design

## Goal

Teach the `sorting` concept: `sort` with a direction and a key function, sorting records by a field, and stable sorting.

## Learning objectives

- Sort an array with `sort`, knowing that it returns a new array and leaves the original unchanged.
- Choose the direction with `array:ASCENDING` or `array:DESCENDING`, importing `ballerina/lang.array`.
- Sort by a key function, such as a lowercase version of a string, while keeping the original members.
- Sort records by one of their fields with a key function.
- Rely on the sort being stable for members with equal keys.

## Out of scope

- Which types can be sorted, beyond `int`, `string` and records sorted by a key: `float`, nil, arrays and tuples are in `about.md`.
- Sorting by several keys with a tuple, and named or anonymous key functions, which must be `isolated`: `about.md` covers them.
- `reverse`.

## Concepts

- `sorting`: `sort`, directions, key functions, records sorted by a field, and stability.

## Prerequisites

- `higher-order-functions`, for key functions.
- `records`, for the `Order` record, and through it `strings` (`toLowerAscii`) and `loops`.

## Notes for maintainers

- Adapted from `julia/ordering-ordeal`, with its story and its first test values.
  Julia sorts the quantities in place and returns a sort permutation, applies the permutation to the customers, and returns an inverse permutation to restore the original order.
  Ballerina's `sort` never sorts in place, and a key function must be `isolated`, so it cannot read a local array, as `i => quantities[i]` would for a sort permutation.
  So here:
  - task 1 sorts the quantities into a new array;
  - task 2 sorts the customers' names, ignoring case, to practise a key function on strings;
  - task 3 sorts `Order` records by quantity, in place of Julia's customers sorted by a permutation;
  - task 4 sorts them by customer, then by `id`, in place of Julia's inverse permutation: it needs two sorts, the second relying on stability.
- The stub defines `Order`, since the tests build orders, and writing record types is the `records` concept's job.
- The stub does not import `ballerina/lang.array`: an unused import is a compile error, so the student adds it.
- Tests check that the original arrays are unchanged, which catches a hand-written sort that changes its argument, and that equal quantities keep their arrival order.
