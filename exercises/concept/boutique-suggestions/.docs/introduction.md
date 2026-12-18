# Introduction

## Query Expressions

A *query expression* builds a new array by going through the members of another, much as SQL queries a database table.
Its clauses read from left to right: `from` takes each member in turn, `where` keeps some of them, `let` names a value worked out from them, and `select` says what goes into the result.

### `from` and `select`

The simplest query has a `from` clause and a `select` clause:

```ballerina
int[] numbers = [1, 2, 3, 4, 5];

int[] squares = from int n in numbers
    select n * n;
// => [1, 4, 9, 16, 25]
```

`from int n in numbers` declares a variable, `n`, which takes each member of `numbers` in turn, like the variable of a `foreach` loop in the [Loops concept][concept-loops].
It can also be declared with `var`, which lets the compiler work out its type from the array.
`select` gives the value that goes into the result for each member.
A query can be written on one line, but `bal format` puts each clause on a line of its own, as here.
The result is a new array, whose type comes from where the query is used, such as the variable it is assigned to or the function's return type.

Any expression can follow `select`, such as a field of a record from the [Records concept][concept-records]:

```ballerina
type Item record {|
    string name;
    int price;
|};

Item[] items = [{name: "Shirt", price: 35}, {name: "Jeans", price: 30}];

string[] names = from Item item in items
    select item.name;
// => ["Shirt", "Jeans"]
```

A record literal can follow `select` too, to build a new record for each member:

```ballerina
Item[] doubled = from Item item in items
    select {name: item.name, price: item.price * 2};
// => [{name: "Shirt", price: 70}, {name: "Jeans", price: 60}]
```

### `where`

A `where` clause keeps only the members for which a condition is `true`:

```ballerina
int[] evenSquares = from int n in numbers
    where n % 2 == 0
    select n * n;
// => [4, 16]
```

### `let`

A `let` clause declares a variable that later clauses can use:

```ballerina
string[] doubledPrices = from Item item in items
    let int total = item.price * 2
    where total > 65
    select item.name + " costs " + total.toString();
// => ["Shirt costs 70"]
```

### Several `from` clauses

A query can have more than one `from` clause.
Each later `from` goes through its list once for every member of the lists before it, like nested `foreach` loops, so the result has a member for every combination:

```ballerina
string[] pairs = from int x in [1, 2]
    from string y in ["a", "b"]
    select x.toString() + y;
// => ["1a", "1b", "2a", "2b"]
```

The last `from` changes fastest.
A `where` or `let` after the second `from` can use both variables.

### Queries and higher-order functions

`where` does the work of `filter`, and `select` the work of `map`, from the [Higher-Order Functions concept][concept-higher-order-functions].
A query is often clearer when there are several steps, or combinations from several lists.

[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
