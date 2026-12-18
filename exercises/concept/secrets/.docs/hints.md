# Hints

## General

- Each task needs one or two operators, from the introduction.
- Draw the bits of the examples on paper, and compare each pair of bits with the result.

## 1. Shift back the bits

- There are two right shifts, which differ in what they bring in on the left.
  Only one of them brings in 0s for a negative value.

## 2. Set some bits

- A result bit should be 1 if the value's bit is 1, or the mask's bit is 1, or both.

## 3. Flip specific bits

- Flipping a bit where the mask is 1, and keeping it where the mask is 0, gives a 1 bit where exactly one of the two bits is 1.

## 4. Clear specific bits

- One operator keeps only the bits where both of its operands have a 1.
- So the value needs a mask that has a 0 where the given mask has a 1, and a 1 everywhere else: another operator turns one into the other.

## 5. Check a bit

- Shifting `1` left by the position makes a mask with only that bit set.
- `&` comes after `==` and `!=`, so put the bitwise part in parentheses.
- The bit at position 63 is the sign bit, so a value with it set is negative: compare with 0 in a way that works for negative values too.
