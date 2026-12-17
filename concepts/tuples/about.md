# About

A *tuple* is a list with a fixed number of members, each with its own type.
The [Tuples][ref-bbe-tuples] example gives a short tour.

```ballerina
[string, int] treasure = ["Pirate Flag", 7];
```

Ballerina calls arrays and tuples together *lists*: both are written with square brackets, indexed from 0, and compared with `==`.
They differ in what the type says:

| Type            | Length  | Member types                 |
| --------------- | ------- | ---------------------------- |
| `int[]`         | any     | all `int`                    |
| `int[3]`        | 3       | all `int`                    |
| `[string, int]` | 2       | a `string`, then an `int`    |

Tuples are found in many languages, such as Python, Rust, Swift and TypeScript; TypeScript writes its tuple types in the same way as Ballerina, as in `[string, number]`.
Java and Go have no tuple types.

## Tuple literals

A tuple literal is written like an array literal.
Its type comes from the variable or parameter it is assigned to, and the compiler checks each member:

```ballerina
[string, int] bad = [7, "Pirate Flag"]; // compile error: incompatible types: expected 'string', found 'int'
```

As with fixed-length arrays, a literal with too few members is filled with *filler values*, so `[string, int] p = ["a"];` gives `["a", 0]`.
This is rarely what you want; write every member.

## Indexing and updating

`t[i]` reads a member, and `t[i] = v` changes it:

```ballerina
treasure[0]     // => "Pirate Flag"
treasure[1] = 8;
treasure        // => ["Pirate Flag", 8]
```

With a literal index, the compiler knows both the member's type and whether the index is in range: `treasure[2]` is a compile error, `list index out of range: index: '2'`.
With an index in a variable, the compiler knows only that the member is one of the tuple's types, so `treasure[i]` has the type `string|int`, from the [Union Types concept][concept-union-types].

A tuple's length is fixed: `push`, `pop` and the other functions that change the length are compile errors, `cannot call 'push' on fixed length list(s)`.

`length()` gives the number of members.

## Returning several values

Ballerina functions return a single value, but that value can be a tuple, which is the usual way to return several values:

```ballerina
function minMax(int[] numbers) returns [int, int] {
    int lowest = numbers[0];
    int highest = numbers[0];
    foreach int n in numbers {
        if n < lowest {
            lowest = n;
        }
        if n > highest {
            highest = n;
        }
    }
    return [lowest, highest];
}
```

When the values have meanings that are not obvious from their position, a record, from the [Records concept][concept-records], is usually clearer.

## Destructuring

A *list binding pattern* takes a tuple apart, binding each member to a variable:

```ballerina
var [lowest, highest] = minMax([3, 1, 4, 1, 5]);
lowest  // => 1
highest // => 5
```

The types can be written out instead of `var`: `[int, int] [lowest, highest] = minMax(...);`.

`_` is a *wildcard*, which matches a member without binding it:

```ballerina
var [_, highest] = minMax([3, 1, 4]);
```

The [List binding patterns][ref-bbe-list-binding] example shows more.

### Destructuring assignment

A binding pattern without `var` or a type assigns to variables that already exist, which gives a neat way to swap two values:

```ballerina
int x = 1;
int y = 2;
[x, y] = [y, x];
// x is now 2, and y is 1
```

### Destructuring in loops

A `foreach` loop over an array of tuples can take each tuple apart:

```ballerina
[string, int][] scores = [["Ann", 3], ["Bob", 5]];
foreach var [name, score] in scores {
    // name is a string, score an int
}
```

This is how `enumerate()`, from the [Loops concept][concept-loops], gives both the index and the member of an array: it returns an array of `[int, T]` tuples.

Binding patterns also work in `match` statements, as in the [Match concept][concept-match].

## Rest types

The last member type of a tuple can be followed by `...`, which allows any number of further members of that type:

```ballerina
[string, int...] scoresFor = ["Ann", 3, 5, 2];
scoresFor.length() // => 4
```

A tuple with a rest type can change its length, but never below the members before the rest type.
The [Rest type in tuples][ref-bbe-rest-type] example shows more.

## Tuples and arrays

A tuple is a list, so a tuple whose members all have one type can be assigned to an array of that type:

```ballerina
[int, int] pair = [1, 2];
int[] numbers = pair; // allowed
```

The other way is not allowed, since an array might have any length: assigning an `int[]` to a `[int, int]` is a compile error.

## Comparing tuples

`==` compares two tuples member by member, and `===` tests whether they are the same tuple, as for arrays.

Tuples are structured values, so, like arrays and records, they are shared, not copied, when assigned or passed to a function.

[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-match]: https://exercism.org/tracks/ballerina/concepts/match
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-list-binding]: https://ballerina.io/learn/by-example/list-binding-pattern/
[ref-bbe-rest-type]: https://ballerina.io/learn/by-example/rest-type-in-tuples/
[ref-bbe-tuples]: https://ballerina.io/learn/by-example/tuples/
