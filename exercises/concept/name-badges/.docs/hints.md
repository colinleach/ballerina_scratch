# Hints

## General

- The [Nil][ref-bbe-nil] example shows nil in use.
- A value of an optional type, such as `int?`, cannot be used as an `int` until a test shows that it is not nil.

## 1. Create a badge for an employee

- `+` joins strings, and a number has to be converted to a string first, as in the [Strings concept][concept-strings].
- There is a function to change a string to uppercase.

## 2. Create a badge for a new employee

- Test whether the ID is nil with `is ()`, and build the label differently in each case.
- After the test, the compiler knows that the ID is an `int` where it is not nil.

## 3. Create a badge for the owner

- The department, like the ID, might be nil.
- The Elvis operator `?:`, or a test with `is ()`, can choose `OWNER` when the department is nil.

## 4. Calculate the total salary of employees with no ID

- You need the position of each ID, to find the matching salary: loop over the indexes, as in the [Loops concept][concept-loops].

[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-nil]: https://ballerina.io/learn/by-example/nil/
