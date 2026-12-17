# About

Conditionals choose what a program does next, from the result of a test.
Ballerina has the `if` statement, the conditional expression `? :`, and the `match` statement of the [Match concept][concept-match].
The tests are usually comparisons, which give a `boolean`, as in the [Booleans concept][concept-booleans].

## Comparison operators

| Operator | Meaning                  | Example  | Result  |
| -------- | ------------------------ | -------- | ------- |
| `==`     | equal to                 | `3 == 3` | `true`  |
| `!=`     | not equal to             | `3 != 3` | `false` |
| `<`      | less than                | `2 < 3`  | `true`  |
| `<=`     | less than or equal to    | `3 <= 3` | `true`  |
| `>`      | greater than             | `2 > 3`  | `false` |
| `>=`     | greater than or equal to | `2 >= 3` | `false` |

The [Binary operators][ref-bbe-binary-operators] example shows them in use, and the language specification defines them precisely, as [equality][ref-spec-equality] and [relational][ref-spec-relational] expressions.

`<`, `<=`, `>` and `>=` work on numbers, and on other *ordered* types.
Booleans are ordered, with `false < true`, and strings are compared as the [Strings concept][concept-strings] describes.

### Comparing different types

Both operands must have the same type.
As with `+` and `-` in the [Numbers concept][concept-numbers], an `int` is never converted to a `float` for a comparison, and even a literal is not converted:

```ballerina
int count = 2;
float price = 2.0;

count == price // compile error: operator '==' not defined for 'int' and 'float'
price == 2     // compile error: operator '==' not defined for 'float' and 'int'
price == 2.0   // => true
```

Convert one operand first, with `<float>` or `<int>`, or write the literal as a `float`.

### Comparing floats

Because floating-point numbers are approximate, testing two calculated `float` values for equality is risky:

```ballerina
0.1 + 0.2 == 0.3 // => false
```

Instead, test whether the difference is small enough:

```ballerina
float:abs((0.1 + 0.2) - 0.3) < 1e-9 // => true
```

Ballerina's `==` treats `-0.0` and `0.0` as equal, as [IEEE 754][wiki-ieee754] does.
But it also treats NaN as equal to itself, which IEEE 754 does not.
So in Ballerina `float:NaN == float:NaN` is `true`, unlike in C, Java, JavaScript and Python.
`float:isNaN(x)` tests for NaN directly.
Ordering comparisons with NaN, such as `float:NaN < 1.0`, are always `false`.

### `===` and `!==`

Ballerina also has `===` and `!==`, which test for *exact* equality.
For `int` and `boolean` values they mean the same as `==` and `!=`.
They differ for `-0.0`, which `===` treats as unequal to `0.0`, and for structured values, such as arrays and records, where `===` tests whether two values are the same value in memory, while `==` compares their contents.
Use `==` unless you need this difference.

### Combining comparisons

Comparisons are done before `&&` and `||`, so they combine without parentheses:

```ballerina
int speed = 6;
speed >= 5 && speed <= 8 // => true
```

Unlike in Python, comparisons cannot be chained: `1 < speed < 10` is a compile error, since `1 < speed` is a `boolean`, which cannot be compared with `10`.
Write `1 < speed && speed < 10` instead.

`!` is done before any comparison, so negating a comparison needs parentheses: `!(speed < 5)`.
Usually the opposite comparison, `speed >= 5`, reads better.

## The `if` statement

An `if` statement runs a block only when its condition is `true`, and an optional `else` block when it is `false`.
`else if` tests further conditions, in order, and only the first block whose condition is `true` runs:

```ballerina
function successRate(int speed) returns float {
    if speed == 0 {
        return 0.0;
    } else if speed <= 4 {
        return 1.0;
    } else if speed <= 8 {
        return 0.9;
    } else {
        return 0.77;
    }
}

successRate(0) // => 0.0
successRate(6) // => 0.9
```

The [If statement][ref-bbe-if-statement] example shows more.

A few rules differ from other languages:

- The braces are required, even around a single statement, as in Go, and unlike C, Java and JavaScript.
- Parentheses around the condition are allowed, but not needed, and `bal format` leaves them as written.
- The condition must be a `boolean`.
  As in Java, and unlike C, JavaScript and Python, a number is not treated as `true` or `false`: `if count { ... }` is a compile error.

### Blocks and scope

A variable declared inside a block exists only in that block:

```ballerina
if speed > 8 {
    int penalty = 100;
}
// penalty is undefined here
```

To set a variable in the branches of an `if`, declare it before the `if`.
The compiler checks that every path assigns it before it is used:

```ballerina
int points;
if score >= 50 {
    points = 1;
} else {
    points = 0;
}
```

Without the `else`, using `points` afterwards is a compile error: `variable 'points' may not have been initialized`.

### Returning from every path

A function that returns a value must return on every path through it.
If an `if` with no `else` is the last statement, the compiler reports `this function must return a result`, even if you know that one of the conditions is always `true`.

A common pattern returns early from the special cases, then handles the usual case after the `if`, without an `else`:

```ballerina
function absolute(int n) returns int {
    if n < 0 {
        return -n;
    }
    return n;
}
```

A statement after a block that always returns, such as one after an `if` whose every branch returns, is a compile error: `unreachable code`.

## The conditional expression

The *conditional expression* `condition ? a : b` gives `a` if the condition is `true`, and `b` if it is `false`, as in C, Java and JavaScript:

```ballerina
int x = 5;
int y = 9;
int larger = x > y ? x : y; // => 9
```

Only the chosen value is evaluated.

Conditional expressions can be nested, as in `x > 0 ? (x > 3 ? 2 : 1) : 0`, but an `if` statement is usually clearer.

Ballerina has a second conditional expression, `a ?: b`, which chooses a default when a value is nil, and belongs to the [Nil concept][concept-nil].

[concept-booleans]: https://exercism.org/tracks/ballerina/concepts/booleans
[concept-match]: https://exercism.org/tracks/ballerina/concepts/match
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-binary-operators]: https://ballerina.io/learn/by-example/binary-operators/
[ref-bbe-if-statement]: https://ballerina.io/learn/by-example/if-statement/
[ref-spec-equality]: https://ballerina.io/spec/lang/2024R1/#section_6.29
[ref-spec-relational]: https://ballerina.io/spec/lang/2024R1/#section_6.27
[wiki-ieee754]: https://en.wikipedia.org/wiki/IEEE_754
