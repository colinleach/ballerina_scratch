# Hints

## General

- The [Strings][ref-bbe-strings] example shows the string functions in use.
- You can write functions of your own, as well as the ones the tasks ask for, and use the earlier tasks' functions in later ones.

## 1. Get the log level from a log line

- There are only three possible levels, so you can test for each in turn, as in the [Conditionals concept][concept-conditionals].
- Test the start of the line, not the whole line: a message might mention another level.

## 2. Get the message from a log line

- The message starts at a position that depends on the length of the level.
- Count the characters before the message: the level, and the punctuation and space around it.
- `trim` would remove spaces that belong to the message.

## 3. Reformat a log line

- Use the functions from tasks 1 and 2, and join the pieces with `+`.
- There is a function to change the case of a string.

## 4. Convert to the short format

- A helper function can turn each level into its number.
- A number has to be converted to a string before it can be joined to one.

## 5. Convert back to the long format

- The number is always the first character, and the message starts after the colon that follows it.
- The number can stay a string: you can compare it with `"1"`, `"2"` and `"3"`.

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[ref-bbe-strings]: https://ballerina.io/learn/by-example/strings/
