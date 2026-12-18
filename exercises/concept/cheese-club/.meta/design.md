# Design

## Goal

Teach the `higher-order-functions` concept: functions as values, arrow functions, closures, and the array functions that take a function.

## Learning objectives

- Test every member of an array with `every`.
- Keep some members of an array with `filter`.
- Change each member of an array with `map`, passing either an arrow function or a named function.
- Pass a named function as a value, without calling it.
- Nest array functions, or use them inside a loop, to work on an array of arrays.
- Use a closure: an arrow function that uses a variable from around it.

## Out of scope

- `forEach`, which needs effects such as changing a variable, and is rarely clearer than `foreach`.
- `some`, and writing function types: no task needs them, though the introduction teaches both.
- `reduce`, which the hints suggest for task 5, but no task needs.
- Customers' names: the Scheme version pairs each name with the ratings, but tuples and records are not prerequisites, so a customer is only an array of ratings.

## Concepts

- `higher-order-functions`: function values, arrow functions, closures, and `map`, `filter`, `every`, `some`, `reduce` and `forEach`.

## Prerequisites

- `loops`, and through it `arrays` and `conditionals`: the matrix in task 5 needs a loop over positions, and `toBinary` needs a conditional.

## Notes for maintainers

- Adapted from the Scheme track's version of `julia/cheese-club`, with its five tasks and its test values.
  Julia holds the customers in a dictionary and returns a `Matrix` in task 4; here, as in Scheme, the matrix is an array of rows, an `int[][]`.
- Julia's `all_15` and Scheme's `emphatic?` become `isEmphatic`.
- Task 5, `cheeseScores`, comes from the Scheme version.
  The exemplar loops over the positions, and counts the rows with a 1 at each one with `filter`, through a closure over the loop variable.
  `reduce` over the rows, with an accumulator array, also works.
- The matrix in task 5 has at least one row, since the number of cheeses is the length of the first row.
- A test checks that `toBinary` leaves its argument unchanged, which catches a loop that changes the ratings in place.
- `int[][]` is explained in a sentence in the instructions: the Arrays concept's introduction does not show arrays of arrays.
