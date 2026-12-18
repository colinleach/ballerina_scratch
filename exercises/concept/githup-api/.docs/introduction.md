# Introduction

## JSON

JSON is the most common format for data sent between programs, such as the requests and responses of web services.
Ballerina has a built-in `json` type for JSON values, and functions to read and write JSON text, and to turn JSON into records, from the [Records concept][concept-records].

### The `json` type

`json` is a union type, as in the [Union Types concept][concept-union-types], of everything a JSON document can hold.
That is nil, `boolean`, `int`, `float`, `decimal`, `string`, arrays of `json`, and maps of `json`, `map<json>`; `decimal` is another kind of number, for exact decimal fractions.
JSON's `null` is nil, `()`, from the [Nil concept][concept-nil], and JSON's objects are maps, as in the [Maps concept][concept-maps].

Map and array literals build JSON values directly; as in a record literal, keys can be written without quotes:

```ballerina
json user = {id: 101, login: "octodog", name: ()};
```

### From and to JSON text

`fromJsonString()` reads JSON text, and returns `json|error`, since the text may not be valid JSON:

```ballerina
string text = "{\"id\": 10, \"name\": \"Otto\"}";
json otto = check text.fromJsonString();
```

`toJsonString()` turns a JSON value into JSON text:

```ballerina
json point = {x: 1, y: 2};
point.toJsonString() // => "{\"x\":1, \"y\":2}"
```

### Reading fields

Since a `json` value might not be an object, or might not have a field, reading a field with a dot gives `json|error`, and `check`, from the [Errors concept][concept-errors], passes any error on:

```ballerina
int id = check otto.id; // => 10
```

Assigning the result to a narrower type, such as `int`, checks its type when the program runs, and gives an error if it does not match.
The narrower type must come from a variable, as above: in a function that returns `int|error`, `return check otto.id;` is a compile error, `incompatible types: expected '(int|error)', found '(json|error)'`.

A missing field is an error too, but optional field access, `?.`, gives nil instead: `check otto?.email` is `()`.

### Converting JSON to records

`cloneWithType()` converts a JSON value into the record type it is assigned to, checking every field, and returns an error if anything does not fit:

```ballerina
type User record {|
    int id;
    string login;
    string name?;
|};

json data = {id: 101, login: "octodog"};
User octodog = check data.cloneWithType();
octodog.login // => "octodog"
```

`fromJsonStringWithType()` reads JSON text and converts it in one step.

The record type sets the rules:

- A required field must be present, with the right type.
- An optional field, such as `name?`, can be missing.
- A field whose type includes nil, such as `int? reviewId`, accepts JSON `null`, but must be present.
- A closed record rejects JSON fields it does not list.
- A field of a union of strings, such as `"LEFT"|"RIGHT"`, accepts only those strings, and a `map<T>` field accepts an object with any keys.

Record field names must match the JSON keys exactly, so a key such as `avatar_url` becomes a field named `avatar_url`.

### Converting records to JSON

`toJson()` turns a record into a `json` value, and `toJsonString()` turns it into JSON text:

```ballerina
octodog.toJson()       // => {"id":101,"login":"octodog"}
octodog.toJsonString() // => "{\"id\":101, \"login\":\"octodog\"}"
```

An optional field that is absent from the record is left out of the JSON.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
