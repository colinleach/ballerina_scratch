# Introduction

## Enums

An *enumeration*, or *enum*, names a fixed set of values, such as the suits of a deck of cards.
It is declared outside any function, with `enum`, a name, and its *members* in braces.
An enum that `public` functions take or return is declared `public enum`, as in the exercise.

```ballerina
enum Suit {
    CLUBS,
    DIAMONDS,
    HEARTS,
    SPADES
}
```

### Members are string constants

Each member of an enum is a string constant, whose value is its own name unless it is given another:

```ballerina
Suit s = HEARTS;
s == "HEARTS" // => true
```

A member is used by its name alone: `HEARTS`, not `Suit.HEARTS`.
Since a member is a `string`, it can be used wherever a `string` can, such as with `+`.

A member can be given a different string value with `=`:

```ballerina
enum Direction {
    NORTH = "N",
    SOUTH = "S",
    EAST = "E",
    WEST = "W"
}

NORTH // => "N"
```

A member without `=` keeps its name as its value, even when other members of the same enum have explicit values.

### An enum is a union

An enum is short for a constant for each member, and a union of their values, like the `"on"|"off"` type in the [Union Types concept][concept-union-types].
So `Suit` is the type whose only values are the strings `"CLUBS"`, `"DIAMONDS"`, `"HEARTS"` and `"SPADES"`.

A `string` variable cannot be assigned to a `Suit` directly, since it might hold any string.
The `is` test checks whether a string is one of the enum's values, and narrows its type:

```ballerina
string name = "SPADES";
if name is Suit {
    Suit suit = name; // allowed: name is a Suit here
}
```

### Matching an enum

The members are constants, so a `match` statement, from the [Match concept][concept-match], can test for them:

```ballerina
function isRed(Suit suit) returns boolean {
    match suit {
        HEARTS|DIAMONDS => {
            return true;
        }
        _ => {
            return false;
        }
    }
}
```

The compiler does not check that a `match` covers every member.
A function that returns a value from inside a `match` needs a final `_` clause, or a `return` after the `match`, even when every member has a clause.

[concept-match]: https://exercism.org/tracks/ballerina/concepts/match
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
