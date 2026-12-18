# About

A *query expression* builds a new value by going through the members of a list, a string or a map, much as SQL queries a database table.
Its clauses read from left to right: `from` takes each member in turn, `where` keeps some of them, `let` names a value worked out from them, and `select` says what goes into the result.
The [Query expressions][ref-bbe-query-expressions] example gives a short tour, and the [language specification][ref-spec-query] has the details.

Ballerina's syntax is close to C#'s LINQ query syntax, which also puts `from` first and `select` last.
It does the same work as Python's list comprehensions, written in a different order: `[n * n for n in numbers if n % 2 == 0]` in Python is `from int n in numbers where n % 2 == 0 select n * n` in Ballerina.

## `from` and `select`

The simplest query has two clauses:

```ballerina
int[] numbers = [1, 2, 3, 4, 5];

int[] squares = from int n in numbers
    select n * n;
// => [1, 4, 9, 16, 25]
```

`from int n in numbers` declares a variable, `n`, which takes each member of `numbers` in turn, like the variable of a `foreach` loop in the [Loops concept][concept-loops].
`select n * n` gives the value that goes into the result for each member.
The result is a new array: `numbers` itself does not change.

As in `foreach`, the variable can be declared with `var`, to take its type from the list: `from var n in numbers select n * n`.
The variable exists only inside the query.

Any expression can follow `select`, such as a function call, a string or a record literal from the [Records concept][concept-records]:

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

The type of the result comes from where the query is used, such as the variable it is assigned to, or the function's return type.
The selected values must fit that type: assigning `from int n in numbers select n.toString()` to an `int[]` is a compile error.
With `var` and no other type to follow, a query over an array gives an array.

A query over an empty array gives an empty array.

## `where`

A `where` clause keeps only the members for which a condition is `true`:

```ballerina
int[] evenSquares = from int n in numbers
    where n % 2 == 0
    select n * n;
// => [4, 16]
```

A query can be written on one line, but `bal format` puts each clause on a line of its own, as in these examples.

## `let`

A `let` clause declares a variable for the rest of the query, so that a value worked out once can be used in later clauses:

```ballerina
string[] doubledPrices = from Item item in items
    let int total = item.price * 2
    where total > 65
    select item.name + " costs " + total.toString();
// => ["Shirt costs 70"]
```

Several variables can be declared in one `let`, separated by commas, and each can use the ones before it: `let int a = 1, int b = a + item.price`.
Like the `from` variable, a `let` variable exists only inside the query.

## Several `from` clauses

A query can have more than one `from` clause.
Each later `from` goes through its list once for every member of the lists before it, like nested `foreach` loops, so the result has a member for every combination:

```ballerina
string[] pairs = from int x in [1, 2]
    from string y in ["a", "b"]
    select x.toString() + y;
// => ["1a", "1b", "2a", "2b"]
```

The last `from` changes fastest.
`where` and `let` can go between the `from` clauses, and see every variable declared before them:

```ballerina
int[] ordered = from int x in [1, 2, 3]
    from int y in [1, 2, 3]
    where x < y
    select x * 10 + y;
// => [12, 13, 23]
```

A `where` placed straight after the first `from` filters before the combinations are made, which saves work when the lists are long:

```ballerina
int[] sums = from int x in [1, 2, 3]
    where x > 1
    from int y in [10, 20]
    select x + y;
// => [12, 22, 13, 23]
```

## Queries and higher-order functions

`where` does the work of `filter`, and `select` the work of `map`, from the [Higher-Order Functions concept][concept-higher-order-functions]:

```ballerina
numbers.filter(n => n % 2 == 0).map(n => n * n) // => [4, 16]
```

Which to use is partly a matter of taste.
A query is usually clearer when there are several steps, combinations from several lists, or values that are worth naming with `let`; a single `map` or `filter` is often shorter.
A query also gives a variable to every member, so it can use records' fields by name.

## Records are shared

A record is not copied when it is assigned, as the [Records concept][concept-records] explains, so `select item` puts the same record into the result, not a copy.
Changing a field of a record in the result changes it in the original array too.

## Other things to query

A query can go through anything a `foreach` loop can:

- A range, such as `from int i in 1 ... 4 select i * 10`, gives `[10, 20, 30, 40]`.
- A map, from the [Maps concept][concept-maps], gives its values.
- A string gives its characters, as one-character strings.

A query whose result is a `string` joins the selected strings together:

```ballerina
string consonants = from string c in "banana"
    where c != "a"
    select c;
// => "bnn"
```

With `var`, a query over a string gives a string.
Declare the `from` variable as `string` or `var` here: declaring it as `string:Char`, from the [Code Points concept][concept-code-points], is a compile error in Ballerina 2201.13 when the result is a `string`.

## Destructuring records

The `from` variable can be replaced by a *binding pattern*, like the list binding patterns of the [Tuples concept][concept-tuples], which takes the fields of each record apart into variables of the same names:

```ballerina
string[] labels = from var {name, price} in items
    select name + ": " + price.toString();
// => ["Shirt: 35", "Jeans: 30"]
```

The [Destructure records using a query][ref-bbe-destructure-records] example shows more.

## More clauses

Queries have more clauses than these:

- `order by` sorts the result, `limit` keeps only the first few members, and `collect` and `group by` work out totals, such as sums and counts.
  The [Query Aggregation concept][concept-query-aggregation] covers them, and a query that ends in `do` instead of `select`, to run a statement for each member.
- `join` combines members of two lists whose keys are equal, as in SQL.
  The [Nested query expressions][ref-bbe-nested-query-expressions] example shows it, but this syllabus does not cover it.

[concept-code-points]: https://exercism.org/tracks/ballerina/concepts/code-points
[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-query-aggregation]: https://exercism.org/tracks/ballerina/concepts/query-aggregation
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-destructure-records]: https://ballerina.io/learn/by-example/destructure-records-using-query/
[ref-bbe-nested-query-expressions]: https://ballerina.io/learn/by-example/nested-query-expressions/
[ref-bbe-query-expressions]: https://ballerina.io/learn/by-example/query-expressions/
[ref-spec-query]: https://ballerina.io/spec/lang/2024R1/#section_6.35
