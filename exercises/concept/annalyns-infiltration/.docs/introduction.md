# Introduction

## Booleans

### The `boolean` type

Ballerina's type for true-or-false values is `boolean`.
It has exactly two values, `true` and `false`:

```ballerina
boolean isOpen = true;
boolean isFinished = false;
```

### Boolean operators

There are three boolean operators.

`&&` is "and": its result is `true` only if the expressions on *both* sides are `true`.

```ballerina
true && true  // => true
true && false // => false
```

`||` is "or": its result is `true` if the expression on *either* side is `true`.

```ballerina
true || false  // => true
false || false // => false
```

`!` is "not": it turns `true` into `false`, and `false` into `true`.

```ballerina
!true  // => false
!false // => true
```

### Precedence

In an expression with more than one operator, `!` is applied first, then `&&`, then `||`, just as `*` comes before `+` in arithmetic:

```ballerina
true || true && false   // => true
(true || true) && false // => false
```

In the first line, `&&` is applied first, so it means `true || (true && false)`.

The rules are easy to misread, so use parentheses to make your meaning clear.

### Functions with boolean results

A function can take `boolean` parameters and return a `boolean` result, just as it does with `int` values:

```ballerina
public function canVote(boolean isAdult, boolean isCitizen) returns boolean {
    return isAdult && isCitizen;
}
```

```ballerina
canVote(true, true)  // => true
canVote(true, false) // => false
```

A name that reads as a yes-or-no question, such as `isAdult` or `canVote`, makes the meaning of a boolean clear.
