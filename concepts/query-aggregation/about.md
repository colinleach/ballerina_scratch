# About

The [Query Expressions concept][concept-query-expressions] builds arrays with `from`, `where`, `let` and `select`.
Queries have more clauses, which sort the result, shorten it, and work out totals, much as `ORDER BY`, `LIMIT`, `GROUP BY` and `SUM` do in SQL.
A query can also end in `do`, to run statements for each member, in place of `select`.

The examples use this record type, from the [Records concept][concept-records], and this array:

```ballerina
type Item record {|
    string name;
    string category;
    int price;
    int quantity;
|};

Item[] inventory = [
    {name: "Red Skirt", category: "skirts", price: 50, quantity: 3},
    {name: "Maxi Dress", category: "dresses", price: 65, quantity: 1},
    {name: "Black Skirt", category: "skirts", price: 50, quantity: 0},
    {name: "Socks", category: "socks", price: 20, quantity: 10}
];
```

## `order by`

An `order by` clause sorts the members by a key, before `select`:

```ballerina
string[] byPrice = from Item item in inventory
    order by item.price
    select item.name;
// => ["Socks", "Red Skirt", "Black Skirt", "Maxi Dress"]
```

The key is followed by `ascending`, the default, or `descending`:

```ballerina
string[] dearestFirst = from Item item in inventory
    order by item.price descending
    select item.name;
// => ["Maxi Dress", "Red Skirt", "Black Skirt", "Socks"]
```

The sort is *stable*: members with equal keys keep their order, so "Red Skirt" stays before "Black Skirt" in both directions.

Several keys, separated by commas, sort by the first key, then by the second among members whose first keys are equal, and so on.
Each key has its own direction:

```ballerina
string[] byPriceThenName = from Item item in inventory
    order by item.price ascending, item.name ascending
    select item.name;
// => ["Socks", "Black Skirt", "Red Skirt", "Maxi Dress"]
```

A key can be any expression of a type that can be ordered, as for `sort` in the [Sorting concept][concept-sorting]: an `int`, `float`, `decimal`, `string` or `boolean`, possibly optional.
A record cannot be a key: `order by item` is a compile error.
`order by` sorts strings by code point, as `sort` does, so `"Zebra"` comes before `"apple"`; a key such as `item.name.toLowerAscii()` ignores case.

Unlike `sort`, an `order by` key needs no `isolated` function, so it can use any variable in scope.

## `limit`

A `limit` clause keeps only the first members, up to a number:

```ballerina
string[] cheapestTwo = from Item item in inventory
    order by item.price
    limit 2
    select item.name;
// => ["Socks", "Red Skirt"]
```

The number can be any `int` expression, such as a parameter.
A limit larger than the number of members keeps them all.
A limit below 1 panics in Ballerina 2201.13, with the message `limit cannot be < 1.`, so a function that may be asked for zero members must check for it first.

The clauses run in the order they are written, so `limit` after `order by` keeps the first members of the sorted list.

## `collect` and aggregates

A query that ends in `collect` instead of `select` gives a single value, not an array.
Inside `collect`, a variable of the query stands for *all* of its values together, and an *aggregate function*, such as `sum`, combines them:

```ballerina
int totalStock = from Item item in inventory
    let int quantity = item.quantity
    collect sum(quantity);
// => 14
```

The aggregate must be given a variable of the query, here declared with `let`.
Writing `collect sum(item.quantity)` is a compile error, with the confusing message `undefined function 'sum'`.
A *binding pattern*, which declares a variable for each field of a record, as in the [Tuples concept][concept-tuples]'s list binding patterns, is shorter:

```ballerina
int totalStock = from var {quantity} in inventory
    collect sum(quantity);
// => 14
```

The aggregate functions are those of the number modules, from the [Numbers concept][concept-numbers], plus `count`:

| Function | Gives                                    | For no members |
| -------- | ---------------------------------------- | -------------- |
| `sum`    | the total                                | 0              |
| `count`  | the number of values, an `int`           | 0              |
| `max`    | the largest value, optional              | `()`           |
| `min`    | the smallest value, optional             | `()`           |
| `avg`    | the average, as a `decimal?` for `int`s  | `()`           |

`avg` of `int` values gives a `decimal`, a number type for exact decimal fractions, from the [Decimal concept][concept-decimal].
`max`, `min` and `avg` give nil, from the [Nil concept][concept-nil], when there are no values, so their result type is optional:

```ballerina
int? highest = from var {price} in inventory
    collect max(price);
// => 65
```

They work only on numbers: `max` of strings is a compile error.

A list constructor collects the values into an array: `from var {price} in inventory collect [price]` gives `[50, 65, 50, 20]`.

## `group by`

A `group by` clause puts the members into groups, one for each value of a key.
After it, the key is a single value for each group, and every other variable of the query stands for all of the group's values, as in `collect`:

```ballerina
var stockByCategory = from var {category, quantity} in inventory
    group by category
    select {category, total: sum(quantity)};
// => [{category: "skirts", total: 3}, {category: "dresses", total: 1},
//     {category: "socks", total: 10}]
```

The groups come in the order in which their keys first appear.
An `order by` after `group by` sorts the groups:

```ballerina
var sortedStock = from var {category, quantity} in inventory
    group by category
    order by category
    select {category, total: sum(quantity)};
// => [{category: "dresses", total: 1}, {category: "skirts", total: 3},
//     {category: "socks", total: 10}]
```

A key can also be worked out in the clause itself: `group by string band = item.price > 40 ? "high" : "low"`.
A list constructor gives each group's values as an array: `select {category, names: [name]}`.

## Query actions with `do`

A query that ends in `do` instead of `select` is a *query action*: a statement that runs its block for each member, and gives no value.
It is a `foreach` loop with the other clauses of a query:

```ballerina
from Item item in inventory
    where item.quantity < 2
    do {
        item.quantity += 5;
    };
```

Records are shared, not copied, as in the [Records concept][concept-records], so this restocks the items in `inventory` itself: their quantities are now `[3, 6, 5, 10]`.
Note the semicolon after the block, which `foreach` does not need.

A `return` inside the block returns from the function that contains the query, as in a `foreach` loop.

## Choosing between queries and functions

`order by` does the work of `sort`, and `collect` the work of `reduce`, from the [Higher-Order Functions concept][concept-higher-order-functions].
A query is often clearer when it also filters, combines lists or groups; a single call to `sort` is often shorter.

## Further reading

The [Sort iterable objects][ref-bbe-sort], [Limit clause][ref-bbe-limit], [Aggregation][ref-bbe-aggregation] and [Query actions][ref-bbe-query-actions] examples show each clause, and the [language specification][ref-spec-query] has the details.

[concept-decimal]: https://exercism.org/tracks/ballerina/concepts/decimal
[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-sorting]: https://exercism.org/tracks/ballerina/concepts/sorting
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-aggregation]: https://ballerina.io/learn/by-example/aggregation/
[ref-bbe-limit]: https://ballerina.io/learn/by-example/limit-clause/
[ref-bbe-query-actions]: https://ballerina.io/learn/by-example/query-actions/
[ref-bbe-sort]: https://ballerina.io/learn/by-example/sort-iterable-objects/
[ref-spec-query]: https://ballerina.io/spec/lang/2024R1/#section_6.35
