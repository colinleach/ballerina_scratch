# About

An *array* is an ordered sequence of values of one type, which can grow and shrink.
The [Arrays][ref-bbe-arrays] example gives a short tour.

## Array types and literals

An array type is the member type followed by `[]`: `int[]` is an array of integers, and `string[]` an array of strings.
An array literal lists the members between square brackets, separated by commas:

```ballerina
int[] cards = [5, 9, 7, 1];
string[] names = ["Elyse", "Ann"];
int[] none = [];
```

A literal can include the members of another array, with `...`:

```ballerina
int[] more = [...cards, 3]; // => [5, 9, 7, 1, 3]
```

`io:println` prints an array in a form much like a literal, `[5,9,7,1]`, and `toString()` gives the same as a string.

## Indexing

Members are numbered from 0, so the last member of `cards` is `cards[cards.length() - 1]`.
Ballerina has no negative indexes, as Python has: `cards[-1]` panics.

```ballerina
cards[0] // => 5
cards[3] // => 1
cards[4] // panics: array index out of range: index: 4, size: 4
```

Reading a member beyond the end panics, but *assigning* to one does not.
It makes the array longer, and fills any gap with the type's *filler value*: `0` for `int`, `0.0` for `float`, `""` for `string` and `false` for `boolean`:

```ballerina
int[] grow = [];
grow[2] = 5;
grow // => [0, 0, 5]
```

This is rarely what you want; `push` states the intention more clearly.

## Library functions

As with the `string` module in the [Strings concept][concept-strings], the functions for arrays are in a module, `array`, and are usually called as methods.

### Length

`length()` gives the number of members:

```ballerina
cards.length() // => 4
[].length()    // => 0
```

### Adding and removing members

These functions change the array they are called on.
The *start* of an array is index 0, and its *end* is the last index.

| Function       | Effect                                         | Returns               |
| -------------- | ---------------------------------------------- | --------------------- |
| `push(x)`      | adds `x` at the end                            | nothing               |
| `pop()`        | removes the last member                        | the member removed    |
| `unshift(x)`   | adds `x` at the start, moving the others along | nothing               |
| `shift()`      | removes the first member                       | the member removed    |
| `remove(i)`    | removes the member at index `i`                | the member removed    |

`push` and `unshift` accept several values at once, as in `cards.push(3, 4)`.

```ballerina
int[] stack = [5, 9, 7];
stack.push(1);         // stack is now [5, 9, 7, 1]
stack.unshift(8);      // stack is now [8, 5, 9, 7, 1]
int top = stack.pop(); // top is 1; stack is now [8, 5, 9, 7]
int bottom = stack.shift(); // bottom is 8; stack is now [5, 9, 7]
int gone = stack.remove(1); // gone is 9; stack is now [5, 7]
```

`pop` and `shift` panic on an empty array, and `remove` panics on an index out of range.

The result of `pop`, `shift` or `remove` cannot simply be ignored: the statement `stack.pop();` is a compile error, `variable assignment is required`.
Assign it to `_` to discard it:

```ballerina
_ = stack.pop();
```

### Slices

`slice(start, end)` returns a new array of the members from `start` up to, but not including, `end`, just as `substring` does for strings.
Without `end`, it goes to the end of the array.
It leaves the original array as it was:

```ballerina
int[] hand = [3, 2, 6, 4, 8];
hand.slice(1, 3) // => [2, 6]
hand.slice(2)    // => [6, 4, 8]
hand             // => [3, 2, 6, 4, 8]
```

### Other functions

The `array` module has many more functions, such as `indexOf`, `reverse` and `sort`.
Some of them take functions as arguments, which the [Higher-Order Functions concept][concept-higher-order-functions] explains, and `indexOf` returns `int?`, from the [Nil concept][concept-nil].
The [Sorting concept][concept-sorting] covers `sort`.

## Arrays are shared, not copied

An array is a *structured* value: assigning it to another variable, or passing it to a function, gives a second name for the same array.
A change made through one name is seen through the other:

```ballerina
int[] a = [1, 2, 3];
int[] b = a;
b[0] = 42;
a // => [42, 2, 3]
```

This is the same as in Java, JavaScript and Python, and unlike Go's fixed-size arrays or C++'s `std::vector`, which are copied.

So a function can change an array it is given:

```ballerina
function discardTop(int[] stack) {
    _ = stack.pop();
}

int[] cards = [5, 9, 7];
discardTop(cards);
cards // => [5, 9]
```

A function parameter cannot be assigned a new value, as the [Basics concept][concept-basics] says, but the members of an array parameter can be changed.

`clone()` makes a copy, which can be changed without affecting the original:

```ballerina
int[] c = a.clone();
c[0] = 1;
a // => [42, 2, 3], unchanged
```

## Comparing arrays

`==` compares the members of two arrays, in order, while `===` tests whether they are the same array:

```ballerina
int[] x = [1, 2, 3];
int[] y = [1, 2, 3];
int[] z = x;

x == y  // => true
x === y // => false: two different arrays
x === z // => true: the same array
```

This differs from Java, where `==` on arrays compares identity, and from JavaScript, where `==` on arrays does the same.

## Fixed-length arrays

A length in the brackets, as in `int[3]`, makes an array of fixed length.
A literal with fewer members is filled with filler values, and the functions that change the length, such as `push`, are compile errors:

```ballerina
int[3] point = [1, 2]; // => [1, 2, 0]
point[2] = 5;          // allowed
point.push(4);         // compile error: cannot call 'push' on fixed length list(s) of type 'int[3]'
point[3]               // compile error: list index out of range: index: '3'
```

## Nested arrays

The members of an array can be arrays, as in a grid:

```ballerina
int[][] grid = [[1, 2], [3, 4]];
grid[1][0]      // => 3
grid.length()   // => 2
```

[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-sorting]: https://exercism.org/tracks/ballerina/concepts/sorting
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-arrays]: https://ballerina.io/learn/by-example/arrays/
