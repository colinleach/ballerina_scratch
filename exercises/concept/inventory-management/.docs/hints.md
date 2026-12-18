# Hints

## General

- The [Maps][ref-bbe-maps] example shows how to create, read and change maps.
- A `foreach` loop, from the [Loops concept][concept-loops], goes through the items of an array one at a time.

## 1. Create an inventory from an array of items

- Start from an empty map, written `{}`, and count each item as you meet it.
- Reading a missing key gives nil, which the Elvis operator from the [Nil concept][concept-nil] can replace with a default.
- Assigning to a key adds it, or updates its value.

## 2. Add items to an inventory

- This is much like task 1, but starts from the inventory it is given.

## 3. Decrement items in the inventory

- Check that the item is in the inventory, and that its quantity is above 0, before changing it.
- Testing a value of an optional type with `is`, as in the [Nil concept][concept-nil], narrows its type.
- The narrowing also holds on the right of `&&`, so the second test of an `&&` can use the narrowed value.


## 4. Remove an item from the inventory

- One of the two functions that remove a key does not panic when the key is missing.
- Its result has to be used or discarded with `_ =`.

## 5. List the items in the inventory

- `entries()` gives each key with its value, as a tuple from the [Tuples concept][concept-tuples].
- `push` adds a member to the end of an array, as in the [Arrays concept][concept-arrays].

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-maps]: https://ballerina.io/learn/by-example/maps/
