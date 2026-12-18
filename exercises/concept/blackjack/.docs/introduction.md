# Introduction

## Match

The `match` statement compares a value with a list of *patterns*, and runs the block of the first pattern that matches:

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

cardValue("ace")   // => 11
cardValue("queen") // => 10
cardValue("joker") // => 0
```

Each *match clause* is a pattern, `=>`, and a block in braces.
The patterns are tried in order, and only the block of the first one that matches runs: there is no "falling through" to the next clause, and no `break` is needed.

### Patterns

- A value written in the code, such as `"ace"`, `21` or `true`, matches a value equal to it.
  A constant declared with `const` can be used in the same way.
- Several patterns joined with `|` match if any one of them does.
- `_` matches anything, so it suits a last clause that handles every other case.

If no pattern matches, no block runs.
In a function that returns a value, a `match` with no `_` clause is usually followed by a `return`, or the compiler reports `this function must return a result`.

### Match guards

`var name` matches any value, and gives it a name for the rest of the clause.
`var` in place of a type lets the compiler work the type out, here from the value being matched.
An `if` after the pattern, a *match guard*, adds a condition that must also be `true`:

```ballerina
function advice(int score) returns string {
    match score {
        21 => {
            return "blackjack";
        }
        var s if s >= 17 => {
            return "stand";
        }
        _ => {
            return "hit";
        }
    }
}

advice(21) // => "blackjack"
advice(18) // => "stand"
advice(12) // => "hit"
```

A guard can follow any pattern, not only `var`: `21 if dealer < 10 => {...}` matches 21 only when `dealer` is below 10.

A match guard can test anything in scope, not only the matched value.
