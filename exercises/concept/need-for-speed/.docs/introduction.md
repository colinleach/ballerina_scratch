# Introduction

## Records

A *record* groups several named values, its *fields*, into one value.

### Defining a record type

A `type` definition gives a name to a record type, and lists its fields, each with a type:

```ballerina
public type Point record {|
    int x;
    int y;
|};
```

The `{|` and `|}` make a *closed* record: a `Point` has exactly the fields `x` and `y`, and no others.
A type that a `public` function takes or returns should be declared `public` too; otherwise the compiler warns `attempt to expose non-public symbol`.

Type names are written in PascalCase, and field names in camelCase.

### Record literals

A record literal lists each field, its name, a colon and its value, between braces:

```ballerina
Point p = {x: 1, y: 2};
```

Every field must be given a value, unless it has a default, as below.
Leaving out a field, or adding one the type does not have, is a compile error.

If a variable has the same name as a field, the literal can name the variable alone: `{x, y}` means `{x: x, y: y}`.

### Field access and update

A dot reads a field, and assigning to it changes the field:

```ballerina
p.x     // => 1
p.x = 5;
p.y += 1;
p       // => {x: 5, y: 3}
```

### Default values

A field can have a default value, which a literal can then leave out:

```ballerina
public type Car record {|
    int speed;
    int battery = 100;
|};

Car car = {speed: 5};
car.battery // => 100
```

### Optional fields

A field marked with `?` after its name is *optional*: a record need not have it at all.
Reading an optional field gives an optional type, which is nil if the field is absent, as in the [Nil concept][concept-nil]:

```ballerina
public type Person record {|
    string name;
    string nickname?;
|};

Person ann = {name: "Ann"};
ann.nickname // => (), of type string?
```

### Records are shared

Like an array in the [Arrays concept][concept-arrays], a record is not copied when it is assigned or passed to a function: both names refer to the same record.
So a function can change the fields of a record it is given, and the caller sees the change.

`==` compares two records field by field:

```ballerina
Point a = {x: 1, y: 2};
a == {x: 1, y: 2} // => true
```

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
