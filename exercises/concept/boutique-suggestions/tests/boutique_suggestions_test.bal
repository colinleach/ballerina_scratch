import ballerina/test;

function boutiqueTestTops() returns ClothingItem[] {
    return [
        {name: "Long Sleeve T-shirt", price: 19, baseColor: "red"},
        {name: "Brushwood Shirt", price: 21, baseColor: "brown"},
        {name: "Sano Long Sleeve Shirt", price: 45, baseColor: "yellow"}
    ];
}

function boutiqueTestBottoms() returns ClothingItem[] {
    return [
        {name: "Wonderwall Pants", price: 48, baseColor: "blue"},
        {name: "Terrena Stretch Pants", price: 79, baseColor: "grey"},
        {name: "Happy Hike Studio Pants", price: 99, baseColor: "red"}
    ];
}

// Task 1: List the item names

@test:Config {groups: ["task-1"]}
function listsNamesOfTops() {
    test:assertEquals(itemNames(boutiqueTestTops()),
            ["Long Sleeve T-shirt", "Brushwood Shirt", "Sano Long Sleeve Shirt"]);
}

@test:Config {groups: ["task-1"]}
function listsNameOfOneItem() {
    ClothingItem[] items = [{name: "Wonderwall Pants", price: 48, baseColor: "blue"}];
    test:assertEquals(itemNames(items), ["Wonderwall Pants"]);
}

@test:Config {groups: ["task-1"]}
function listsNoNamesForNoItems() {
    test:assertEquals(itemNames([]), []);
}

// Task 2: Suggest combinations

@test:Config {groups: ["task-2"]}
function combinesOneTopWithOneBottom() {
    ClothingItem top = boutiqueTestTops()[0];
    ClothingItem bottom = boutiqueTestBottoms()[0];
    Outfit[] expected = [{top, bottom}];
    test:assertEquals(combinations([top], [bottom]), expected);
}

@test:Config {groups: ["task-2"]}
function combinesThreeTopsWithThreeBottomsInOrder() {
    ClothingItem[] tops = boutiqueTestTops();
    ClothingItem[] bottoms = boutiqueTestBottoms();
    Outfit[] expected = [
        {top: tops[0], bottom: bottoms[0]},
        {top: tops[0], bottom: bottoms[1]},
        {top: tops[0], bottom: bottoms[2]},
        {top: tops[1], bottom: bottoms[0]},
        {top: tops[1], bottom: bottoms[1]},
        {top: tops[1], bottom: bottoms[2]},
        {top: tops[2], bottom: bottoms[0]},
        {top: tops[2], bottom: bottoms[1]},
        {top: tops[2], bottom: bottoms[2]}
    ];
    test:assertEquals(combinations(tops, bottoms), expected);
}

@test:Config {groups: ["task-2"]}
function combinesTwoTopsWithOneBottom() {
    ClothingItem[] tops = boutiqueTestTops().slice(0, 2);
    ClothingItem bottom = boutiqueTestBottoms()[1];
    Outfit[] expected = [{top: tops[0], bottom}, {top: tops[1], bottom}];
    test:assertEquals(combinations(tops, [bottom]), expected);
}

@test:Config {groups: ["task-2"]}
function combinesNothingWithoutBottoms() {
    test:assertEquals(combinations(boutiqueTestTops(), []), []);
}

// Task 3: Add up outfit prices

@test:Config {groups: ["task-3"]}
function addsUpPricesOfFourOutfits() {
    ClothingItem[] tops = boutiqueTestTops();
    ClothingItem[] bottoms = boutiqueTestBottoms();
    Outfit[] outfits = [
        {top: tops[0], bottom: bottoms[0]},
        {top: tops[0], bottom: bottoms[1]},
        {top: tops[1], bottom: bottoms[0]},
        {top: tops[1], bottom: bottoms[1]}
    ];
    test:assertEquals(outfitPrices(outfits), [67, 98, 69, 100]);
}

@test:Config {groups: ["task-3"]}
function addsUpPriceOfOneOutfit() {
    Outfit[] outfits = [{top: boutiqueTestTops()[2], bottom: boutiqueTestBottoms()[2]}];
    test:assertEquals(outfitPrices(outfits), [144]);
}

@test:Config {groups: ["task-3"]}
function addsUpNoPricesForNoOutfits() {
    test:assertEquals(outfitPrices([]), []);
}

// Task 4: Filter out clashing outfits

@test:Config {groups: ["task-4"]}
function removesOneClashingOutfit() {
    Outfit[] outfits = [{top: boutiqueTestTops()[0], bottom: boutiqueTestBottoms()[2]}];
    test:assertEquals(nonClashing(outfits), []);
}

@test:Config {groups: ["task-4"]}
function keepsOneOutfitThatDoesNotClash() {
    Outfit[] outfits = [{top: boutiqueTestTops()[0], bottom: boutiqueTestBottoms()[0]}];
    test:assertEquals(nonClashing(outfits), outfits);
}

@test:Config {groups: ["task-4"]}
function removesClashingOutfitsAndKeepsOrder() {
    ClothingItem[] tops = boutiqueTestTops();
    ClothingItem[] bottoms = boutiqueTestBottoms();
    Outfit[] outfits = [
        {top: tops[0], bottom: bottoms[0]},
        {top: tops[0], bottom: bottoms[1]},
        {top: tops[0], bottom: bottoms[2]},
        {top: tops[1], bottom: bottoms[2]},
        {top: tops[2], bottom: bottoms[2]}
    ];
    Outfit[] expected = [
        {top: tops[0], bottom: bottoms[0]},
        {top: tops[0], bottom: bottoms[1]},
        {top: tops[1], bottom: bottoms[2]},
        {top: tops[2], bottom: bottoms[2]}
    ];
    test:assertEquals(nonClashing(outfits), expected);
}

// Task 5: Suggest affordable outfits

@test:Config {groups: ["task-5"]}
function suggestsOutfitsWithinBudget() {
    string[] expected = [
        "Long Sleeve T-shirt with Wonderwall Pants for 67",
        "Brushwood Shirt with Wonderwall Pants for 69"
    ];
    test:assertEquals(affordableOutfits(boutiqueTestTops(), boutiqueTestBottoms(), 70), expected);
}

@test:Config {groups: ["task-5"]}
function includesOutfitPricedExactlyAtBudget() {
    test:assertEquals(affordableOutfits(boutiqueTestTops(), boutiqueTestBottoms(), 67),
            ["Long Sleeve T-shirt with Wonderwall Pants for 67"]);
}

@test:Config {groups: ["task-5"]}
function suggestsEveryOutfitForLargeBudget() {
    string[] suggestions = affordableOutfits(boutiqueTestTops(), boutiqueTestBottoms(), 1000);
    test:assertEquals(suggestions.length(), 9);
    test:assertEquals(suggestions[0], "Long Sleeve T-shirt with Wonderwall Pants for 67");
    test:assertEquals(suggestions[1], "Long Sleeve T-shirt with Terrena Stretch Pants for 98");
    test:assertEquals(suggestions[8], "Sano Long Sleeve Shirt with Happy Hike Studio Pants for 144");
}

@test:Config {groups: ["task-5"]}
function suggestsNothingForSmallBudget() {
    test:assertEquals(affordableOutfits(boutiqueTestTops(), boutiqueTestBottoms(), 66), []);
}
