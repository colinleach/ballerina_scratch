# Instructions

In this exercise you will simulate the first turn of a [Blackjack][wiki-blackjack] game.

You will receive two cards, and will be able to see the dealer's face-up card.
Each card is represented by a string, such as `"ace"`, `"king"`, `"three"` or `"two"`.
The values of the cards are:

| Card    | Value | Card    | Value |
| ------- | ----- | ------- | ----- |
| `ace`   | 11    | `eight` | 8     |
| `two`   | 2     | `nine`  | 9     |
| `three` | 3     | `ten`   | 10    |
| `four`  | 4     | `jack`  | 10    |
| `five`  | 5     | `queen` | 10    |
| `six`   | 6     | `king`  | 10    |
| `seven` | 7     | other   | 0     |

**Note**: in Blackjack an ace can usually count as 1 or 11, but for simplicity we will assume that it always counts as 11.

Depending on your two cards and the dealer's card, there is a strategy for the first turn of the game, in which you have the following options:

- Stand (`"S"`)
- Hit (`"H"`)
- Split (`"P"`)
- Automatically win (`"W"`)

Although it is not optimal yet, you will follow the strategy your friend Alex has been developing, which is as follows:

- If you have a pair of aces, you must always split them.
- If you have a Blackjack (two cards worth 21 in total), and the dealer does not have an ace, a face card or a ten, you automatically win.
  If the dealer does have any of those cards, you must stand and wait for the reveal of the other card.
- If your cards are worth 17 to 20 in total, you should always stand.
- If your cards are worth 12 to 16 in total, you should stand, unless the dealer's card is worth 7 or more, in which case you should hit.
- If your cards are worth 11 or less in total, you should always hit.

## 1. Calculate the value of any given card

Complete the `parseCard` function, which takes a card, `card`, and returns its value:

```ballerina
parseCard("ace")
// => 11
```

## 2. Implement the decision logic for the first turn

Complete the `firstTurn` function, which takes your two cards, `card1` and `card2`, and the dealer's card, `dealerCard`.
It returns the option to choose, following Alex's strategy:

```ballerina
firstTurn("ace", "ace", "jack")
// => "P"

firstTurn("ace", "king", "ace")
// => "S"

firstTurn("five", "queen", "ace")
// => "H"
```

[wiki-blackjack]: https://en.wikipedia.org/wiki/Blackjack
