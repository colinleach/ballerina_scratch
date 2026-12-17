# About

## The `boolean` type

Ballerina's [boolean][wiki-boolean] type is called `boolean`, and has exactly two values, `true` and `false`.
The [Boolean][ref-bbe-boolean] example shows them in use.

```ballerina
boolean isOpen = true;
final boolean debug = false;
```

## Booleans are not numbers

In some languages, true and false are numbers in disguise.
In C, `0` counts as false and any other number as true, and in Python, `True + 1` is `2`.

In Ballerina, `boolean` and `int` are separate types, and neither is converted to the other.
Each of these is a compile error:

```ballerina
boolean flag = 1;  // error: incompatible types: expected 'boolean', found 'int'
int n = true + 1;  // error: operator '+' not defined for 'boolean' and 'int'
```

Wherever a `boolean` is expected, it must be given one: a number, or any other kind of value, is never treated as true or false.

## Boolean operators

Ballerina has three [logical operators][ref-spec-logical]:

| Operator | Meaning                          | In Python |
| -------- | -------------------------------- | --------- |
| `!`      | `true` if its operand is `false` | `not`     |
| `&&`     | `true` if both operands are true | `and`     |
| `\|\|`   | `true` if either operand is true | `or`      |

They are the same as in C, Java and JavaScript.

```ballerina
!true          // => false
true && false  // => false
true || false  // => true
```

`!` can be repeated: `!!flag` has the same value as `flag`.

Two booleans can also be compared with `==` and `!=`, which the [Conditionals concept][concept-conditionals] covers.
`a != b` is [exclusive or][wiki-xor]: `true` when exactly one of `a` and `b` is `true`.
Ballerina has no other exclusive-or operator for booleans.
`^` and `&` work only on integers, which the [Bitwise Operations concept][concept-bitwise-operations] covers.

Comparing a boolean with `true`, as in `flag == true`, gives the same value as `flag` itself, so just write `flag`.

## Precedence

When an expression has more than one operator, Ballerina applies them in this order:

1. `!`
2. `&&`
3. `||`

So `!` is applied first, and `&&` comes before `||`, as `*` comes before `+` in arithmetic:

```ballerina
true || true && false   // => true
(true || true) && false // => false
!false && false         // => false
```

In the first line, `&&` is applied first, so it means `true || (true && false)`.

The rules are easy to misread, so use parentheses whenever an expression mixes `&&` and `||`.

Comparisons, such as `==` and `<`, are applied before `&&` and `||`, so they need no parentheses inside a boolean expression.

[De Morgan's laws][wiki-de-morgan] help to simplify an expression with `!`: `!(a && b)` is the same as `!a || !b`, and `!(a || b)` is the same as `!a && !b`.

## Short-circuit evaluation

`&&` and `||` use [short-circuit evaluation][wiki-short-circuit], as in C, Java, JavaScript and Python: they evaluate the left operand first, and the right one only if it is needed.

- In `a && b`, if `a` is `false`, the result is `false`, and `b` is never evaluated.
- In `a || b`, if `a` is `true`, the result is `true`, and `b` is never evaluated.

So the left operand can guard the right one.
This expression, which uses comparisons from the [Conditionals concept][concept-conditionals] and division from the [Numbers concept][concept-numbers], never divides by zero:

```ballerina
n != 0 && 100 / n > 5 // => false when n is 0
```

Without the guard, `100 / 0` would stop the program with an error.

## Functions with boolean results

A function can return a `boolean`, just as it returns an `int` in the [Basics concept][concept-basics]:

```ballerina
public function canVote(boolean isAdult, boolean isCitizen) returns boolean {
    return isAdult && isCitizen;
}
```

```ballerina
canVote(true, true)  // => true
canVote(true, false) // => false
```

A name that reads as a yes-or-no question, such as `isAdult`, `hasKey` or `canVote`, makes the meaning of a boolean clear.

[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-bitwise-operations]: https://exercism.org/tracks/ballerina/concepts/bitwise-operations
[ref-bbe-boolean]: https://ballerina.io/learn/by-example/boolean/
[ref-spec-logical]: https://ballerina.io/spec/lang/2024R1/#section_6.31
[wiki-boolean]: https://en.wikipedia.org/wiki/Boolean_data_type
[wiki-short-circuit]: https://en.wikipedia.org/wiki/Short-circuit_evaluation
[wiki-xor]: https://en.wikipedia.org/wiki/Exclusive_or
[wiki-de-morgan]: https://en.wikipedia.org/wiki/De_Morgan%27s_laws
