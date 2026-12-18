# About

A *record* is a value made of named *fields*, each holding a value of its own type.
Records are Ballerina's counterpart of structs in C and Go, of classes that only hold data in Java and Python, and of plain objects in JavaScript.
The [Records][ref-bbe-records] example gives a short tour.

## Record types

A record type lists its fields, each with a type and a name:

```ballerina
public type Point record {|
    int x;
    int y;
|};
```

A `type` definition gives the record type a name, here `Point`.
Type names are written in PascalCase, and field names in camelCase.
A type used outside its module must be `public`: a `public` function that takes or returns a type that is not `public` gives the warning `attempt to expose non-public symbol`.

A record type can also be written without a name, where a type is expected, as in `record {| int a; int b; |} pair = {a: 1, b: 2};`, but a named type is usually clearer.

### Closed and open records

The delimiters `{|` and `|}` make a *closed* record type: its values have exactly the fields listed.

Plain braces, `{` and `}`, make an *open* record type, whose values can have other fields as well:

```ballerina
public type Tagged record {
    string name;
};

Tagged t = {name: "x", "colour": "red", "size": 3};
t["colour"] // => "red"
```

The extra fields have string names, in quotes, and can hold any plain data.
They are read with square brackets, not a dot: `t.colour` is a compile error, `invalid field access: 'colour' is not a required field in record 'Tagged'`.
The [Open records][ref-bbe-open-records] example shows more.

Open records suit data whose shape is not fully known, such as JSON from elsewhere, as in the [JSON concept][concept-json].
Prefer closed records otherwise: the compiler can then check every field.

## Record literals

A record literal gives each field a value, between braces:

```ballerina
Point p = {x: 1, y: 2};
Point q = {y: 2, x: 1}; // the order of fields does not matter
```

The compiler checks the literal against the type:

```ballerina
Point r = {x: 1};             // compile error: missing non-defaultable required record field 'y'
Point s = {x: 1, y: 2, z: 3}; // compile error: undefined field 'z' in record 'Point'
```

When a variable has the same name as a field, the literal can name the variable alone:

```ballerina
int x = 3;
int y = 4;
Point t = {x, y}; // the same as {x: x, y: y}
```

## Field access and update

`.` reads a field, and assigning to it changes the field:

```ballerina
p.x       // => 1
p.x = 5;
p.y += 1;
p         // => {x: 5, y: 3}
```

A field that the type does not have is a compile error, `undeclared field 'z' in record 'Point'`.

## Default values

A field can have a default value, written after `=`, as the [Default values for record fields][ref-bbe-default-values] example shows.
A literal can leave the field out, and the default is used:

```ballerina
public type Car record {|
    int speed;
    int batteryDrain;
    int battery = 100;
    int distance = 0;
|};

Car car = {speed: 5, batteryDrain: 2};
car // => {speed: 5, batteryDrain: 2, battery: 100, distance: 0}
```

## Optional fields

A `?` after a field's name makes the field *optional*: a value of the type may or may not have it, as the [Optional fields][ref-bbe-optional-fields] example shows.

```ballerina
public type Person record {|
    string name;
    string nickname?;
|};

Person ann = {name: "Ann"};
Person bob = {name: "Bob", nickname: "Bobby"};

ann.nickname // => ()
bob.nickname // => "Bobby"
```

Reading an optional field gives an optional type, here `string?`, which is nil when the field is absent, so it must be checked before use, as in the [Nil concept][concept-nil]:

```ballerina
string label = ann.nickname ?: ann.name; // => "Ann"
```

An optional field is different from a field whose type is optional, as in `string? email;`.
That field is always present, though its value may be nil, and a literal must give it a value unless it has a default.

### Optional field access `?.`

When the record itself might be nil, `?.` reads a field only if the record is there, and gives nil otherwise:

```ballerina
Person? nobody = ();
nobody?.name // => ()
```

## Records are shared, not copied

A record is a structured value, like an array in the [Arrays concept][concept-arrays].
Assigning it to another variable, or passing it to a function, gives a second name for the same record:

```ballerina
function drain(Car car) {
    car.battery -= 10;
}

Car car = {speed: 5, batteryDrain: 2};
drain(car);
car.battery // => 90
```

This is as in Java, JavaScript and Python, but unlike Go and C, where a struct is copied when it is assigned or passed.

`clone()` makes a copy that can be changed without affecting the original.

## Comparing records

`==` compares two records field by field, and `===` tests whether they are the same record:

```ballerina
Point a = {x: 1, y: 2};
Point b = {x: 1, y: 2};
a == b  // => true
a === b // => false
```

## Printing records

`io:println` prints a record in JSON form, `{"x":1,"y":2}`, with the field names in quotes.
The same is true of `toString()` and `toBalString()`.

## Destructuring

A *binding pattern* takes a record apart into variables, one per field:

```ballerina
var {x: px, y: py} = p;
px + py // => 8
```

The [Binding patterns in match statement][ref-bbe-binding-patterns] example shows how the same patterns work in `match`, as in the [Match concept][concept-match].

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-json]: https://exercism.org/tracks/ballerina/concepts/json
[concept-match]: https://exercism.org/tracks/ballerina/concepts/match
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[ref-bbe-binding-patterns]: https://ballerina.io/learn/by-example/binding-patterns-in-match-statement/
[ref-bbe-default-values]: https://ballerina.io/learn/by-example/default-values-for-record-fields/
[ref-bbe-open-records]: https://ballerina.io/learn/by-example/open-records/
[ref-bbe-optional-fields]: https://ballerina.io/learn/by-example/optional-fields/
[ref-bbe-records]: https://ballerina.io/learn/by-example/records/
