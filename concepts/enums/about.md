# About

An *enumeration*, or *enum*, names a fixed set of values, such as the days of the week, the suits of a deck of cards, or the levels of a log.
The [Enumerations][ref-bbe-enumerations] example gives a short tour, and the [language specification][ref-spec-enum] has the details.

## Declaring an enum

An enum is declared at the top level of a module, with `enum`, a name, and its *members* in braces:

```ballerina
enum Suit {
    CLUBS,
    DIAMONDS,
    HEARTS,
    SPADES
}
```

Like a type, an enum's name is in PascalCase.
Its members are constants, so by convention their names are in capital letters, as for `const` in the [Basics concept][concept-basics].
As with other declarations, `public enum` makes it usable outside its module.

## Members are string constants

Unlike in Java and C#, where enum values are objects or integers, each member of a Ballerina enum is a string constant.
By default, its value is its own name:

```ballerina
Suit s = HEARTS;
s == "HEARTS" // => true
HEARTS.length() // => 6
```

A member is used by its name alone: `HEARTS`, not `Suit.HEARTS`, which is a compile error.
So each member's name belongs to the whole module, and two enums cannot have members with the same name and different values.

Since a member is a `string`, it can be used wherever a `string` can, as in `"Suit: " + s`.

## Explicit values

A member can be given a different value, which must also be a string, with `=`:

```ballerina
enum LogLevel {
    TRACE = "TRC",
    DEBUG = "DBG",
    INFO = "INF",
    UNKNOWN
}

TRACE   // => "TRC"
UNKNOWN // => "UNKNOWN", its name
```

The value can be any constant expression that gives a string, such as another constant joined with `+`.
Two members can have the same value, in which case they are equal; this is rarely useful.

Explicit values are useful when the values come from outside the program, such as codes in a file or a message, while the names stay readable in the code.

## An enum is a union of singleton types

An enum declaration is short for a group of `const` declarations and a union type, from the [Union Types concept][concept-union-types].
The `Suit` enum above means the same as:

```ballerina
const CLUBS = "CLUBS";
const DIAMONDS = "DIAMONDS";
const HEARTS = "HEARTS";
const SPADES = "SPADES";

type Suit CLUBS|DIAMONDS|HEARTS|SPADES;
```

Each constant is also a *singleton type*, a type with only one value, so `Suit` is the type whose only values are those four strings, like the `"on"|"off"` type in the [Union Types concept][concept-union-types].
The [Singleton types][ref-bbe-singleton-types] example has more.

This explains how enums behave:

- A `Suit` value is a `string`, so it can be assigned to a `string` variable.
- A `string` is not a `Suit`, since it might hold any string: `Suit s = name;` is a compile error, even if `name` happens to be `"HEARTS"`.
  A string literal that is one of the values is allowed, as in `Suit s = "HEARTS";`.
- The `is` test checks whether a string is one of the values, and narrows its type:

  ```ballerina
  function toSuit(string name) returns Suit? {
      if name is Suit {
          return name; // name is a Suit here
      }
      return ();
  }

  toSuit("SPADES") // => SPADES
  toSuit("spades") // => (), since the values are case-sensitive
  ```

- A type cast, `<Suit>name`, also converts a string, but panics if it is not one of the values.

## Matching an enum

The `match` statement, from the [Match concept][concept-match], works with enum members, since they are constants:

```ballerina
function color(Suit suit) returns string {
    match suit {
        HEARTS|DIAMONDS => {
            return "red";
        }
        _ => {
            return "black";
        }
    }
}
```

Ballerina 2201.13 does not check that a `match` covers every member, as Rust and Swift do, and as Java does for a `switch` expression on an enum.
Even with a clause for every member, a function that returns a value needs a final `_` clause or a `return` after the `match`, or it is a compile error, `this function must return a result`.
So when a member is added to an enum, the compiler does not point out the `match` statements that need a new clause.

## Enums compared with other approaches

An enum is usually clearer than plain strings or numbers for a fixed set of values:

- the type says which values are allowed, so the compiler rejects a misspelled one;
- the members' names document what each value means;
- the values are still strings, so they print, compare and convert to JSON without extra work.

A union of string literals, as in the [Union Types concept][concept-union-types], does the same job without constants for each value.
An enum is the better choice when the values are used by name throughout the code.

[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-match]: https://exercism.org/tracks/ballerina/concepts/match
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-enumerations]: https://ballerina.io/learn/by-example/enumerations/
[ref-bbe-singleton-types]: https://ballerina.io/learn/by-example/singleton-types/
[ref-spec-enum]: https://ballerina.io/spec/lang/2024R1/#section_8.9
