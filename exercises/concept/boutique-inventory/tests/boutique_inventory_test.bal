import ballerina/test;

function boutiqueTestInventory() returns Item[] {
    return [
        {name: "Maxi Brown Dress", category: "dresses", price: 65, quantity: 4},
        {name: "Red Short Skirt", category: "skirts", price: 50, quantity: 8},
        {name: "Black Short Skirt", category: "skirts", price: 50, quantity: 0},
        {name: "Bamboo Socks Cats", category: "socks", price: 20, quantity: 15},
        {name: "Denim Pants", category: "trousers", price: 70, quantity: 3},
        {name: "Polka Dot Skirt", category: "skirts", price: 68, quantity: 2}
    ];
}

// Task 1: Sort items by price

@test:Config {groups: ["task-1"]}
function sortsItemsByPrice() {
    Item[] inventory = boutiqueTestInventory();
    Item[] expected = [inventory[3], inventory[1], inventory[2], inventory[0], inventory[5], inventory[4]];
    test:assertEquals(sortByPrice(inventory), expected);
}

@test:Config {groups: ["task-1"]}
function keepsOrderOfItemsWithEqualPrices() {
    Item[] inventory = boutiqueTestInventory().slice(1, 3).reverse();
    test:assertEquals(sortByPrice(inventory), inventory);
}

@test:Config {groups: ["task-1"]}
function sortsEmptyInventory() {
    test:assertEquals(sortByPrice([]), []);
}

@test:Config {groups: ["task-1"]}
function leavesOriginalInventoryUnsorted() {
    Item[] inventory = boutiqueTestInventory();
    Item[] original = inventory.clone();
    _ = sortByPrice(inventory);
    test:assertEquals(inventory, original);
}

// Task 2: Find the cheapest items

@test:Config {groups: ["task-2"]}
function findsTwoCheapestItems() {
    test:assertEquals(cheapestItems(boutiqueTestInventory(), 2), ["Bamboo Socks Cats", "Black Short Skirt"]);
}

@test:Config {groups: ["task-2"]}
function breaksTiesInPriceByName() {
    test:assertEquals(cheapestItems(boutiqueTestInventory(), 3),
            ["Bamboo Socks Cats", "Black Short Skirt", "Red Short Skirt"]);
}

@test:Config {groups: ["task-2"]}
function findsAllItemsWhenCountIsLarge() {
    string[] expected = [
        "Bamboo Socks Cats",
        "Black Short Skirt",
        "Red Short Skirt",
        "Maxi Brown Dress",
        "Polka Dot Skirt",
        "Denim Pants"
    ];
    test:assertEquals(cheapestItems(boutiqueTestInventory(), 10), expected);
}

@test:Config {groups: ["task-2"]}
function findsNoItemsWhenCountIsZero() {
    test:assertEquals(cheapestItems(boutiqueTestInventory(), 0), []);
}

@test:Config {groups: ["task-2"]}
function findsNoItemsWhenCountIsNegative() {
    test:assertEquals(cheapestItems(boutiqueTestInventory(), -1), []);
}

@test:Config {groups: ["task-2"]}
function findsNoItemsInEmptyInventory() {

    test:assertEquals(cheapestItems([], 2), []);
}

// Task 3: Count the stock

@test:Config {groups: ["task-3"]}
function countsTotalQuantity() {
    test:assertEquals(totalQuantity(boutiqueTestInventory()), 32);
}

@test:Config {groups: ["task-3"]}
function countsQuantityOfOneItem() {
    test:assertEquals(totalQuantity(boutiqueTestInventory().slice(0, 1)), 4);
}

@test:Config {groups: ["task-3"]}
function countsZeroForEmptyInventory() {
    test:assertEquals(totalQuantity([]), 0);
}

// Task 4: Count the stock by category

@test:Config {groups: ["task-4"]}
function countsStockByCategory() {
    CategoryStock[] expected = [
        {category: "dresses", quantity: 4},
        {category: "skirts", quantity: 10},
        {category: "socks", quantity: 15},
        {category: "trousers", quantity: 3}
    ];
    test:assertEquals(stockByCategory(boutiqueTestInventory()), expected);
}

@test:Config {groups: ["task-4"]}
function sortsCategoriesByName() {
    Item[] inventory = [
        {name: "Wool Socks", category: "socks", price: 12, quantity: 5},
        {name: "Linen Dress", category: "dresses", price: 80, quantity: 1},
        {name: "Cotton Socks", category: "socks", price: 8, quantity: 7}
    ];
    CategoryStock[] expected = [{category: "dresses", quantity: 1}, {category: "socks", quantity: 12}];
    test:assertEquals(stockByCategory(inventory), expected);
}

@test:Config {groups: ["task-4"]}
function countsNoCategoriesForEmptyInventory() {
    test:assertEquals(stockByCategory([]), []);
}

// Task 5: Restock items that are running low

@test:Config {groups: ["task-5"]}
function restocksItemsBelowThreshold() {
    Item[] inventory = boutiqueTestInventory();
    restock(inventory, 4, 10);
    int[] quantities = inventory.map(item => item.quantity);
    test:assertEquals(quantities, [4, 8, 10, 15, 13, 12]);
}

@test:Config {groups: ["task-5"]}
function restocksEveryItemWithHighThreshold() {
    Item[] inventory = boutiqueTestInventory();
    restock(inventory, 100, 1);
    int[] quantities = inventory.map(item => item.quantity);
    test:assertEquals(quantities, [5, 9, 1, 16, 4, 3]);
}

@test:Config {groups: ["task-5"]}
function restocksNothingWithZeroThreshold() {
    Item[] inventory = boutiqueTestInventory();
    restock(inventory, 0, 5);
    test:assertEquals(inventory, boutiqueTestInventory());
}
