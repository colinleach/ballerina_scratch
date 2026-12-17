# About

Ballerina has two loop statements:

- `foreach`, which goes through the members of an array, a range of integers, or another sequence;
- `while`, which repeats while a condition is `true`.

The [Foreach statement][ref-bbe-foreach] and [While statement][ref-bbe-while] examples show both.

## `foreach`

### Over an array

`foreach` runs its block once for each member of an array, in order:

```ballerina
int[] counts = [2, 5, 0, 7];
int total = 0;
foreach int count in counts {
    total += count;
}
total // => 14
```

The type of the loop variable can be written as `var`, to let the compiler work it out: `foreach var count in counts`.

The loop variable is *final*: assigning to it, as in `count = 0;`, is a compile error, `cannot assign a value to final 'count'`.
To change the members of an array, loop through its indexes and assign by index:

```ballerina
foreach int i in 0 ..< counts.length() {
    counts[i] += 1;
}
counts // => [3, 6, 1, 8]
```

The loop variable exists only inside the loop.

### Over a range

A range expression gives a sequence of integers:

| Range     | Integers              | Example    | Gives      |
| --------- | --------------------- | ---------- | ---------- |
| `a ..< b` | from `a` to `b - 1`   | `0 ..< 3`  | 0, 1, 2    |
| `a ... b` | from `a` to `b`       | `1 ... 3`  | 1, 2, 3    |

`..<` matches the indexes of an array, and the way `substring` and `slice` treat their end positions.
A range whose end comes before its start is empty, so `5 ..< 5` and `3 ... 1` give nothing.
A range always counts up by one; to step by more, or count down, use `while`.

### Over other sequences

`foreach` also goes through strings, one character at a time, as the [Code Points concept][concept-code-points] shows, and through maps and tables, as the [Maps concept][concept-maps] and the [Tables concept][concept-tables] show.

To have both the index and the member of an array, loop over `enumerate()`, which gives pairs that the [Tuples concept][concept-tuples] explains:

```ballerina
foreach [int, int] [i, count] in counts.enumerate() {
    // i is the index, count the member
}
```

## `while`

A `while` loop tests its condition before each turn, and stops as soon as it is `false`:

```ballerina
int n = 1;
while n < 100 {
    n *= 3;
}
n // => 243
```

If the condition is `false` to start with, the block never runs.
Like the condition of an `if`, it must be a `boolean`, and the braces are required.

Ballerina has no `do ... while` loop, and no C-style `for (init; condition; step)` loop.
A loop that steps by more than one uses `while`:

```ballerina
int[] days = [2, 5, 0, 7, 4];
int i = 0;
while i < days.length() {
    days[i] += 1;
    i += 2;
}
days // => [3, 5, 1, 7, 5]
```

Make sure that the condition eventually becomes `false`: forgetting `i += 2` gives a loop that never ends.

## `break` and `continue`

`break` leaves the innermost loop at once, as the [Break statement][ref-bbe-break] example shows.
`continue` skips the rest of the block, and goes on to the next turn of the innermost loop, as the [Continue statement][ref-bbe-continue] example shows:

```ballerina
int sumOfOdds = 0;
foreach int x in 1 ... 10 {
    if x % 2 == 0 {
        continue;
    }
    sumOfOdds += x;
}
sumOfOdds // => 25

int k = 0;
while true {
    k += 1;
    if k == 4 {
        break;
    }
}
k // => 4
```

`while true` with a `break` suits a loop whose exit test falls in the middle of the block.

A `return` inside a loop leaves the loop and the function together, which is often the clearest way to stop a search:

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

## Compound assignment

A compound assignment combines an operator with `=`:

| Statement | Means        |
| --------- | ------------ |
| `x += y`  | `x = x + y`  |
| `x -= y`  | `x = x - y`  |
| `x *= y`  | `x = x * y`  |
| `x /= y`  | `x = x / y`  |

There are also compound assignments for the bitwise operators of the [Bitwise Operations concept][concept-bitwise-operations], such as `<<=` and `|=`.
Unlike in C, Java, JavaScript and Python, there is no `%=`: write `x = x % y`.

Ballerina has no `++` or `--` operators, as C, Java and JavaScript have: write `x += 1`.

`+=` also joins strings, as in the [Strings concept][concept-strings], and it works on an array member, as in `counts[i] += 1`.

## Loops and library functions

Many loops over arrays can be replaced by a library function.
For example, `int:sum` adds up integers, and with `...` it adds up the members of an array:

```ballerina
int:sum(...counts) // => 18
```

The [Higher-Order Functions concept][concept-higher-order-functions] and the [Query Expressions concept][concept-query-expressions] show more ways to work through an array without writing the loop out.

[concept-bitwise-operations]: https://exercism.org/tracks/ballerina/concepts/bitwise-operations
[concept-code-points]: https://exercism.org/tracks/ballerina/concepts/code-points
[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[concept-tables]: https://exercism.org/tracks/ballerina/concepts/tables
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-break]: https://ballerina.io/learn/by-example/break-statement/
[ref-bbe-continue]: https://ballerina.io/learn/by-example/continue-statement/
[ref-bbe-foreach]: https://ballerina.io/learn/by-example/foreach-statement/
[ref-bbe-while]: https://ballerina.io/learn/by-example/while-statement/
