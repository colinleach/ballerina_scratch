# Hints

## General

- The [Object types][ref-bbe-object-types] example shows how to define an object type, and how classes fit it.

## 1. Create the greeting functionality

- A method declaration in an object type has no body: it ends with a semicolon.
- The methods must be `public` in the object type, since they are `public` in the classes: visibility must match exactly.
- `sayHello` can call any method that `Greeter` declares, whatever class the greeter comes from.

## 2. Implement Italian

- Because `Italian` includes `Greeter` with `*Greeter`, the compiler checks that its methods match the ones you declared in task 1.
- `+` joins strings, as in the [Strings concept][concept-strings].

## 3. Implement Portuguese

- This works in the same way as task 2.

## 4. Greet in every language

- A `foreach` loop, from the [Loops concept][concept-loops], can go through the greeters, and the function from task 1 does the work for each one.
- `push` adds a value to the end of an array, as in the [Arrays concept][concept-arrays].

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-object-types]: https://ballerina.io/learn/by-example/object-types/
