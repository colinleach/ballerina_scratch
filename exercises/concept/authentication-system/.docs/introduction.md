# Introduction

## Readonly

Arrays, maps and records are shared, not copied, when they are assigned or passed to a function, as in the [Maps concept][concept-maps] and the [Records concept][concept-records].
So any code that holds a value can change it.
Ballerina has two separate tools against this:

- A `final` variable cannot be assigned again, but the value it refers to can still change.
- A *read-only* value cannot change at all, whoever holds it.

### `final` variables

A variable declared `final` cannot be assigned again, but its value can still change:

```ballerina
final int[] scores = [1];
scores.push(2);    // allowed: the array changes
scores = [3];      // compile error: cannot assign a value to final 'scores'
```

A constant, declared with `const` outside any function, as in the [Basics concept][concept-basics], is stronger: its value is fixed when the program is compiled, and is read-only.

### Read-only types

`readonly` is a type: the type of every read-only value.
It is combined with another type with `&`, which makes an *intersection type*, holding the values that belong to both:

```ballerina
type Identity record {|
    string email;
    string eyeColor;
|};

Identity & readonly admin = {email: "admin@ex.ism", eyeColor: "green"};
admin.email = "attacker@ex.ism"; // compile error: cannot update 'readonly' value
```

A record literal, or an array or map constructor, whose type is read-only builds a read-only value.
Everything inside a read-only value is read-only too, so `map<Identity> & readonly` is a map that cannot change, of identities that cannot change.

A read-only value can be used where its plain type is expected, so `admin` can be passed to a function that takes an `Identity`.
If that function tries to change it, the program panics.
A plain value cannot be used where a read-only type is expected: that is a compile error.

### Copying and testing

`cloneReadOnly()` gives a read-only copy of a value.
The original is unchanged, and can still be changed:

```ballerina
Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
Identity & readonly frozen = guest.cloneReadOnly();

guest.email = "new@ex.ism";
frozen.email // => "guest@ex.ism"
```

If the value is already read-only, `cloneReadOnly()` gives the same value back.
So does `clone()`: to get a changeable version of a read-only record, build a new record from its fields.

The type test `is readonly`, like the tests with `is` in the [Nil concept][concept-nil], says whether a value is read-only:

```ballerina
Identity holder = frozen;

guest is readonly  // => false
holder is readonly // => true
```

Testing a variable of a read-only type, such as `frozen is readonly`, makes the compiler give a hint, since the result is always `true`.

[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
