# Instructions

Your friend has just sent you a message with an important secret.
So that others cannot easily read it, they encrypted the message with a series of bit manipulations.
You need to write the functions that help to decrypt it.

The examples below write values in hexadecimal, with their bits in the comments.
When a test fails, though, its message shows the values in decimal: `0x7` is `7`, and `0xF0` is `240`.

## 1. Shift back the bits

The first step in decrypting the message is to undo the shifting done by the encryption, by shifting the bits back to the right.
Later steps in the decryption assume that 0s are brought in on the left, even for negative values.

Implement the `shiftBack` function, which takes a value, an `int`, and the number of places to shift it, an `int` from 0 to 63, and returns the shifted value.

```ballerina
shiftBack(0x9, 2) // => 0x2, binary 1001 becomes 0010
```

## 2. Set some bits

Next, some bits need to be set to 1.

Implement the `setBits` function, which takes a value and a mask, both `int`s.
It returns the value with each bit set to 1 where the bit in the mask is 1.
All other bits are kept unchanged.

```ballerina
setBits(0x6, 0x5) // => 0x7, binary 0110 with mask 0101 gives 0111
```

## 3. Flip specific bits

Some bits were flipped during encryption, and need to be flipped back.

Implement the `flipBits` function, which takes a value and a mask, both `int`s.
It returns the value with each bit flipped where the bit in the mask is 1: a 0 becomes 1, and a 1 becomes 0.
All other bits are kept unchanged.

```ballerina
flipBits(0xC, 0x5) // => 0x9, binary 1100 with mask 0101 gives 1001
```

## 4. Clear specific bits

Some bits always decrypt to 0.

Implement the `clearBits` function, which takes a value and a mask, both `int`s.
It returns the value with each bit set to 0 where the bit in the mask is 1.
All other bits are kept unchanged.

```ballerina
clearBits(0x6, 0x5) // => 0x2, binary 0110 with mask 0101 gives 0010
```

## 5. Check a bit

Finally, to check your work, you need to look at single bits of the decrypted message.

Implement the `isBitSet` function, which takes a value, an `int`, and a bit position, an `int` from 0 to 63, counting from 0 at the right.
It returns `true` if the bit at that position is 1, and `false` otherwise.

```ballerina
isBitSet(0x5, 0) // => true,  binary 0101
isBitSet(0x5, 1) // => false
isBitSet(0x5, 2) // => true
```

Position 63 is the leftmost bit, which is 1 in every negative number.
