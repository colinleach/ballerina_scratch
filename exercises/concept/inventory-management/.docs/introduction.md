# Introduction

## Maps

A *map* holds values under string *keys*, as a dictionary does in Python or a `Map` in JavaScript.
The type `map<int>` is a map whose values are all `int`s; the keys of a map are always strings.

A mapping literal lists each key and its value in braces:

```ballerina
map<int> stock = {"coal": 1, "wood": 2};
map<int> empty = {};
```

### Reading values

`m[key]` gives the value for a key, or nil if the map has no such key.
So, for a `map<int>`, its type is `int?`, from the [Nil concept][concept-nil]:

```ballerina
stock["coal"]      // => 1
stock["gold"]      // => ()
stock["gold"] ?: 0 // => 0
```

`get(key)` gives the value as an `int`, but panics if the key is missing, stopping the program.
Use it only for a key you know is there:

```ballerina
stock.get("coal") // => 1
```

`hasKey(key)` tests whether the map has a key:

```ballerina
stock.hasKey("wood") // => true
stock.hasKey("gold") // => false
```

`length()` gives the number of entries.

### Adding and updating

Assigning to `m[key]` adds the key, or replaces its value if it is already there:

```ballerina
stock["iron"] = 5; // adds iron
stock["coal"] = 3; // updates coal
// stock is now {"coal": 3, "wood": 2, "iron": 5}
```

### Removing

`removeIfHasKey(key)` removes a key and gives its value, or nil if the key was not there.
`remove(key)` does the same, but panics if the key is missing.

```ballerina
stock.removeIfHasKey("iron") // => 5
stock.removeIfHasKey("gold") // => ()
```

As with `pop` in the [Arrays concept][concept-arrays], the result must be used; to remove a key only for the effect, assign the result to `_`:

```ballerina
_ = stock.removeIfHasKey("coal");
```

### Looping over a map

`foreach` over a map gives each value, and `keys()` gives an array of the keys:

```ballerina
foreach int count in stock {
    // count is 3, then 2
}

foreach string item in stock.keys() {
    // item is "coal", then "wood"
}
```

`entries()` gives each key with its value, as a tuple from the [Tuples concept][concept-tuples]:

```ballerina
foreach var [item, count] in stock.entries() {
    // item is "coal" and count is 3, then item is "wood" and count is 2
}
```

A map remembers the order in which its keys were added, and loops follow that order.

### Maps are shared

Like an array, a map is not copied when it is assigned or passed to a function: both names refer to the same map, so a change made through one is seen through the other.
`clone()` makes a copy.

`==` compares two maps entry by entry, in any order: `{"a": 1, "b": 2} == {"b": 2, "a": 1}` is `true`.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
