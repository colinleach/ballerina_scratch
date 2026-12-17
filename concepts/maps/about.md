# About

A *map* is a collection of values, each stored under a string *key*.
Other languages call it a dictionary (Python), a hash map (Java and Rust), a map (Go and JavaScript) or an associative array.
The [Maps][ref-bbe-maps] example gives a short tour.

## Map types and literals

`map<T>` is the type of a map whose values all have the type `T`.
The keys are always strings: unlike Python, Java or Go, Ballerina has no maps with keys of other types.

A *mapping literal* lists keys and values in braces:

```ballerina
map<int> stock = {"coal": 1, "wood": 2};
map<string> capitals = {France: "Paris", Peru: "Lima"};
map<float> empty = {};
```

A key that is a valid name, such as `France`, need not be quoted; a key such as `"last name"`, with a space, must be.

The compiler checks each value against `T`: `stock["wood"] = "plenty";` is a compile error.
A union type, from the [Union Types concept][concept-union-types], allows values of several types, as in `map<int|string>`.

## Reading values

### Member access

`m[key]` gives the value for `key`, or nil if there is none, so its type is `T?`, as in the [Nil concept][concept-nil]:

```ballerina
stock["coal"] // => 1
stock["gold"] // => ()
```

The compiler insists that the nil is dealt with: `int x = stock["coal"];` is a compile error, `incompatible types: expected 'int', found 'int?'`.
The Elvis operator gives a default, and `is` narrows the type:

```ballerina
int gold = stock["gold"] ?: 0; // => 0

int? wood = stock["wood"];
if wood is int {
    // here, wood is an int
}
```

If `T` itself includes nil, as in `map<int?>`, nil from `m[key]` might be a stored value or a missing key; `hasKey` tells them apart.

### `get`

`get(key)` gives the value with the type `T`, without nil, but panics if the key is missing: `cannot find key 'gold'`.
Use it where a missing key would be a bug, such as for a key just taken from `keys()`.

### `hasKey`

`hasKey(key)` returns `true` if the map has the key.

## Adding, updating and removing

Assigning to `m[key]` adds a new entry, or replaces the value of an existing one:

```ballerina
stock["iron"] = 5;
stock["coal"] = stock.get("coal") + 1;
```

There are two ways to remove an entry:

| Function              | Key present                    | Key missing  |
| --------------------- | ------------------------------ | ------------ |
| `remove(key)`         | removes it, returns the value  | panics       |
| `removeIfHasKey(key)` | removes it, returns the value  | returns nil  |

`removeAll()` removes every entry.

A map has no field access: `stock.coal` is a compile error for a `map<int>`, since `.` is for records, from the [Records concept][concept-records].

## Size and contents

- `length()` gives the number of entries.
- `keys()` gives the keys, as a `string[]`.
- `toArray()` gives the values, as a `T[]`.
- `entries()` gives a map from each key to a `[string, T]` tuple of the key and its value, as in the [Tuples concept][concept-tuples].

## Looping

`foreach` over a map gives its values; to have the keys too, loop over `keys()` or `entries()`:

```ballerina
foreach int count in stock {
    // each value
}

foreach string item in stock.keys() {
    int count = stock.get(item);
}

foreach var [item, count] in stock.entries() {
    // each key and value
}
```

Like a Python dictionary, and unlike a Go map, a Ballerina map keeps its entries in the order in which their keys were first added, and every loop follows that order.
Updating a value does not change its key's place.

`keys()` gives a new array, so a loop over it can safely remove entries from the map.

## Maps are shared

A map is a structured value, like an array.
Assigning it to another variable, or passing it to a function, does not copy it: both refer to the same map, so a function can change the map it is given.

```ballerina
map<int> other = stock;
other["new"] = 1;
stock.hasKey("new") // => true
```

`clone()` makes a deep copy, which can be changed without affecting the original.

## Comparing maps

`==` compares two maps entry by entry, ignoring the order of their keys:

```ballerina
{"a": 1, "b": 2} == {"b": 2, "a": 1} // => true
```

`===` tests whether two names refer to the same map.

## Maps and records

A map and a record are both *mappings*, written with braces, and the [Array/Map symmetry][ref-bbe-array-map-symmetry] example shows how maps mirror arrays.
Use a record when the fields are known in advance, each with its own type, and a map when the keys are data, such as item names, not known until the program runs.

[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-array-map-symmetry]: https://ballerina.io/learn/by-example/array-map-symmetry/
[ref-bbe-maps]: https://ballerina.io/learn/by-example/maps/
