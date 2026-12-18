# About

A record, from the [Records concept][concept-records], is plain data: anyone who holds it can read and change every field.
An *object* bundles data with the functions that work on it, its *methods*, and can hide the data, so that the object's own methods are the only way to change it.
Objects are made from *classes*, much as in Java, C# or Python.

The [Defining classes][ref-bbe-defining-classes] and [Object][ref-bbe-object] examples give a short tour, and the language specification describes [class definitions][ref-spec-class] and [objects][ref-spec-objects].

## Defining a class

A class definition lists the object's fields and methods:

```ballerina
public class Counter {
    private int count = 0;
    private final int step;

    public function init(int step) {
        self.step = step;
    }

    public function increment() {
        self.count += self.step;
    }

    public function value() returns int {
        return self.count;
    }
}
```

- Fields are declared like variables, with a type and a name, and optionally a default value, such as `count = 0`.
- `init` is the *initializer*, which runs when an object is made, and gives the fields their values.
- Methods are functions declared inside the class.
- `self` is the object a method is running on, so `self.count` is that object's `count` field.

Unlike Java and C#, Ballerina does not let a method refer to a field by its name alone: `count += 1` is a compile error, `undefined symbol 'count'`.
Always write `self.`, as Python does.

Class names are written in PascalCase, as type names are.

## Making objects

`new` makes an object, passing its arguments to `init`:

```ballerina
Counter clicks = new (1);
clicks.increment();
clicks.increment();
clicks.value() // => 2
```

When the type is not clear from the context, name the class after `new`, as in `var tens = new Counter(10);`.

A method is called with a dot, like the library functions in the [Strings concept][concept-strings], such as `s.length()`.

## Initialization

Every field must have a value by the end of `init`, either from a default or from an assignment in `init`.
Otherwise it is a compile error, `uninitialized field`.
Inside `init`, the object's methods cannot be called until every field has a value.

A class needs no `init` if every field has a default value.

When an `init` parameter has the same name as a field, `step = step` assigns to the parameter, which is a compile error (`cannot assign a value to function argument 'step'`): write `self.step = step`.

`init` can return an error, from the [Errors concept][concept-errors], to say that the arguments are not valid.
Then `new` gives the object or the error, and the caller must handle both:

```ballerina
class Account {
    private int balance;

    function init(int balance) returns error? {
        if balance < 0 {
            return error("Negative balance");
        }
        self.balance = balance;
    }
}

Account|error account = new (-5);
// account is an error, with the message "Negative balance"
```

## Visibility

Each field and method has one of three levels of visibility:

| Keyword     | Visible to                            |
| ----------- | ------------------------------------- |
| `private`   | only the class's own methods          |
| (none)      | any code in the same module           |
| `public`    | any code, in any module               |

Reading a private field from outside the class is a compile error: `clicks.count` gives `attempt to refer to non-accessible symbol 'count'`.

A class, and its `init`, must also be `public` to be used from another module.
On this track, the tests are in the same module as the solution, so they can see more than students in other modules could; the exercises still mark what is meant for outside use as `public`.

A field can also be `final`: it is set in `init`, or by its default, and can never be assigned again, as with `final` variables in the [Readonly concept][concept-readonly].

## Objects are shared

Like arrays and records, objects are shared, not copied, when they are assigned or passed to a function:

```ballerina
Counter other = clicks;
other.increment();
clicks.value() // => 3
```

`===` tells whether two references are to the same object.

## Objects and records

Records and objects are both ways to group values, but they serve different ends:

| Record                                       | Object                                          |
| -------------------------------------------- | ----------------------------------------------- |
| Plain data, with every field visible         | Data with methods, and fields that can be hidden |
| Made with a literal, `{x: 1, y: 2}`          | Made with `new`, which runs `init`              |
| Compared by value with `==`                  | Cannot be compared with `==`; `===` compares identity |
| Can be `anydata`, so it can be copied with `clone()`, printed as data, and turned into JSON | Not `anydata`: no `clone()`, and `io:println` shows only `object Counter` |

So use a record for data that is passed around and inspected, and an object when the data has rules that its methods must enforce, such as a balance that can never go negative.

Because objects are not `anydata`, `test:assertEquals` cannot compare them: a test calls their methods and compares the results instead.

## Other kinds of object

A class can also implement an *object type*, which describes the methods an object must have, as an interface does in Java or C#; the [Object Types concept][concept-object-types] covers that.
An *object constructor*, `object { ... }`, makes a single object without a class, as the [Object constructor][ref-bbe-object-constructor] example shows.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-object-types]: https://exercism.org/tracks/ballerina/concepts/object-types
[concept-readonly]: https://exercism.org/tracks/ballerina/concepts/readonly
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-defining-classes]: https://ballerina.io/learn/by-example/defining-classes/
[ref-bbe-object]: https://ballerina.io/learn/by-example/object/
[ref-bbe-object-constructor]: https://ballerina.io/learn/by-example/object-constructor/
[ref-spec-class]: https://ballerina.io/spec/lang/2024R1/#section_8.6
[ref-spec-objects]: https://ballerina.io/spec/lang/2024R1/#section_5.5.3
