# Hints

## General

- The [If statement][ref-bbe-if-statement] example shows how to choose between several cases.
- The tests compare `float` results within a small tolerance, so a tiny rounding error still passes.

## 1. Calculate the success rate

- Use `if`, `else if` and `else` to choose the result for each range of speeds.
- Since only the first block whose condition is `true` runs, each condition can assume that the ones before it were `false`.
- A function must return on every path, so end with an `else`, or with a `return` after the `if`.

## 2. Calculate the production rate per hour

- Work out how many cars are produced, faulty or not, then multiply by the success rate from task 1.
- As the [Numbers concept][concept-numbers] describes, `*` accepts an `int` and a `float` together, in either order.

## 3. Calculate the number of working items produced per minute

- Start from the production rate per hour from task 2: how many minutes are there in an hour?
- `<int>` rounds to the *nearest* integer, so round down first, with a function from the `float` module, as in the [Numbers concept][concept-numbers].

[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[ref-bbe-if-statement]: https://ballerina.io/learn/by-example/if-statement/
