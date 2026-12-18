# Hints

## General

- The [JSON type][ref-bbe-json-type] and [Access JSON elements][ref-bbe-access-json-elements] examples show how to read JSON values.

## 1. ID, please!

- Reading a field of a `json` value with a dot gives `json|error`, and `check` passes the error on, as in the [Errors concept][concept-errors].
- Assigning the result to an `int` variable checks that it is an integer.
  Returning it directly, without such a variable, is a compile error.

## 2. What is my name again?

- Here an error must not be passed on, so do not use `check`.
- Optional field access, `?.`, gives nil for a missing field instead of an error.
  Its result is still `json|error`, since the value might not be an object at all.
- `is`, from the [Union Types concept][concept-union-types], tells whether the result is a string.

## 3. User? I hardly know her!

- One function reads JSON text and converts it to a record in one step, taking the record type from what the function returns.

## 4. Yes comments

- A field whose type includes nil accepts `null`, but must still be present; an optional field, marked with `?`, can be missing.
- A field of type `Side` accepts only the two strings of `Side`.
- A map, as in the [Maps concept][concept-maps], has keys that vary, and its values can be records, as in the [Records concept][concept-records].
- A field name in a record must match the JSON key exactly, underscore and all.

## 5. It all ties together

- A mapping constructor can build a `json` object, and a `User` can be one of its values, since all of its fields are JSON.
- One function turns a `json` value into JSON text.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-access-json-elements]: https://ballerina.io/learn/by-example/access-json-elements/
[ref-bbe-json-type]: https://ballerina.io/learn/by-example/json-type/
