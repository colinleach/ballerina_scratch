# Introduction

## Tuples

A *tuple* is a list of a fixed length, whose members can each have a different type.
A tuple type lists the type of each member, in square brackets:

```ballerina
[string, int] treasure = ["Pirate Flag", 7];
```

Here `treasure` always has exactly two members: a `string`, then an `int`.
An array from the [Arrays concept][concept-arrays], such as `int[]`, can have any length, but all its members have the same type.

### Indexing

Members are numbered from 0, as in an array, and the compiler knows the type of each:

```ballerina
treasure[0] // => "Pirate Flag", a string
treasure[1] // => 7, an int
```

An index beyond the end, such as `treasure[2]`, is a compile error, since the compiler knows the tuple's length.
A member can be assigned a new value of its type, but a tuple's length never changes, so `push` and `pop` are compile errors.

Tuples can be nested:

```ballerina
[string, [string, string]] location = ["Old Schooner", ["6", "A"]];
location[1]    // => ["6", "A"]
location[1][0] // => "6"
```

### Returning several values

A function can return a tuple, to give back more than one value:

```ballerina
function splitCoordinate(string coordinate) returns [string, string] {
    return [coordinate.substring(0, 1), coordinate.substring(1)];
}
```

### Destructuring

A *list binding pattern* takes a tuple apart into variables, one per member:

```ballerina
var [row, column] = splitCoordinate("6A");
row    // => "6"
column // => "A"
```

`var` lets the compiler work out the type of each variable from the tuple.
The types can be written out instead, as a tuple type before the pattern: `[string, string] [row, column] = splitCoordinate("6A");`.
`_` in a pattern skips a member: `var [_, column] = splitCoordinate("6A");` declares only `column`.

An array of tuples has a type such as `[string, int][]`, as for any other member type.

### Comparing tuples

`==` compares tuples member by member:

```ballerina
splitCoordinate("6A") == ["6", "A"] // => true
```

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
