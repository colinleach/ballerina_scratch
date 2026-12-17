# Hints

## General

- The [Arrays][ref-bbe-arrays] example shows arrays in use.
- The positions in an array start at 0.
- An array passed to a function is not copied, so a change the function makes to it is a change to the caller's array.

## 1. Retrieve a card from a stack

- Square brackets after an array read a member.

## 2. Exchange a card in the stack

- A member of an array can be assigned a new value, much as a variable can.

## 3. Insert a card at the top of the stack

- The top of the stack is the end of the array.
- One of the array functions adds a member at the end.

## 4. Remove a card from the stack

- One of the array functions removes the member at an index.
- Its result is the card it removed, which you do not need, but cannot simply ignore.

## 5. Remove the top card from the stack

- One of the array functions removes the last member.

## 6. Insert a card at the bottom of the stack

- The bottom of the stack is the start of the array.
- One of the array functions adds a member at the start.

## 7. Remove a card from the bottom of the stack

- One of the array functions removes the first member.

## 8. Check the size of the stack

- An array can tell you how many members it has.
- Compare that with the number given, as in the [Conditionals concept][concept-conditionals].

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[ref-bbe-arrays]: https://ballerina.io/learn/by-example/arrays/
