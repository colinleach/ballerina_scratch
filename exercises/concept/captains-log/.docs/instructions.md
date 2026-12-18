# Instructions

Mary is a big fan of the TV series _Star Trek: The Next Generation_.
She often plays pen-and-paper role-playing games, where she and her friends pretend to be the crew of the _Starship Enterprise_.
Mary's character is Captain Picard, which means that she has to keep the captain's log.
She loves the creative part of the game, but does not like making up random data on the spot.

Help Mary by writing random generators for data that often appears in the captain's log.

Since the results are random, the tests call each function many times, and check every result, and that the results vary as they should.

## 1. Generate a random planet

The _Starship Enterprise_ encounters many planets on its travels.
Planets in the Star Trek universe are divided into classes, according to their properties.
For example, Earth is a class M planet.
The planetary classes are D, H, J, K, L, M, N, R, T and Y.

Implement the `randomPlanet` function, which returns one of the planetary classes at random, as a one-letter `string`, or an error from the `random` module, so its return type is `string|error`.

```ballerina
randomPlanet() // => "K", for example
```

## 2. Generate a random starship registry number

The Enterprise, registry number NCC-1701, is not the only starship flying around!
When it meets another starship, Mary needs to log that starship's registry number.

Registry numbers start with the prefix `"NCC-"`, followed by a number from 1000 to 9999, including both.

Implement the `randomShipRegistryNumber` function, which returns a random starship registry number, as a `string`, or an error from the `random` module (`string|error`).

```ballerina
randomShipRegistryNumber() // => "NCC-1947", for example
```

## 3. Generate a random stardate

What use is a log without dates?

A stardate is a `float`.
The adventures of the _Starship Enterprise_ in the first season of _The Next Generation_ take place between the stardates 41000.0 and 42000.0.
The "4" stands for the 24th century, and the "1" for the first season.

Implement the `randomStardate` function, which returns a random `float` from 41000.0 up to, but not including, 42000.0.
Its return type is a plain `float`, since the function that makes a random `float` cannot fail.

```ballerina
randomStardate() // => 41458.15721310934, for example
```

## 4. Generate a rounded stardate

There have been complaints about the number of decimal places in stardates, so Mary decides to round the stardates in her logs to one decimal place.

This could be done by rounding the results of `randomStardate`, but there is a simpler way.

Implement the `randomRoundedStardate` function, which returns a random `float` from 41000.0 to 42000.0, including both, with a single decimal place, or an error from the `random` module (`float|error`).
Every possible value, from 41000.0, 41000.1, 41000.2 and so on up to 42000.0, should be equally likely.

```ballerina
randomRoundedStardate() // => 41732.6, for example
```

## 5. Pick some random starships

One version of the game involves meeting other starships, and Mary needs a selection of them.

There is a full list of possible starships, but only a few of them are needed in each game, chosen at random.

Implement the `pickStarships` function, which takes an array of different starship registry numbers, a `string[]`, and the number of starships needed, an `int`.
It returns an array of that many starships, a `string[]`, chosen at random from the list, with no starship chosen twice, or an error from the `random` module (`string[]|error`).

The number needed is never negative, and never more than the length of the list.
Do not change the list itself.

```ballerina
pickStarships(["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"], 2)
// => ["NCC-1228", "NCC-5011"], for example
```
