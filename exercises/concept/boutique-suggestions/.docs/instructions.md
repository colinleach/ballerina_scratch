# Instructions

You work at an online fashion boutique.
You have an idea for a new feature on the website, which suggests outfits to customers: which outfits are possible, what they cost, and which colors clash.

Each item of clothing is a `ClothingItem` record, which the stub already declares:

```ballerina
public type ClothingItem record {|
    string name;
    int price;
    string baseColor;
|};
```

An outfit is an `Outfit` record, with one item as its top and one as its bottom:

```ballerina
public type Outfit record {|
    ClothingItem top;
    ClothingItem bottom;
|};
```

Every task can be solved with a query expression.

The examples below use these items, and show records in their results by the names of these variables:

```ballerina
ClothingItem shirt = {name: "Dress shirt", price: 35, baseColor: "blue"};
ClothingItem tee = {name: "Casual shirt", price: 20, baseColor: "black"};
ClothingItem jeans = {name: "Jeans", price: 30, baseColor: "blue"};
ClothingItem trousers = {name: "Dress trousers", price: 75, baseColor: "black"};
```

## 1. List the item names

Implement the `itemNames` function, which takes an array of clothing items, a `ClothingItem[]`.
It returns the items' names, a `string[]`, in the same order.

```ballerina
itemNames([shirt, jeans]) // => ["Dress shirt", "Jeans"]
```

## 2. Suggest combinations

Implement the `combinations` function, which takes an array of tops and an array of bottoms, both `ClothingItem[]`.
It returns every outfit that combines one top with one bottom, an `Outfit[]`.

The outfits for the first top come first, with the bottoms in order, then those for the second top, and so on.

```ballerina
combinations([shirt, tee], [jeans, trousers])
// => [{top: shirt, bottom: jeans}, {top: shirt, bottom: trousers},
//     {top: tee, bottom: jeans}, {top: tee, bottom: trousers}]
```

## 3. Add up outfit prices

Implement the `outfitPrices` function, which takes an array of outfits, an `Outfit[]`.
It returns the price of each outfit, the price of its top plus the price of its bottom, as an `int[]` in the same order.

```ballerina
outfitPrices(combinations([shirt, tee], [jeans, trousers])) // => [65, 110, 50, 95]
```

## 4. Filter out clashing outfits

An outfit clashes when its top and its bottom have the same base color.

Implement the `nonClashing` function, which takes an array of outfits, an `Outfit[]`.
It returns the outfits that do not clash, an `Outfit[]`, in the same order.

```ballerina
nonClashing(combinations([shirt, tee], [jeans, trousers]))
// => [{top: shirt, bottom: trousers}, {top: tee, bottom: jeans}]
```

## 5. Suggest affordable outfits

Some customers have a budget.

Implement the `affordableOutfits` function, which takes an array of tops and an array of bottoms, both `ClothingItem[]`, and a budget, an `int`.
It returns a description of each outfit whose price is at most the budget, a `string[]`, in the same order as in task 2.
Each description is the top's name, `" with "`, the bottom's name, `" for "` and the outfit's price.

```ballerina
affordableOutfits([shirt, tee], [jeans, trousers], 65)
// => ["Dress shirt with Jeans for 65", "Casual shirt with Jeans for 50"]
```
