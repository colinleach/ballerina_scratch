# Hints

## General

- The [String templates][ref-bbe-string-templates] example shows how to build a string with `${...}`.
- A string template starts with the word `string`, before the opening backtick.

## 1. Welcome a new guest to the party

- Put the name into a string template with `${...}`.

## 2. Welcome a new guest to the party whose birthday is today

- A template can have more than one `${...}`.
- An `int` can go straight into a template: there is no need to convert it with `toString()`.

## 3. Give directions

- The function from task 1 already gives the first line.
- `\n` does not make a new line inside a template, but it does in an ordinary string literal, as in the [Strings concept][concept-strings].
- `padZero` adds leading zeros to a string, so convert the table number to a string first.
- `table` is a reserved word in Ballerina, so it cannot be a variable name: use another name, such as `tableText`.

- `toFixedString` gives a `float` as a string, with a fixed number of digits after the decimal point.
- The [String Templates concept][concept-string-templates] has more about both functions.

[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-string-templates]: https://ballerina.io/learn/by-example/string-templates/
