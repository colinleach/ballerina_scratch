import ballerina/time;

public function scheduleAppointment(string appointment) returns time:Civil|error {
    return time:civilFromString(appointment);
}

public function hasPassed(time:Civil appointment) returns boolean|error {
    return check time:utcFromCivil(appointment) < time:utcNow();
}

public function isAfternoonAppointment(time:Civil appointment) returns boolean {
    return appointment.hour >= 12 && appointment.hour < 18;
}

public function description(time:Civil appointment) returns string|error {
    string[] days = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"];
    string[] months = [
        "January",
        "February",
        "March",
        "April",
        "May",
        "June",
        "July",
        "August",
        "September",
        "October",
        "November",
        "December"
    ];
    time:Civil filled = time:utcToCivil(check time:utcFromCivil(appointment));
    time:DayOfWeek? dayOfWeek = filled.dayOfWeek;
    if dayOfWeek is () {
        return error("No day of the week");
    }
    string day = days[dayOfWeek];
    string month = months[appointment.month - 1];
    string hour = appointment.hour < 10 ? string `0${appointment.hour}` : appointment.hour.toString();
    string minute = appointment.minute < 10 ? string `0${appointment.minute}` : appointment.minute.toString();
    return string `You have an appointment on ${day}, ${month} ${appointment.day}, ${appointment.year} at ${hour}:${minute}`;
}

public function anniversaryDate() returns time:Date {
    time:Civil today = time:utcToCivil(time:utcNow());
    return {year: today.year, month: 9, day: 15};
}

public function reminderTime(time:Civil appointment) returns time:Civil|error {
    time:Utc reminder = time:utcAddSeconds(check time:utcFromCivil(appointment), -86400);
    return time:utcToCivil(reminder);
}
