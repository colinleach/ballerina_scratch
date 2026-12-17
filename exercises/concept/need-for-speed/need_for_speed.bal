// TODO: add the fields of a car
public type Car record {|
|};

// TODO: add the field of a track
public type Track record {|
|};

public function newCar(int speed, int batteryDrain) returns Car {
    panic error("Please implement the 'newCar' function");
}

public function newTrack(int distance) returns Track {
    panic error("Please implement the 'newTrack' function");
}

public function drive(Car car) returns Car {
    panic error("Please implement the 'drive' function");
}

public function canFinish(Car car, Track track) returns boolean {
    panic error("Please implement the 'canFinish' function");
}
