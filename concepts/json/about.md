# About

[JSON][wiki-json] is the most common format for data sent between programs, such as the requests and responses of web services.
Ballerina has a built-in `json` type for JSON values, and functions to turn JSON text into values, values into JSON text, and JSON values into records, from the [Records concept][concept-records].
The [JSON type][ref-bbe-json-type] and [Access JSON elements][ref-bbe-access-json-elements] examples give a short tour, and the language specification describes [JSON types][ref-spec-json].

## The `json` type

`json` is a union type, as in the [Union Types concept][concept-union-types], of everything a JSON document can hold:

```ballerina
type json () | boolean | int | float | decimal | string | json[] | map<json>;
```

JSON's `null` is Ballerina's nil, `()`, from the [Nil concept][concept-nil]; JSON's objects are maps, from the [Maps concept][concept-maps]; and JSON's arrays are arrays of `json`.

Ballerina's mapping and list constructors build JSON values directly, so a JSON document can be written almost as it is, though `null` is written `()`:

```ballerina
json comment = {
    id: 256,
    body: "Great stuff!",
    tags: ["review", "praise"],
    user: {id: 101, login: "octodog"},
    reviewId: ()
};
```

Keys that are not valid Ballerina names, such as `"avatar-url"`, are written as strings: `{"avatar-url": "..."}`.

## From and to JSON text

`fromJsonString()` reads JSON text, and returns `json|error`, since the text may not be valid JSON:

```ballerina
string text = string `{"id": 10, "name": "Otto"}`;
json user = check text.fromJsonString();
```

The backtick string, from the [String Templates concept][concept-string-templates], avoids escaping the quotes.
Invalid text gives an error whose message ends in `FromJsonStringError`.

A JSON number with a fraction or exponent becomes a `decimal`, so that no digits are lost, and one without becomes an `int`.

`toJsonString()` turns any JSON value into JSON text:

```ballerina
json point = {x: 1, y: 2};
point.toJsonString() // => "{\"x\":1, \"y\":2}"
```

Its output puts a space after each comma between members, but no other whitespace.

## Reading fields

The fields of a `json` value can be read with a dot, but since the value might not be a JSON object, or might not have the field, the result is `json|error`.
`check`, from the [Errors concept][concept-errors], gives the value or passes the error on:

```ballerina
json id = check user.id; // => 10
json x = check point.x; // => 1
```

Assigning the result to a narrower type, such as `int`, also checks the value's type when the program runs, and gives an error if it does not match:

```ballerina
int id = check user.id;      // => 10
string name = check user.id; // an error, TypeCastError, since the id is an int
```

This relaxed checking, called *lax typing*, applies only to `json` and `map<json>`: other types are checked when the program is compiled.

The conversion happens only in an assignment to a variable, or a field, of the narrower type.
`return check user.id;` in a function returning `int|error` is a compile error, `incompatible types`: assign to an `int` variable first, and return that.

A missing field gives an error, whose message ends in `KeyNotFound`.
Optional field access, `?.`, gives nil instead:

```ballerina
json|error missing = user.email; // an error
json email = check user?.email;  // => ()
```

Fields can be chained: `check comment.user.login` reads a field of a field.

For more control, test or convert the value to `map<json>`, and read it as a map:

```ballerina
if user is map<json> {
    user["email"] = "otto@ex.ism";
}
```

## Converting JSON to records

A record type describes what a JSON document should contain, and checking it field by field by hand is tedious.
`cloneWithType()` converts a JSON value into a record, checking every field on the way, and returns an error if anything does not fit:

```ballerina
type User record {|
    int id;
    string login;
    string name?;
|};

json data = {id: 101, login: "octodog"};
User user = check data.cloneWithType();
user.login // => "octodog"
```

The record type comes from the variable the result is assigned to.
`fromJsonWithType()` does the same for `json` values, and `fromJsonStringWithType()` reads JSON text and converts it in one step:

```ballerina
User other = check string `{"id": 2, "login": "hexacat"}`.fromJsonStringWithType();
```

The rules follow the record type:

- A field of the JSON object with the wrong type, or a required field that is missing, gives an error whose message ends in `ConversionError`; its detail names the field.
- An optional field, `name?`, can be missing.
- A field whose type includes nil, such as `int? reviewId`, accepts JSON `null`, but must still be present.
- A closed record, `record {| ... |}`, rejects fields it does not list; an open record, `record { ... }`, keeps them.
- Nested objects convert to nested records, and arrays to arrays.
- Numbers convert between `int`, `float` and `decimal` as needed, rounding a fraction to the nearest `int`.
- A union of string singletons, such as `"LEFT"|"RIGHT"`, accepts only those strings.
- A `map<T>` field accepts an object with any keys, whose values all fit `T`.

Record field names must match the JSON keys exactly.
Keys such as `avatar_url` are valid field names; a key that is a Ballerina keyword or contains other characters needs a quoted identifier, such as `'type`.

## Converting values to JSON

`toJson()` turns a record, map or array into a `json` value, and `toJsonString()` into JSON text:

```ballerina
User user = {id: 101, login: "octodog"};
user.toJson()       // => {"id":101,"login":"octodog"}
user.toJsonString() // => "{\"id\":101, \"login\":\"octodog\"}"
```

A closed record whose fields are all JSON-compatible can also be assigned to a `json` variable directly.
An open record cannot, since its extra fields could hold values that are not JSON: the compiler reports `incompatible types`.

## Comparing JSON values

`==` compares JSON values by their contents, so two values parsed from differently formatted text are equal if they hold the same data.
The order of an object's keys does not matter to `==`, though it is kept when the value is printed.

## XML

Ballerina also has XML built into the language, with an `xml` type, XML templates and operators to navigate XML; the [XML concept][concept-xml] describes them.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[concept-xml]: https://exercism.org/tracks/ballerina/concepts/xml

[ref-bbe-access-json-elements]: https://ballerina.io/learn/by-example/access-json-elements/
[ref-bbe-json-type]: https://ballerina.io/learn/by-example/json-type/
[ref-spec-json]: https://ballerina.io/spec/lang/2024R1/#section_5.6.11
[wiki-json]: https://en.wikipedia.org/wiki/JSON
