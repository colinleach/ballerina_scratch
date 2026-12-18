# About

Arrays, maps and records are shared, not copied, when they are assigned or passed to a function, as the [Arrays][concept-arrays], [Maps][concept-maps] and [Records][concept-records] concepts show.
That is efficient, but any code that holds a value can change it, perhaps where the code that made it does not expect it.
Ballerina has two separate tools against this:

- A `final` variable cannot be assigned again, but the value it refers to can still change.
- A *read-only* value, also called *immutable*, cannot change at all, whoever holds it.

The [Immutability][ref-bbe-immutability] and [Readonly type][ref-bbe-readonly-type] examples give a short tour, and the language specification describes the [`readonly` type][ref-spec-readonly] and [intersection types][ref-spec-intersection].

## `final` variables

A variable declared `final` must be given a value when it is declared, and cannot be assigned again:

```ballerina
final int maxTries = 5;
maxTries = 6; // compile error: cannot assign a value to final 'maxTries'

```

`final` is about the variable, not the value.
A `final` array can still have members added and changed:

```ballerina
final int[] scores = [1];
scores.push(2);
scores // => [1, 2]
```

This is like `final` in Java and `const` in JavaScript, which also stop a variable being reassigned but not its object being changed.
Function parameters are `final` already, as the [Function Parameters concept][concept-function-parameters] explains.

## `const`

A constant, declared with `const` outside any function, as in the [Basics concept][concept-basics], is more than a `final` variable:

- Its value is worked out when the program is compiled, so it can use only literals, other constants and operators, not function calls or variables.
- Its value is read-only, even if it is a list or a mapping:

```ballerina
const int[] PRIMES = [2, 3, 5];

PRIMES.push(7); // compile error: cannot update 'readonly' value
```

`const` declarations are allowed only at module level: inside a function, `const int K = 3;` is a compile error.
Use `final` there instead.

Simple values, such as `int`, `float`, `string` and `boolean` values, can never change anyway, so for them the difference between `final` and `const` is only that a constant's value is known when the program is compiled.

## Read-only values

The type test `is readonly`, like the tests with `is` in the [Nil concept][concept-nil], says whether a value is read-only:

```ballerina
int[] numbers = [1, 2];
string greeting = "hello";

numbers is readonly  // => false
greeting is readonly // => true
```

The compiler gives a hint for a test such as `greeting is readonly`, since a `string` is always read-only, so the result is always `true`.

The `isReadOnly()` function does the same, but is deprecated in Ballerina 2201.13: each call gives a compiler warning, so use `is readonly` instead.

After `if identity is readonly`, the variable has the narrower type `Identity & readonly` inside the block.
In Ballerina 2201.13, reading one of its fields there, as in `return identity.email;`, crashes the compiler, with `Compilation failed due to an unhandled exception`.
Read the fields before the test instead, or test without narrowing, as in `boolean frozen = identity is readonly;`.

A read-only list, mapping or record cannot change, and nothing it holds can change either: its members are read-only too, all the way down.

## Read-only types

`readonly` is a type: the type of every read-only value.
It is usually combined with another type with `&`, an *intersection type*, which holds the values that belong to both types:

```ballerina
type Identity record {|
    string email;
    string eyeColor;
|};

Identity & readonly admin = {email: "admin@ex.ism", eyeColor: "green"};
```

`Identity & readonly` holds identities that are read-only.
A record literal, list constructor or mapping constructor whose type is read-only builds a read-only value, so `admin` cannot change:

```ballerina
admin.email = "attacker@ex.ism";
// compile error: cannot update 'readonly' value of type '(Identity & readonly)'
```

The same goes for other types: `int[] & readonly` is a read-only array, and `map<Identity> & readonly` a read-only map of read-only identities.

A read-only value can be used wherever its plain type is expected, so an `Identity & readonly` can be passed to a function that takes an `Identity`.
But a plain value cannot be used where a read-only type is expected, since it might change:

```ballerina
Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
Identity & readonly frozen = guest; // compile error: incompatible types
```

## Panics

Since a read-only value can be held by a variable of a plain type, the compiler cannot always see that a change is not allowed.
Then the change panics when the program runs, stopping it:

```ballerina
function setEmail(Identity identity) {
    identity.email = "changed@ex.ism";
}

setEmail(admin); // panics: cannot update 'readonly' field 'email'
```

Arrays and maps panic in the same way, with errors such as `InvalidUpdate`.

## `cloneReadOnly()`

`cloneReadOnly()` gives a read-only copy of a value, and its result has a read-only type:

```ballerina
Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
Identity & readonly frozen = guest.cloneReadOnly();

guest.email = "new@ex.ism";
frozen.email // => "guest@ex.ism"
```

The copy is deep: it copies every member, so nothing in it is shared with the original, which stays as changeable as before.
If the value is already read-only, `cloneReadOnly()` gives the same value back, since there is no need to copy it.

`clone()`, from the Maps concept, also returns a read-only value unchanged, rather than a changeable copy.
To get a changeable version of a read-only record, build a new record from its fields:

```ballerina
Identity editable = {email: admin.email, eyeColor: admin.eyeColor};
```

## `readonly` fields

A record field can be marked `readonly` on its own, as a table's key field must be in the [Tables concept][concept-tables]:

```ballerina
type Account record {|
    readonly string id;
    int balance;
|};
```

The field cannot be assigned, and its value must be read-only, but the record's other fields can still change, so the record itself is not read-only.

## Why use read-only values

- Code that receives a read-only value knows it will not change, so it need not make its own copy.
- A function that returns a read-only value, such as configuration or a fixed list of users, knows that callers cannot tamper with it.
- Read-only values can be shared safely between strands of a concurrent program, which this syllabus does not cover; the [Readonly and isolated][ref-bbe-readonly-and-isolated] example shows how.

This is like `Object.freeze` in JavaScript, which is shallow, or the immutable collections of Java and C#, though in Ballerina the type itself says whether a value can change.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-function-parameters]: https://exercism.org/tracks/ballerina/concepts/function-parameters
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-tables]: https://exercism.org/tracks/ballerina/concepts/tables
[ref-bbe-immutability]: https://ballerina.io/learn/by-example/immutability/
[ref-bbe-readonly-and-isolated]: https://ballerina.io/learn/by-example/readonly-and-isolated/
[ref-bbe-readonly-type]: https://ballerina.io/learn/by-example/readonly-type/
[ref-spec-intersection]: https://ballerina.io/spec/lang/2024R1/#section_5.6.8
[ref-spec-readonly]: https://ballerina.io/spec/lang/2024R1/#section_5.6.5
