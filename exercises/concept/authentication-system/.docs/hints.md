# Hints

## General

- The [Readonly type][ref-bbe-readonly-type] example shows read-only types and values.

## 1. Create an admin that cannot be tampered with

- A record literal whose type is read-only builds a read-only record, and the return type gives the literal its type.
- If a variable has the same name as a field, a record literal can name the variable alone, as in the [Records concept][concept-records].

## 2. List the developers

- A map literal, as in the [Maps concept][concept-maps], whose type is read-only builds a read-only map, and the records inside it are read-only too.

## 3. Freeze an identity

- One function makes a read-only copy of a value, and leaves the original as it was.

## 4. Check whether an identity can be edited

- The type test `is readonly` says whether a value is read-only.
- `!` turns `true` into `false` and back, as in the [Booleans concept][concept-booleans].

## 5. Copy an identity with a new email address

- Changing a field of a read-only record panics, so build a new record with a record literal instead.
- A record literal that is not given a read-only type builds a record that can be changed.
- No `is readonly` test is needed: reading the fields works the same whether the identity is read-only or not.

[concept-booleans]: https://exercism.org/tracks/ballerina/concepts/booleans
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[ref-bbe-readonly-type]: https://ballerina.io/learn/by-example/readonly-type/
