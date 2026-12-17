# Design

## Goal

Teach the `tuples` concept: tuple types, literals, indexing, nesting, comparison and destructuring.

## Learning objectives

- Read tuple types, including nested ones, such as `[string, [string, string], string]`.
- Read a member of a tuple by index.
- Create and return a tuple.
- Compare tuples with `==`.
- Take tuples apart with list binding patterns, using `_` for unwanted members.

## Out of scope

- Rest types, and destructuring assignment, which `about.md` covers but no task needs.
- Returning nothing when the records do not match, as Julia's task 4 does: it would need a union or optional type, and neither `union-types` nor `nil` is a prerequisite.

## Concepts

- `tuples`: tuple types and literals, indexing, returning several values, and destructuring.

## Prerequisites

- `strings`, for taking the coordinate apart.
- `arrays`, which tuples are compared with.

## Notes for maintainers

- Adapted from `julia/tisbury-treasure-hunt`, with its tasks and test values.
  Julia's coordinates are tuples of characters, such as `('2', 'A')`; here they are tuples of one-character strings, `["2", "A"]`.
- Julia's `create_record` returns an empty tuple when the coordinates do not match; here it may assume that they match.
- Tests were added for coordinates that share a row or a column, which catch a comparison of only one part.
- The stub has no type names for the tuple types, since naming types with `type` is taught in the `records` and `union-types` concepts, which are not prerequisites.
