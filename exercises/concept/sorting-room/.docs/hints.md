# Hints

## General

- The [Unions][ref-bbe-unions] example shows union types and `is` in use.
- After an `is` test, the compiler knows the narrower type of the variable.

## 1. Describe simple numbers

- `toFixedString` works on a `float`, so an `int` has to be converted first, as in the [Numbers concept][concept-numbers].
- Test which type the number has with `is`.
- A helper function that gives the number with one decimal place will be useful in later tasks too.

## 2. Describe a number box

- The number in the box is an `int|float`, just like the parameter of task 1.

## 3. Extract the number from a fancy number box

- `int:fromString` converts a string to an integer.
- Its result is an `int|error`: test which one it is.

## 4. Describe a fancy number box

- Use the function from task 3, then the same formatting as in tasks 1 and 2.

## 5. Describe anything

- Test the type of `item` with `is`, once for each kind of thing Jen handles.
- `is` can test for a union, such as `int|float`, and for a record type, by its name.
- In each branch, `item` has the narrower type, so it can be passed to the function for that type.

[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[ref-bbe-unions]: https://ballerina.io/learn/by-example/unions/
