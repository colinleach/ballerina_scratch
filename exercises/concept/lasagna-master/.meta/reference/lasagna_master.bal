public function preparationTime(string[] layers, int averageTime = 2) returns int {
    return layers.length() * averageTime;
}

public function quantities(string... layers) returns [int, float] {
    int noodles = 0;
    float sauce = 0.0;
    foreach string layer in layers {
        if layer == "noodles" {
            noodles += 50;
        } else if layer == "sauce" {
            sauce += 0.2;
        }
    }
    return [noodles, sauce];
}

public function addSecretIngredient(string[] friendsList, string[] myList) {
    myList[myList.length() - 1] = friendsList[friendsList.length() - 1];
}

public function scaleRecipe(float[] amounts, int portions) returns float[] {
    float[] scaled = [];
    foreach float amount in amounts {
        scaled.push(amount * portions / 2);
    }
    return scaled;
}

public function planLasagna(string[] layers) returns [int, int, float] {
    var [noodles, sauce] = quantities(...layers);
    return [preparationTime(layers), noodles, sauce];
}
