# Introduction

## Query Aggregation

The [Query Expressions concept][concept-query-expressions] builds arrays with `from`, `where`, `let` and `select`.
Queries have more clauses, which sort the result, shorten it, and work out totals, much as `ORDER BY`, `LIMIT` and `SUM` do in SQL.

The examples use this array of records, from the [Records concept][concept-records]:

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

### `order by`

An `order by` clause sorts the members by a key, which is followed by `ascending`, the default, or `descending`:

```ballerina
string[] dearestFirst = from Item item in inventory
    order by item.price descending
    select item.name;
// => ["Maxi Dress", "Red Skirt", "Black Skirt", "Socks"]
```

The sort is *stable*: members with equal keys keep their order, as with `sort` in the [Sorting concept][concept-sorting].
An `order by` clause can have several keys, separated by commas, each with its own direction.
The members are sorted by the first key, and members whose first keys are equal are sorted by the second:

```ballerina
string[] byPriceThenName = from Item item in inventory
    order by item.price ascending, item.name ascending
    select item.name;
// => ["Socks", "Black Skirt", "Red Skirt", "Maxi Dress"]
```

### `limit`

A `limit` clause keeps only the first members, up to a number, which can be any `int` expression:

```ballerina
string[] cheapestTwo = from Item item in inventory
    order by item.price
    limit 2
    select item.name;
// => ["Socks", "Red Skirt"]
```

A limit below 1 stops the program with an error (it *panics*), so check for it first if it can happen.

### `collect` and aggregates

A query that ends in `collect` instead of `select` gives a single value, not an array.
In `collect`, a variable of the query stands for all of its values together, and an *aggregate function* such as `sum`, `count`, `max` or `min` combines them:

```ballerina
int totalStock = from Item item in inventory
    let int quantity = item.quantity
    collect sum(quantity);
// => 14
```

The aggregate must be given a variable of the query, here declared with `let`: `sum(item.quantity)` is a compile error, with the unhelpful message `undefined function 'sum'`.

A *binding pattern* in the `from` clause is shorter: `var {quantity}` takes each record apart, and declares a variable named after its field:

```ballerina
int totalStock = from var {quantity} in inventory
    collect sum(quantity);
// => 14
```

A binding pattern can name several fields, as in `var {category, quantity}`.
`max` and `min` give nil when there are no values, so their result is optional, such as `int?`.
`sum` and `count` give 0 when there are no values.

### `group by`

A `group by` clause puts the members into groups, one for each value of a key, here a variable declared with `let`.
After it, every other variable stands for all of the group's values, so `select` can use aggregates:

```ballerina
var stock = from Item item in inventory
    let string category = item.category, int quantity = item.quantity
    group by category
    select {category, total: sum(quantity)};
// => [{category: "skirts", total: 3}, {category: "dresses", total: 1},
//     {category: "socks", total: 10}]
```

The groups come in the order in which their keys first appear; an `order by` after `group by` sorts them.

### Query actions with `do`

A query that ends in `do` instead of `select` runs a block for each member, like a `foreach` loop, and gives no value.
Note the semicolon after the block:

```ballerina
from Item item in inventory
    where item.quantity < 2
    do {
        item.quantity += 5;
    };
```

Records are shared, not copied, so this changes the items in `inventory` itself.

[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-sorting]: https://exercism.org/tracks/ballerina/concepts/sorting
