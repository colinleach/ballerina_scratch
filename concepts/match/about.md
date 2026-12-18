# About

The `match` statement chooses what to do by comparing a value with a list of *patterns*.
It is Ballerina's counterpart of the `switch` statement of C, Java and JavaScript, and of the `match` statement of Python, though it differs from all of them.
The [Match statement][ref-bbe-match] example gives a short tour.

## The `match` statement

```ballerina
function cardValue(string card) returns int {
    match card {
        "ace" => {
            return 11;
        }
        "ten"|"jack"|"queen"|"king" => {
            return 10;
        }
        "two" => {
            return 2;
        }
        _ => {
            return 0;
        }
    }
}
```

The value after `match`, here `card`, is evaluated once.
Then each *match clause* is tried in order: a pattern, `=>`, and a block, whose braces are required.
The block of the first clause whose pattern matches runs, and the `match` statement is finished.

Unlike `switch` in C, Java and JavaScript, there is no falling through from one clause into the next, so no `break` is needed.
And unlike `switch` in modern Java, or `match` in Rust and `when` in Kotlin,
 `match` is only a statement, never an expression: `int v = match card { ... };` is a syntax error.
To get a value from a `match`, return it from each clause, as above, or assign it to a variable declared before the `match`.

If no pattern matches, nothing happens: a `match` need not handle every possible value.
But in a function that returns a value, the compiler checks that every path returns, so a `match` without a `_` clause is usually followed by a `return`:

```ballerina
function bonus(int level) returns int {
    match level {
        1 => {
            return 10;
        }
        2 => {
            return 25;
        }
    }
    return 0;
}
```

## Constant patterns

The simplest pattern is a value written in the code, such as `"ace"`, `21`, `2.5`, `true` or `()`, the nil value of the [Nil concept][concept-nil].
It matches a value equal to it, as `==` would.

A constant declared with `const` can be used as a pattern too:

```ballerina
const int BLACKJACK = 21;

match score {
    BLACKJACK => {
        // ...
    }
}
```

A variable cannot: a name in a pattern must be a constant, unless it is part of a binding pattern, as below.
Naming a variable in a pattern is a compile error: the compiler reports that the variable `should be declared as constant`.

## Alternatives with `|`

Several patterns joined with `|` match if any of them does:

```ballerina
match day {
    "Saturday"|"Sunday" => {
        // the weekend
    }
    _ => {
        // a weekday
    }
}
```

## The wildcard `_`

`_` matches any value, so it suits a last clause for everything not matched before.
A clause after `_` can never be reached, and the compiler warns: `unreachable pattern`.
It gives the same warning for a pattern that repeats an earlier one.

## Binding patterns and match guards

`var name` matches any value, and binds it to `name`, a new variable that exists only in that clause.
`var` in place of a type lets the compiler work the type out.

A *match guard*, `if` followed by a condition, can follow any pattern.
The clause then matches only if the pattern matches and the condition is `true`:

```ballerina
function advice(int score) returns string {
    match score {
        21 => {
            return "blackjack";
        }
        var s if s >= 17 => {
            return "stand";
        }
        var s if s >= 12 && s <= 16 => {
            return "it depends";
        }
        _ => {
            return "hit";
        }
    }
}
```

The guard can use any variable in scope, not only the one bound by the pattern.
The [Match guard][ref-bbe-match-guard] example shows more.

With guards, a `match` statement can do the work of a chain of `if` and `else if`.
Use whichever reads better: `match` suits choosing among values, and `if` suits a series of unrelated conditions.

## Matching structure

Patterns can also take apart a structured value, and bind its parts to names.
For example, a *list binding pattern*, in square brackets, matches an array or a tuple of the right length, as in the [Tuples concept][concept-tuples]:

```ballerina
function position(int x, int y) returns string {
    match [x, y] {
        [0, 0] => {
            return "origin";
        }
        [0, _] => {
            return "on the y axis";
        }
        [var a, var b] if a == b => {
            return "on the diagonal";
        }
        _ => {
            return "elsewhere";
        }
    }
}
```

Mapping patterns, in braces, do the same for records and maps.
The [Binding patterns in match statement][ref-bbe-binding-patterns] example shows both, and the [language specification][ref-spec-match-patterns] gives every kind of pattern.

[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-binding-patterns]: https://ballerina.io/learn/by-example/binding-patterns-in-match-statement/
[ref-bbe-match]: https://ballerina.io/learn/by-example/match-statement/
[ref-bbe-match-guard]: https://ballerina.io/learn/by-example/match-guard-in-match-statement/
[ref-spec-match-patterns]: https://ballerina.io/spec/lang/2024R1/#section_7.20.1
