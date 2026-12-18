public type Item record {|
    string name;
    string category;
    int price;
    int quantity;
|};

public type CategoryStock record {|
    string category;
    int quantity;
|};

public function sortByPrice(Item[] inventory) returns Item[] {
    return from Item item in inventory
        order by item.price
        select item;
}

public function cheapestItems(Item[] inventory, int count) returns string[] {
    if count < 1 {
        return [];
    }
    return from Item item in inventory
        order by item.price ascending, item.name ascending
        limit count
        select item.name;
}

public function totalQuantity(Item[] inventory) returns int {
    return from var {quantity} in inventory
        collect sum(quantity);
}

public function stockByCategory(Item[] inventory) returns CategoryStock[] {
    return from var {category, quantity} in inventory
        group by category
        order by category
        select {category, quantity: sum(quantity)};
}

public function restock(Item[] inventory, int threshold, int amount) {
    from Item item in inventory
    where item.quantity < threshold
    do {
        item.quantity += amount;
    };
}
