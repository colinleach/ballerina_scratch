# Introduction

## Sorting

The `sort` function of the `array` module sorts an array.
It returns a new, sorted array, and leaves the original as it was:

```ballerina
int[] quantities = [8, 9, 5, 6];

quantities.sort() // => [5, 6, 8, 9]
quantities        // => [8, 9, 5, 6], unchanged
```

### Direction

`sort` sorts in ascending order unless it is told otherwise.
Its first argument is the direction, `array:ASCENDING` or `array:DESCENDING`.
These are constants of the `array` module, so a file that uses them must start by importing that module:

```ballerina
import ballerina/lang.array;

quantities.sort(array:DESCENDING) // => [9, 8, 6, 5]
```

Calling `sort` as a method needs no import: only the `array:` prefix does.

### Which types can be sorted

`sort` works on arrays of the types that `<` and `>` work on, such as `int`, `float` and `string`.
Strings are sorted by their character codes, so every capital letter comes before every small letter:

```ballerina
string[] names = ["bob", "alice", "Carol"];
names.sort() // => ["Carol", "alice", "bob"]
```

Records cannot be sorted by themselves: the compiler reports that they are `not an ordered type`.

### Sorting by a key

The second argument of `sort` is a *key function*, as in the [Higher-Order Functions concept][concept-higher-order-functions].
`sort` calls it on each member, and sorts the members by its results:

```ballerina
names.sort(array:ASCENDING, n => n.toLowerAscii()) // => ["alice", "bob", "Carol"]
```

The result still holds the original members: the key only decides their order.

A key function is the way to sort records, by one of their fields, from the [Records concept][concept-records]:

```ballerina
type Order record {|
    string customer;
    int quantity;
|};

Order[] orders = [
    {customer: "Ana", quantity: 2},
    {customer: "Bo", quantity: 3},
    {customer: "Cy", quantity: 2}
];

orders.sort(array:DESCENDING, o => o.quantity)
// => [{customer: "Bo", quantity: 3}, {customer: "Ana", quantity: 2}, {customer: "Cy", quantity: 2}]
```

A key function must not use a variable from around it that could change, such as a local array: the compiler rejects it.
An arrow function that uses only its parameter, as in these examples, is always allowed.

### Stability

The sort is *stable*: members whose keys are equal keep their original order.
Above, Ana's order and Cy's order have the same quantity, so Ana's stays first.

[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
