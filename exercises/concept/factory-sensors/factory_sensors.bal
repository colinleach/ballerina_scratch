public type SensorBrokenError distinct error;

public type OverheatingDetail record {|
    int temperature;
|};

public type OverheatingError distinct error<OverheatingDetail>;

public type MachineDetail record {|
    string[] problems;
|};

public type MachineError distinct error<MachineDetail>;

public function checkHumidity(int humidity) returns error? {
    panic error("Please implement the 'checkHumidity' function");
}

public function checkTemperature(int? temperature) returns error? {
    panic error("Please implement the 'checkTemperature' function");
}

public function monitorMachine(int humidity, int? temperature) returns MachineError? {
    panic error("Please implement the 'monitorMachine' function");
}

public function readHumidity(string text) returns int|error {
    panic error("Please implement the 'readHumidity' function");
}
