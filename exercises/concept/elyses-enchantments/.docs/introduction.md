# Introduction

## Arrays

An *array* holds a sequence of values of one type.
Its type is written as the type of its members followed by `[]`, and an array literal lists the members between square brackets:

```ballerina
int[] cards = [5, 9, 7, 1];
float[] prices = [2.5, 4.0];
int[] none = [];
```

### Indexing

The members are numbered from 0, so `cards` has members 0 to 3.
An index in square brackets reads or changes a member:

```ballerina
cards[0] // => 5
cards[3] // => 1

cards[1] = 2;
cards // => [5, 2, 7, 1]
```

Reading an index beyond the end of the array stops the program with an error.

`length()` gives the number of members:

```ballerina
cards.length() // => 4
```

### Adding and removing members

These functions change the array they are called on.
The *start* of an array is index 0, and its *end* is the last index.

```ballerina
int[] stack = [5, 9, 7];

stack.push(1);    // adds 1 at the end: [5, 9, 7, 1]
stack.unshift(8); // adds 8 at the start: [8, 5, 9, 7, 1]

int top = stack.pop();      // removes from the end: top is 1, stack is [8, 5, 9, 7]
int bottom = stack.shift(); // removes from the start: bottom is 8, stack is [5, 9, 7]
int gone = stack.remove(1); // removes index 1: gone is 9, stack is [5, 7]
```

`pop`, `shift` and `remove` return the member they removed.
The result must be used: to discard it, assign it to `_`, as in `_ = stack.pop();`.
The statement `stack.pop();` on its own is a compile error.

### Arrays are shared

Assigning an array to another variable, or passing it to a function, does not copy it: both names refer to the same array.
So a function can change an array that it is given, and the caller sees the change:

```ballerina
function discardTop(int[] stack) {
    _ = stack.pop();
}

int[] cards = [5, 9, 7];
discardTop(cards);
cards // => [5, 9]
```

A function like `discardTop`, with no `returns`, returns nothing.

`==` compares the members of two arrays:

```ballerina
[1, 2, 3] == [1, 2, 3] // => true
```
