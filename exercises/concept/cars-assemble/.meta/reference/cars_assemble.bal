const int CARS_PER_HOUR_AT_SPEED_ONE = 221;

public function successRate(int speed) returns float {
    if speed == 0 {
        return 0.0;
    } else if speed <= 4 {
        return 1.0;
    } else if speed <= 8 {
        return 0.9;
    } else if speed == 9 {
        return 0.8;
    } else {
        return 0.77;
    }
}

public function productionRatePerHour(int speed) returns float {
    return CARS_PER_HOUR_AT_SPEED_ONE * speed * successRate(speed);
}

public function workingItemsPerMinute(int speed) returns int {
    return <int>float:floor(productionRatePerHour(speed) / 60);
}
