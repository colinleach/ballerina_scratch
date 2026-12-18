# Introduction

## Union Types

A *union type* allows values of any of several types.
It is written with `|` between the types:

```ballerina
int|float amount = 5;
amount = 2.5; // also allowed
```

You have met one already: `int?`, from the [Nil concept][concept-nil], is short for the union `int|()`.

### Testing and narrowing

A value of a union type can be used only in ways that suit every type in the union.
For example, `amount + 1` is a compile error: `amount` might be a `float`, and `+` cannot add an `int` to a `float`.

`is` tests which type a value has, and after the test the compiler *narrows* the variable to that type, just as with nil:

```ballerina
function toFloat(int|float amount) returns float {
    if amount is int {
        return <float>amount; // here, amount is an int
    }
    return amount;            // here, amount is a float
}
```

`is` can also test for a union, as in `item is int|float`, and for a record type, by its name.

### Naming a union

A `type` definition can give a union a name:

```ballerina
public type Id int|string;
```

A union can also list single values, which makes a type with only those values:

```ballerina
public type Switch "on"|"off";

Switch s = "on";
s = "dim"; // compile error: incompatible types: expected 'Switch', found 'string'
```

### Values of any type

`anydata` is a built-in type that includes every kind of plain data: nil, booleans, numbers, strings, and arrays and records of them.
A function that takes `anydata` can be given almost anything, and uses `is` to find out what it has:

```ballerina
type Point record {|
    int x;
    int y;
|};

function describe(anydata item) returns string {
    if item is string {
        return "a string";
    } else if item is Point {
        return "a point";
    }
    return "something else";
}

Point p = {x: 1, y: 2};
describe("hi")         // => "a string"
describe(p)            // => "a point"
describe({x: 1, y: 2}) // => "something else"
```

A value is a `Point` only if it was made as one.
A record literal passed straight to an `anydata` parameter has no record type to take, so it does not become a `Point`, and `is Point` is `false`: give it its type first, by assigning it to a `Point` variable.



### Library functions that return unions

Some library functions return a union.
`int:fromString`, for example, converts a string to an integer, and returns `int|error`: either the integer, or an *error value* if the string does not hold a number.
Testing the result with `is int` gives the integer:

```ballerina
int|error n = int:fromString("42");
if n is int {
    // here, n is the int 42
}
```

[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
