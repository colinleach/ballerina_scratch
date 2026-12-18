# Hints

## General

- The [Decimal type][ref-bbe-decimal-type] example shows how to write and calculate with decimals.

## 1. Calculate the interest rate

- An `if`, `else if` and `else` chain, from the [Conditionals concept][concept-conditionals], can pick the rate.
- The balance is a `decimal`, so compare it with `decimal` values, such as `1000d`.

## 2. Calculate the interest

- The rate from task 1 is a `float`, and a `float` never mixes with a `decimal`, so convert it first.
- Dividing a `decimal` by an `int` is allowed.

## 3. Calculate the annual balance update

- Use the function from task 2.

## 4. Calculate the years before reaching the desired balance

- A `while` loop, from the [Loops concept][concept-loops], can add a year's interest until the target is reached.
- Keep the balance and the number of years in variables that the loop updates.

## 5. Round the balance for the statement

- Decimals have a `round` function, called as a method, which takes the number of digits to keep after the decimal point.
- It already rounds halfway values to the even digit.

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[ref-bbe-decimal-type]: https://ballerina.io/learn/by-example/decimal-type/
