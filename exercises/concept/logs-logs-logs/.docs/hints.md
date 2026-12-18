# Hints

## General

- The [Enumerations][ref-bbe-enumerations] example shows how to declare an enum, and how to give its members values.

## 1. Give the log levels their codes

- A member's value is written after `=`, as a string.

## 2. Parse the log level

- The code is always the three characters after the `[`, which `substring` can extract, as in the [Strings concept][concept-strings].
- An enum is a union of its members' values, so the `is` test, from the [Union Types concept][concept-union-types], checks whether a string is one of them.
- Once the test has passed, the string has the enum's type, and can be returned.

## 3. Support unknown log levels

- What should the function return when the `is` test fails?

## 4. Convert a log line to the short format

- A `match` statement, as in the [Match concept][concept-match], can choose a number for each member.
- The compiler does not check that a `match` covers every member, so the function still needs a way to finish after the `match`.
- `toString()` converts a number to a string.

[concept-match]: https://exercism.org/tracks/ballerina/concepts/match
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-enumerations]: https://ballerina.io/learn/by-example/enumerations/
