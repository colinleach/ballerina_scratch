public type Car record {|
    int speed;
    int batteryDrain;
    int battery = 100;
    int distance = 0;
|};

public type Track record {|
    int distance;
|};

public function newCar(int speed, int batteryDrain) returns Car {
    return {speed, batteryDrain};
}

public function newTrack(int distance) returns Track {
    return {distance};
}

public function drive(Car car) returns Car {
    if car.battery >= car.batteryDrain {
        car.distance += car.speed;
        car.battery -= car.batteryDrain;
    }
    return car;
}

public function canFinish(Car car, Track track) returns boolean {
    int drivesLeft = car.battery / car.batteryDrain;
    return drivesLeft * car.speed >= track.distance;
}
