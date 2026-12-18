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
    panic error("Please implement the 'sortByPrice' function");
}

public function cheapestItems(Item[] inventory, int count) returns string[] {
    panic error("Please implement the 'cheapestItems' function");
}

public function totalQuantity(Item[] inventory) returns int {
    panic error("Please implement the 'totalQuantity' function");
}

public function stockByCategory(Item[] inventory) returns CategoryStock[] {
    panic error("Please implement the 'stockByCategory' function");
}

public function restock(Item[] inventory, int threshold, int amount) {
    panic error("Please implement the 'restock' function");
}
