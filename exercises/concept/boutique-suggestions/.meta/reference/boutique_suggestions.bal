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
    return from ClothingItem item in items
        select item.name;
}

public function combinations(ClothingItem[] tops, ClothingItem[] bottoms) returns Outfit[] {
    return from ClothingItem top in tops
        from ClothingItem bottom in bottoms
        select {top, bottom};
}

public function outfitPrices(Outfit[] outfits) returns int[] {
    return from Outfit outfit in outfits
        select outfit.top.price + outfit.bottom.price;
}

public function nonClashing(Outfit[] outfits) returns Outfit[] {
    return from Outfit outfit in outfits
        where outfit.top.baseColor != outfit.bottom.baseColor
        select outfit;
}

public function affordableOutfits(ClothingItem[] tops, ClothingItem[] bottoms, int budget) returns string[] {
    return from ClothingItem top in tops
        from ClothingItem bottom in bottoms
        let int price = top.price + bottom.price
        where price <= budget
        select top.name + " with " + bottom.name + " for " + price.toString();
}
