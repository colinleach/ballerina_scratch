import ballerina/time;

public function scheduleAppointment(string appointment) returns time:Civil|error {
    panic error("Please implement the 'scheduleAppointment' function");
}

public function hasPassed(time:Civil appointment) returns boolean|error {
    panic error("Please implement the 'hasPassed' function");
}

public function isAfternoonAppointment(time:Civil appointment) returns boolean {
    panic error("Please implement the 'isAfternoonAppointment' function");
}

public function description(time:Civil appointment) returns string|error {
    panic error("Please implement the 'description' function");
}

public function anniversaryDate() returns time:Date {
    panic error("Please implement the 'anniversaryDate' function");
}

public function reminderTime(time:Civil appointment) returns time:Civil|error {
    panic error("Please implement the 'reminderTime' function");
}
