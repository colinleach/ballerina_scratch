# About

An `int`, from the [Numbers concept][concept-numbers], is stored as 64 bits, in [two's complement][wiki-twos-complement]: the leftmost bit is the sign, so a negative number starts with 1s.
*Bitwise operations* work on those bits directly, one position at a time, rather than on the number they make up.

They are used to pack several flags or small values into one integer, to work with binary file formats and network protocols, and in hashing, checksums and graphics.
Most programs never need them, but where they are needed, nothing else will do.
The language specification describes [shift expressions][ref-spec-shift] and [binary bitwise expressions][ref-spec-bitwise].

## Writing bit patterns

Ballerina has no binary literals, such as Java's and Python's `0b1010`: `0b1010` is a compile error, with the puzzling message `undefined symbol 'b1010'`.
Bit patterns are usually written in [hexadecimal][wiki-hexadecimal] instead, with `0x` or `0X` and the digits `0`–`9` and `a`–`f` (in either case), since each hex digit stands for exactly four bits:

```ballerina
int mask = 0xF0;  // => 240, binary 1111 0000
int low = 0x0F;   // => 15, binary 0000 1111
int all = 0xFF;   // => 255, binary 1111 1111
```

The examples in this concept show the bits in comments, since there is no binary literal to show them with.

`toHexString()` gives the hexadecimal digits of an `int`, without the `0x`, and `int:fromHexString` reads them back:

```ballerina
255.toHexString()      // => "ff"
(-1).toHexString()     // => "-1", not "ffffffffffffffff"
int:fromHexString("ff") // => 255
```

`int:fromHexString` returns an `int|error`, as in the [Errors concept][concept-errors], since the string may not be hexadecimal.

Since `toHexString()` writes a negative number with a minus sign, it does not show a negative number's bits.

## AND, OR and XOR

These operators compare two integers bit by bit:

| Operator | Name | A result bit is 1 when |
| -------- | ---- | ---------------------- |
| `&` | AND | both bits are 1 |
| `\|` | OR | either bit is 1, or both |
| `^` | XOR (exclusive or) | exactly one of the bits is 1 |

```ballerina
0xC & 0x5 // => 4,  binary 1100 & 0101 = 0100
0xC | 0x5 // => 13, binary 1100 | 0101 = 1101
0xC ^ 0x5 // => 9,  binary 1100 ^ 0101 = 1001
```

They work only on integers: `true & false` is a compile error, though Java, Python, C and JavaScript all accept it in some form.
`&&` and `||`, from the [Booleans concept][concept-booleans], are the logical operators.
And `^` is not a power, as it is in Julia and R: use `float:pow`, as in `float:pow(2, 3)`, which is `8.0`.

## NOT

`~` flips every bit of one integer.
Since the sign bit flips too, `~x` is always `-x - 1`:

```ballerina
~0xC // => -13
~0   // => -1, all 64 bits set
```

## Masks

A *mask* is an integer whose 1 bits pick out the positions to work on.
Combined with the operators above, it gives the four basic operations on bits:

```ballerina
value | mask   // set the mask's bits to 1
value & ~mask  // clear the mask's bits to 0
value ^ mask   // flip the mask's bits
value & mask   // keep only the mask's bits, to test them
```

A single bit at position `n`, counting from 0 at the right, is `1 << n`, so `(value & (1 << n)) != 0` tests whether that bit is set.

## Shifts

The shift operators move every bit of an integer left or right by a number of positions:

| Operator | Name | Effect |
| -------- | ---- | ------ |
| `<<` | left shift | moves bits left, filling with 0s on the right |
| `>>` | signed right shift | moves bits right, filling with copies of the sign bit on the left |
| `>>>` | unsigned right shift | moves bits right, filling with 0s on the left |

```ballerina
1 << 4    // => 16, binary 1 becomes 1 0000
0x9 >> 2  // => 2,  binary 1001 becomes 10
-16 >> 2  // => -4
-16 >>> 2 // => 4611686018427387900
```

For a non-negative number, `>>` and `>>>` give the same result, and shifting left by `n` multiplies by 2<sup>n</sup>, as long as no 1 bit is shifted out.
For a negative number, `>>` keeps the sign, so `x >> n` divides by 2<sup>n</sup>, rounding down, while `>>>` brings 0s into the sign bit and gives a large positive number.
This is as in Java and JavaScript, though JavaScript works on 32 bits; C and Python have no `>>>`.

Only the lowest 6 bits of the shift amount are used, as in Java, so shifts by 64 or more wrap around, and a negative amount does not shift the other way:

```ballerina
1 << 64 // => 1, the same as 1 << 0
1 << 65 // => 2
1 << 63 // => -9223372036854775808, the sign bit
```

A left shift never panics with an overflow, unlike `+` and `*`: the bits shifted out are lost.

## Precedence

The shifts come after `+` and `-`, so `1 + 2 << 1` is `6`.
Then come the comparisons, and after them `&`, then `^`, then `|`, and last `&&` and `||`.

Since `==` comes before `&`, `value & mask == 0` means `value & (mask == 0)`, which is a compile error, `operator '&' not defined for 'int' and 'boolean'`.
Write `(value & mask) == 0` instead: parentheses make bitwise expressions clearer in any case.

## Bytes

Ballerina also has a `byte` type, for integers from 0 to 255, which arrays of bytes, `byte[]`, use for binary data.
`&` gives a `byte` if either operand is a `byte`, and `|` and `^` if both are.
`>>` and `>>>` on a `byte` give a `byte`, but `<<` and `~` give an `int`, since they can make a larger value:

```ballerina
byte b = 0xF0;
byte low = b & 0x3C;  // => 48
byte half = b >> 1;   // => 120
int doubled = b << 1; // => 480
int flipped = ~b;     // => -241

```

[concept-booleans]: https://exercism.org/tracks/ballerina/concepts/booleans
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[ref-spec-bitwise]: https://ballerina.io/spec/lang/2024R1/#section_6.30
[ref-spec-shift]: https://ballerina.io/spec/lang/2024R1/#section_6.25
[wiki-hexadecimal]: https://en.wikipedia.org/wiki/Hexadecimal
[wiki-twos-complement]: https://en.wikipedia.org/wiki/Two%27s_complement
