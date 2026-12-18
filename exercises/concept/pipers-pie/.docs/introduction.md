# Introduction

## Recursion

A *recursive* function is one that calls itself.
Some problems are defined in terms of a smaller version of themselves, and recursion lets the code follow the definition.
Ballerina needs nothing special for recursion: any function can call itself.

### Base cases and recursive cases

Every recursive function needs:

- a *base case*, which returns an answer directly, without calling the function again;
- a *recursive case*, which calls the function again on a smaller problem, one step closer to the base case.

The sum of the integers from 1 to `n` is `0` when `n` is `0`, and otherwise `n` plus the sum from 1 to `n - 1`:

```ballerina
function sumTo(int n) returns int {
    if n == 0 {
        return 0; // base case
    }
    return n + sumTo(n - 1); // recursive case
}

sumTo(4) // => 10
```

`sumTo(4)` unfolds like this.
These lines are not code: they show the steps of the calculation.

```text
sumTo(4)
4 + sumTo(3)
4 + (3 + sumTo(2))
4 + (3 + (2 + sumTo(1)))
4 + (3 + (2 + (1 + sumTo(0))))
4 + (3 + (2 + (1 + 0)))
10
```

Each call waits for the one it made to return, then finishes its own addition.

### Going too deep

Each recursive call must get closer to a base case.
`sumTo(-1)` calls `sumTo(-2)`, then `sumTo(-3)`, and so on, and never reaches 0.

Each call that has not yet returned takes some memory, on the *call stack*.
Recursion that goes too deep fills it, and the program stops with a `StackOverflow` error.
In Ballerina 2201.13, a few thousand calls deep is safe, but ten thousand may not be, so use recursion where the depth stays small.

Values that grow quickly, such as factorials, can also overflow an `int`, from the [Numbers concept][concept-numbers]: an `int` holds values up to 9,223,372,036,854,775,807, and a calculation that goes past that stops the program with a `NumberOverflow` error.

[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
