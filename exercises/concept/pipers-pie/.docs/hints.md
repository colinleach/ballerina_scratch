# Hints

## General

- Start each function with its base case: the input for which the answer is known without any further calls.
- Then write the recursive case, which calls the same function on a smaller input, and uses the result.

## 1. Factorial

- `0!` is the base case.
- `n!` is `n` times the factorial of the number one smaller.

## 2. Double factorial

- This is almost the same as task 1, but the number goes down by 2 on each call.
- Make sure the recursion stops for both odd and even numbers: an odd `n` never reaches 0.

## 3. Calculate π

- The sum up to `maxTerm` is the sum up to `maxTerm - 1`, plus the term for `maxTerm`.
- Your functions from tasks 1 and 2 can work out each term.
- You can also write a helper function of your own; a function that only your solution calls need not be `public`.

- Dividing two `int`s discards the fractional part, so convert them to `float` first, as in the [Numbers concept][concept-numbers].

[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
