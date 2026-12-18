# Introduction

## Loops

Ballerina has two loops: `foreach`, which goes through the members of a sequence, and `while`, which repeats while a condition is `true`.

### `foreach` over an array

`foreach` runs its block once for each member of an array, from the first to the last:

```ballerina
int[] counts = [2, 5, 0, 7];
int total = 0;
foreach int count in counts {
    total += count;
}
total // => 14
```

The loop variable, here `count`, is set to each member in turn.
It cannot be assigned: to change the array, assign to its members by index, as in the [Arrays concept][concept-arrays].

### Compound assignment

`total += count` is short for `total = total + count`.
There are also `-=`, `*=` and `/=`, but no `%=`.
Compound assignment also works on an array member, as in `counts[i] += 1`.


Ballerina has no `++` or `--`: write `n += 1` instead.

### `foreach` over a range

`foreach` also goes through a range of integers:

- `a ..< b` runs from `a` up to, but not including, `b`;
- `a ... b` runs from `a` to `b`, including `b`.

```ballerina
foreach int i in 0 ..< 3 {
    // i is 0, then 1, then 2
}

foreach int i in 1 ... 3 {
    // i is 1, then 2, then 3
}
```

A range is the way to loop through the indexes of an array, `0 ..< counts.length()`, or through part of it.
If the end of the range comes before the start, the block never runs.

Ballerina has no C-style loop, `for (int i = 0; i < n; i++)`.

### `while`

A `while` loop repeats its block as long as its condition is `true`.
The condition is tested before each run, so if it is `false` at the start, the block never runs:

```ballerina
int i = 0;
while i < counts.length() {
    counts[i] = 0;
    i += 2;
}
counts // => [0, 5, 0, 7]
```

`while` suits a loop that does not simply go through a sequence, such as one that steps by more than one.

### `break` and `continue`

In either kind of loop, `break` leaves the loop at once, and `continue` skips the rest of the block and goes on to the next turn.

A `return` inside a loop leaves both the loop and the function:

```ballerina
function hasSeven(int[] numbers) returns boolean {
    foreach int n in numbers {
        if n == 7 {
            return true;
        }
    }
    return false;
}
```

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
