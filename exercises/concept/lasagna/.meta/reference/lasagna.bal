const int EXPECTED_BAKE_TIME = 60;
const int MINUTES_PER_LAYER = 2;

public function preparationTime(int layers) returns int {
    return MINUTES_PER_LAYER * layers;
}

public function remainingTime(int minutesInOven) returns int {
    return EXPECTED_BAKE_TIME - minutesInOven;
}

public function totalWorkingTime(int layers, int minutesInOven) returns int {
    return preparationTime(layers) + minutesInOven;
}
