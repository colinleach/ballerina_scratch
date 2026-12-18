public type ClothingItem record {|
    string name;
    int price;
    string baseColor;
|};

public type Outfit record {|
    ClothingItem top;
    ClothingItem bottom;
|};

public function itemNames(ClothingItem[] items) returns string[] {
    panic error("Please implement the 'itemNames' function");
}

public function combinations(ClothingItem[] tops, ClothingItem[] bottoms) returns Outfit[] {
    panic error("Please implement the 'combinations' function");
}

public function outfitPrices(Outfit[] outfits) returns int[] {
    panic error("Please implement the 'outfitPrices' function");
}

public function nonClashing(Outfit[] outfits) returns Outfit[] {
    panic error("Please implement the 'nonClashing' function");
}

public function affordableOutfits(ClothingItem[] tops, ClothingItem[] bottoms, int budget) returns string[] {
    panic error("Please implement the 'affordableOutfits' function");
}
