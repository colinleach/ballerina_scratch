# Hints

## General

- The [Defining classes][ref-bbe-defining-classes] example shows a class with fields, `init` and methods.
- A method reads and changes the object's fields through `self`.

## 1. Create a car

- Declare four `private` fields in the class: two from the arguments, and two that can have default values.
- Every field without a default must be given a value in `init`.
- `toString()` converts a number to a string, as in the [Strings concept][concept-strings].

## 2. Drive the car

- Check the battery first, and return an error, as in the [Errors concept][concept-errors], before changing anything.
- A method that returns `error?` returns nothing when it succeeds.

## 3. Check if a car can finish a race

- Work out how many more times the car can be driven, then how far that takes it.
- Dividing one `int` by another discards the fractional part, as in the [Numbers concept][concept-numbers].

## 4. Reject impossible cars

- `init` can return an error before it sets any field.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-defining-classes]: https://ballerina.io/learn/by-example/defining-classes/
