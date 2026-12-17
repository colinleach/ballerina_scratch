# Hints

## General

- The [Error handling][ref-bbe-error-handling] example shows how to return and handle errors.
- A function whose return type is `error?` returns nil when it reaches its end without returning an error.

## 1. Check the humidity level of the room

- `error("...")` creates an error with a message.
- A number has to be converted to a string before it can be joined to one.

## 2. Check for overheating

- Test for a broken sensor first: as in the [Nil concept][concept-nil], the temperature cannot be compared with a number until you know it is not nil.
- To create an error of a named type, write the type's name after `error`.
- Details are given after the message, by name, as in `name = value`.

## 3. Monitor the machine

- A call cannot be a statement on its own when it might return an error, but it can be tested directly, as in `checkHumidity(humidity) is error`.
- To read the details of an error, assign the result to a variable first, so that `is` can narrow its type.
- `is` can tell the two kinds of temperature error apart, and narrows the type, so that you can read the details of an `OverheatingError`.
- An array of strings, `string[]`, can collect the problems, as in the [Arrays concept][concept-arrays].
- The `problems` detail is given like any other detail.

## 4. Read the humidity from text

- `int:fromString` converts text to an `int`, or gives an error.
- `check` returns an error to the caller as soon as it meets one, and otherwise gives the value.
- `check` works on a call that returns `error?` too.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[ref-bbe-error-handling]: https://ballerina.io/learn/by-example/error-handling/
