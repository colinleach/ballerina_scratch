# Introduction

## Bitwise Operations

An `int`, from the [Numbers concept][concept-numbers], is stored as 64 bits.
*Bitwise operations* work on those bits directly, one position at a time, rather than on the number they make up.

### Writing bit patterns

Ballerina has no binary literals, such as `0b1010` in Java and Python.
Bit patterns are usually written in hexadecimal instead, with `0x`, since each hex digit stands for exactly four bits:

```ballerina
int mask = 0xF0; // => 240, binary 1111 0000
```

The examples below show the bits in comments.

### AND, OR, XOR and NOT

These operators compare two integers bit by bit:

- `&` (AND) gives a 1 bit where both bits are 1;
- `|` (OR) gives a 1 bit where either bit is 1, or both;
- `^` (XOR, exclusive or) gives a 1 bit where exactly one of the bits is 1.

```ballerina
0xC & 0x5 // => 4,  binary 1100 & 0101 = 0100
0xC | 0x5 // => 13, binary 1100 | 0101 = 1101
0xC ^ 0x5 // => 9,  binary 1100 ^ 0101 = 1001
```

`~` (NOT) flips every bit of one integer.
Because of the way negative numbers are stored, `~x` is always `-x - 1`:

```ballerina
~0xC // => -13
```

### Masks

A *mask* is an integer whose 1 bits pick out the positions to work on.
For example, with `0x5`, binary 0101, as the mask, AND keeps only bits 0 and 2 of a value, counting from 0 at the right, and clears the rest.

### Shifts

The shift operators move every bit of an integer left or right by a number of positions:

- `<<` moves bits left, filling with 0s on the right;
- `>>` moves bits right, filling on the left with copies of the leftmost bit, so that a negative number stays negative;
- `>>>` moves bits right, filling with 0s on the left.

```ballerina
1 << 4    // => 16, binary 1 becomes 1 0000
0x9 >> 2  // => 2,  binary 1001 becomes 10
-16 >> 2  // => -4
-16 >>> 2 // => 4611686018427387900
```

For a number that is not negative, `>>` and `>>>` give the same result.

A mask with a single bit at position `n` is `1 << n`.

### Precedence

`&`, `^` and `|` come after the comparisons, such as `==` and `!=` from the [Conditionals concept][concept-conditionals], so `value & mask == 0` means `value & (mask == 0)`, which is a compile error.
Use parentheses: `(value & mask) == 0`.

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
