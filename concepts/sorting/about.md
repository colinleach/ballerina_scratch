# About

The `sort` function of the `array` module sorts an array.
It returns a new, sorted array, and leaves the original as it was:

```ballerina
int[] quantities = [8, 9, 5, 6];

quantities.sort() // => [5, 6, 8, 9]
quantities        // => [8, 9, 5, 6], unchanged
```

Unlike Python's `list.sort()`, Java's `Arrays.sort` and JavaScript's `Array.prototype.sort`, which all sort in place, Ballerina's `sort` never changes the array it is called on.
It is like Python's `sorted` and JavaScript's `toSorted` instead.
To keep the sorted array, assign it: `quantities = quantities.sort();`.

## Direction

`sort` sorts in ascending order unless it is told otherwise.
Its first argument is the direction: `array:ASCENDING` or `array:DESCENDING`.
These are constants of the `array` module, so a module that uses them must import it, as the [Basics concept][concept-basics] imports `io`:

```ballerina
import ballerina/lang.array;

quantities.sort(array:DESCENDING) // => [9, 8, 6, 5]
```

Calling `sort` as a method needs no import: only the `array:` prefix does.
The constants are the strings `"ascending"` and `"descending"`, so `quantities.sort("descending")` works too, but the constants say more clearly what they are.

`reverse` returns a new array in the opposite order, without sorting it: `quantities.reverse()` is `[6, 5, 9, 8]`.

## Which types can be sorted

`sort` works on arrays whose members have an *ordered type*: the types that `<` and `>` work on, as in the [Conditionals concept][concept-conditionals] and the [Strings concept][concept-strings].

| Type                  | Order                                                           |
| --------------------- | --------------------------------------------------------------- |
| `int`                 | by value                                                        |
| `float`               | by value; NaN goes last, in either direction                    |
| `decimal`             | by value                                                        |
| `string`              | by code point, so every capital comes before every small letter |
| `boolean`             | `false` before `true`                                           |
| nil, `()`             | goes last, in either direction                                  |
| arrays and tuples     | member by member, as words are sorted letter by letter          |

Tuples, from the [Tuples concept][concept-tuples], are ordered like arrays.

An optional type such as `int?`, from the [Nil concept][concept-nil], can be sorted, with the nils at the end:

```ballerina
int?[] scores = [3, (), 1];
scores.sort()                  // => [1, 3, ()]
scores.sort(array:DESCENDING)  // => [3, 1, ()]
```

An array of arrays is sorted by the first members, then by the second where the first are equal, and so on, and a shorter array comes before a longer one that starts with the same members:

```ballerina
int[][] pairs = [[2, 1], [1, 5], [1, 2], [1]];
pairs.sort() // => [[1], [1, 2], [1, 5], [2, 1]]
```

A union of different ordered types, such as `(int|string)[]`, cannot be sorted, nor can records or maps.
The compiler reports `is not an ordered type`.

## Sorting by a key

The second argument of `sort` is a *key function*, from the [Higher-Order Functions concept][concept-higher-order-functions].
`sort` calls it on each member, and sorts the members by its results, instead of by the members themselves:

```ballerina
string[] names = ["bob", "alice", "Carol"];

names.sort()                                      // => ["Carol", "alice", "bob"]
names.sort(array:ASCENDING, n => n.toLowerAscii()) // => ["alice", "bob", "Carol"]
```

The key only decides the order: the result holds the original members, with their original case.

The key function's result must have an ordered type.
It is the usual way to sort values that cannot be sorted themselves, such as records, from the [Records concept][concept-records]:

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

### Restrictions on key functions

A key function must be *isolated*, which means, among other things, that it cannot use a variable from around it that could change.
An arrow function that uses only its parameter is isolated, as in the examples above.
But a closure over a local array, such as `i => quantities[i]`, is a compile error: `invalid access of mutable storage in an 'isolated' function`.

A named function, or an anonymous function with its types written out, can be a key only if it is declared `isolated`:

```ballerina
isolated function byQuantity(Order o) returns int => o.quantity;

orders.sort(array:DESCENDING, byQuantity)
```

Without `isolated`, passing `byQuantity` is a compile error.
This syllabus does not cover `isolated` further: it belongs to Ballerina's support for concurrency.

The compiler can work out the types of an arrow function only when it is the second positional argument: `orders.sort(key = o => o.quantity)` is a compile error.

## Sorting by more than one key

A key function can return a tuple, from the [Tuples concept][concept-tuples], which is ordered member by member, to sort by one field and then by another where the first is equal.
The compiler cannot work out the types of such an arrow function, so write the function out, with `isolated`:

```ballerina
orders.sort(array:ASCENDING,
        isolated function(Order o) returns [int, string] => [o.quantity, o.customer])
// sorted by quantity, and by customer where the quantities are equal
```

## Stability

Ballerina's sort is *[stable][wiki-stable-sort]*: members whose keys are equal keep their original order, in both directions.
In the example above, Ana's order and Cy's order have the same quantity, so they stay in the order they were in.

So sorting by a second key, then by the first, gives the same result as sorting by a tuple of both.

## The `array:` form

Like the other array functions, `sort` can also be called with its module prefix, `array:sort(quantities)`, which needs the import.
The method form is the usual one.

Query expressions, from the [Query Expressions concept][concept-query-expressions], can also sort, with an `order by` clause.

[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[wiki-stable-sort]: https://en.wikipedia.org/wiki/Sorting_algorithm#Stability
