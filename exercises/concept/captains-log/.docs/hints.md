# Hints

## General

- The functions are in the `ballerina/random` module, which needs an `import` at the top of the file.
- The [Random numbers][ref-bbe-random] example shows both of the module's functions.
- `random:createIntInRange` does not include the end of its range in its results.
- Most of the functions return an error type, so that `check`, from the [Errors concept][concept-errors], can pass on an error from `random:createIntInRange`.

## 1. Generate a random planet

- An array of the planetary classes, and a random index into it, gives a random class.

## 2. Generate a random starship registry number

- A random `int` from the right range, put into a string template, as in the [String Templates concept][concept-string-templates], gives the registry number.
- Check that 9999 can be chosen, but not 10000.

## 3. Generate a random stardate

- A random `float` from 0.0 up to 1.0 can be multiplied to cover a range of 1000, and then moved up to the right start.

## 4. Generate a rounded stardate

- A stardate with one decimal place is a whole number of tenths.
- Choose a random `int` number of tenths, then convert it to a `float`, as in the [Numbers concept][concept-numbers], and divide it by 10.
- Both 41000.0 and 42000.0 must be possible.

## 5. Pick some random starships

- Changing an array that was passed to a function changes the caller's array too, as in the [Arrays concept][concept-arrays], so copy the starships into a new array first.
- Removing each starship from the copy once it has been chosen makes sure that no starship is chosen twice.
- The range of random indexes gets smaller as starships are removed.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[ref-bbe-random]: https://ballerina.io/learn/by-example/random-numbers/
