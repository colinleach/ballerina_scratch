# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she uses only the cards 1 to 10, so her stack of cards can be represented by an array of integers, `int[]`.
The position of a card in the stack is its index in the array, starting from 0.
The *bottom* of the stack is the start of the array, at index 0, and the *top* is the end of the array.

Each function that changes the stack changes the array it is given, then returns it.

## 1. Retrieve a card from a stack

Complete the `getItem` function, which takes a stack, `stack`, and a position, `position`, and returns the card at that position:

```ballerina
getItem([1, 2, 4, 1], 2)
// => 4
```

## 2. Exchange a card in the stack

Perform some sleight of hand and exchange a card.

Complete the `setItem` function, which takes a stack, `stack`, a position, `position`, and a card, `replacementCard`.
It puts the replacement card at that position, in place of the card that was there, and returns the stack:

```ballerina
setItem([1, 2, 4, 1], 2, 6)
// => [1, 2, 6, 1]
```

## 3. Insert a card at the top of the stack

Make a card appear by putting a new card on the top of the stack.

Complete the `insertItemAtTop` function, which takes a stack, `stack`, and a card, `newCard`, and returns the stack with the new card at the top:

```ballerina
insertItemAtTop([5, 9, 7, 1], 8)
// => [5, 9, 7, 1, 8]
```

## 4. Remove a card from the stack

Make a card disappear by removing it from the stack.

Complete the `removeItem` function, which takes a stack, `stack`, and a position, `position`, and returns the stack without the card at that position:

```ballerina
removeItem([3, 2, 6, 4, 8], 2)
// => [3, 2, 4, 8]
```

## 5. Remove the top card from the stack

Make a card disappear by removing the card at the top of the stack.

Complete the `removeItemFromTop` function, which takes a stack, `stack`, and returns the stack without its top card.
The stack always has at least one card.

```ballerina
removeItemFromTop([3, 2, 6, 4, 8])
// => [3, 2, 6, 4]
```

## 6. Insert a card at the bottom of the stack

Make a card appear by putting a new card at the bottom of the stack.

Complete the `insertItemAtBottom` function, which takes a stack, `stack`, and a card, `newCard`, and returns the stack with the new card at the bottom:

```ballerina
insertItemAtBottom([5, 9, 7, 1], 8)
// => [8, 5, 9, 7, 1]
```

## 7. Remove a card from the bottom of the stack

Make a card disappear by removing the card at the bottom of the stack.

Complete the `removeItemAtBottom` function, which takes a stack, `stack`, and returns the stack without its bottom card.
The stack always has at least one card.

```ballerina
removeItemAtBottom([8, 5, 9, 7, 1])
// => [5, 9, 7, 1]
```

## 8. Check the size of the stack

Complete the `checkSizeOfStack` function, which takes a stack, `stack`, and a number of cards, `stackSize`.
It returns `true` if the stack has exactly that number of cards, and `false` otherwise:

```ballerina
checkSizeOfStack([3, 2, 6, 4, 8], 4)
// => false
```
