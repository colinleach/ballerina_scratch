# Introduction

## Conditionals

Conditionals choose what a program does next, from the result of a test, usually a comparison.

### Comparison operators

Ballerina has the usual comparison operators, which give a `boolean`, as in the [Booleans concept][concept-booleans]:

| Operator | Meaning                  | Example  | Result  |
| -------- | ------------------------ | -------- | ------- |
| `==`     | equal to                 | `3 == 3` | `true`  |
| `!=`     | not equal to             | `3 != 3` | `false` |
| `<`      | less than                | `2 < 3`  | `true`  |
| `<=`     | less than or equal to    | `3 <= 3` | `true`  |
| `>`      | greater than             | `2 > 3`  | `false` |
| `>=`     | greater than or equal to | `2 >= 3` | `false` |

Both operands must have the same type: as with `+` and `-` in the [Numbers concept][concept-numbers], comparing an `int` with a `float` is a compile error.
This holds even for a number written directly: if `price` is a `float`, `price == 2` is a compile error, so write `price == 2.0`.
Convert a variable first, with `<float>` or `<int>`.


Comparisons are done before `&&` and `||`, so they combine without parentheses:

```ballerina
int speed = 6;
speed >= 5 && speed <= 8 // => true
```

### The `if` statement

An `if` statement runs a block of code only when a condition is `true`:

```ballerina
int penalty = 0;
if speed > 8 {
    penalty = 100;
}
```

The condition must be a `boolean`, and the braces are required, even around a single statement.
Parentheses around the condition are allowed, but not needed.

An `else` block runs when the condition is `false`, and `else if` tests further conditions in turn:

```ballerina
function fuelUse(int speed) returns float {
    if speed == 0 {
        return 0.0;
    } else if speed <= 4 {
        return 1.5;
    } else {
        return 2.5;
    }
}

fuelUse(0) // => 0.0
fuelUse(4) // => 1.5
fuelUse(7) // => 2.5
```

Only the first block whose condition is `true` runs.

A function that returns a value must return on every path through it.
If the function ends with an `if` that has no `else`, nothing is returned when every condition is `false`, so the compiler reports `this function must return a result`.

### The conditional expression

The *conditional expression* `condition ? a : b` gives `a` if the condition is `true`, and `b` if it is `false`:

```ballerina
int x = 5;
int y = 9;
int larger = x > y ? x : y; // => 9
```

It suits choosing between two short values; for anything longer, an `if` statement is clearer.

[concept-booleans]: https://exercism.org/tracks/ballerina/concepts/booleans
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
