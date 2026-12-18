# Hints

## General

- The [Tuples][ref-bbe-tuples] example shows how to create and use tuples.

## 1. Extract coordinates

- The members of a tuple are numbered from 0, as in an array.

## 2. Format coordinates

- A tuple literal is written like an array literal, in square brackets.
- `substring` can take each character of the coordinate, as in the [Strings concept][concept-strings].

## 3. Match coordinates

- Use the functions from tasks 1 and 2 to get Azara's coordinate in Rui's format.
- `==` compares two tuples member by member.

## 4. Combine matched entries

- A list binding pattern, such as `var [a, b] = ...`, can take each tuple apart into named variables.
- `_` skips a member that you do not need.

[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-tuples]: https://ballerina.io/learn/by-example/tuples/
