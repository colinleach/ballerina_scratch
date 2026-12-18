# Introduction

## Randomness

Ballerina's standard library has a small module for random numbers, `ballerina/random`.
Unlike the functions on strings and arrays, which are always available, it must be imported at the top of the file:

```ballerina
import ballerina/random;
```

An import that is never used is a compile error, so add it only when you use the module.

### Random floats

`random:createDecimal()` returns a random `float` from 0.0 up to, but not including, 1.0.
Despite its name, it returns a `float`, not a `decimal`.

To get a `float` in another range, multiply and add:

```ballerina
float temperature = 15.0 + random:createDecimal() * 10.0; // from 15.0 up to 25.0
```

### Random integers

`random:createIntInRange(start, end)` returns a random `int` from `start` up to, but *not including*, `end`:

```ballerina
int die = check random:createIntInRange(1, 7); // 1, 2, 3, 4, 5 or 6
```

To include `end`, add 1 to it.

The result type is `int|random:Error`, since there are no numbers to choose from if `end` is not greater than `start`.
`check`, from the [Errors concept][concept-errors], passes the error on, so a function that uses it returns an error type too.

### Random choices

A random index picks a random member of an array, from the [Arrays concept][concept-arrays]:

```ballerina
string[] colors = ["red", "green", "blue"];
string color = colors[check random:createIntInRange(0, colors.length())];
```

The end of the range is the array's length, which is one more than its last index.

Each run gives different numbers, and the module has no way to repeat a sequence.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
