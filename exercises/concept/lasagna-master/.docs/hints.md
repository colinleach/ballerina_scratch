# Hints

## General

- The [Default values for function parameters][ref-bbe-default-values] and [Rest parameters][ref-bbe-rest-parameters] examples show the two kinds of parameter that this exercise needs.

## 1. Estimate the preparation time

- Inside the function, `averageTime` is an ordinary `int`: it holds either the argument or the default value.
- The number of layers is the length of the array.

## 2. Compute the amounts of noodles and sauce needed

- Inside the function, a rest parameter is an array, so you can loop over it with `foreach`, as in the [Loops concept][concept-loops].
- Keep a count of noodles and an amount of sauce in two local variables.
- A tuple literal is written in square brackets, as in the [Tuples concept][concept-tuples].

## 3. Add the secret ingredient

- An array passed to a function is shared with the caller, as in the [Arrays concept][concept-arrays], so assigning to a member of `myList` changes the caller's array.
- The last member of an array is at the index one less than its length.

## 4. Scale the recipe

- Build a new array, starting from `[]`, and `push` each scaled amount onto it.
- A `float` can be multiplied or divided by an `int` without converting it, as in the [Numbers concept][concept-numbers].

## 5. Plan the lasagna

- A call to `preparationTime` can leave out the average time, to use its default value.
- `quantities` takes separate arguments, but the layers are in an array: the introduction shows how to pass an array's members to a rest parameter.
- A tuple's members can be taken apart into variables, as in the [Tuples concept][concept-tuples].


[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-default-values]: https://ballerina.io/learn/by-example/default-values-for-function-parameters/
[ref-bbe-rest-parameters]: https://ballerina.io/learn/by-example/rest-parameters/
