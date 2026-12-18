import ballerina/test;
import ballerina/time;

// Task 1: Parse an appointment date

@test:Config {groups: ["task-1"]}
function parsesAnAppointmentInJuly() returns error? {
    time:Civil appointment = check scheduleAppointment("2023-07-25T13:45:00Z");
    test:assertEquals([appointment.year, appointment.month, appointment.day], [2023, 7, 25]);
    test:assertEquals([appointment.hour, appointment.minute], [13, 45]);
}

@test:Config {groups: ["task-1"]}
function parsesAnAppointmentInDecember() returns error? {
    time:Civil appointment = check scheduleAppointment("2019-12-31T09:05:00Z");
    test:assertEquals([appointment.year, appointment.month, appointment.day], [2019, 12, 31]);
    test:assertEquals([appointment.hour, appointment.minute], [9, 5]);
}

@test:Config {groups: ["task-1"]}
function appointmentWithoutTimeZoneIsAnError() {
    test:assertTrue(scheduleAppointment("2023-07-25T13:45:00") is error);
}

@test:Config {groups: ["task-1"]}
function appointmentInUsFormatIsAnError() {
    test:assertTrue(scheduleAppointment("07/25/2023 13:45:00") is error);
}

@test:Config {groups: ["task-1"]}
function appointmentOnAnImpossibleDateIsAnError() {
    test:assertTrue(scheduleAppointment("2023-02-30T10:00:00Z") is error);
}

// Task 2: Check if an appointment has already passed

@test:Config {groups: ["task-2"]}
function appointmentLastCenturyHasPassed() {
    time:Civil appointment = {year: 1999, month: 12, day: 31, hour: 9, minute: 0, utcOffset: {hours: 0, minutes: 0}};
    test:assertEquals(hasPassed(appointment), true);
}

@test:Config {groups: ["task-2"]}
function appointmentAMinuteAgoHasPassed() {
    time:Civil appointment = time:utcToCivil(time:utcAddSeconds(time:utcNow(), -60));
    test:assertEquals(hasPassed(appointment), true);
}

@test:Config {groups: ["task-2"]}
function appointmentTomorrowHasNotPassed() {
    time:Civil appointment = time:utcToCivil(time:utcAddSeconds(time:utcNow(), 86400));
    test:assertEquals(hasPassed(appointment), false);
}

@test:Config {groups: ["task-2"]}
function appointmentNextCenturyHasNotPassed() {
    time:Civil appointment = {year: 2150, month: 1, day: 1, hour: 10, minute: 0, utcOffset: {hours: 0, minutes: 0}};
    test:assertEquals(hasPassed(appointment), false);
}

@test:Config {groups: ["task-2"]}
function appointmentWithoutTimeZoneIsAnErrorWhenChecked() {
    time:Civil appointment = {year: 2023, month: 3, day: 29, hour: 15, minute: 0};
    test:assertTrue(hasPassed(appointment) is error);
}

// Task 3: Check if an appointment is in the afternoon

@test:Config {groups: ["task-3"]}
function appointmentAtNoonIsInTheAfternoon() {
    test:assertTrue(isAfternoonAppointment({year: 2023, month: 3, day: 29, hour: 12, minute: 0}));
}

@test:Config {groups: ["task-3"]}
function appointmentAtThreeIsInTheAfternoon() {
    test:assertTrue(isAfternoonAppointment({year: 2023, month: 3, day: 29, hour: 15, minute: 0}));
}

@test:Config {groups: ["task-3"]}
function appointmentJustBeforeSixIsInTheAfternoon() {
    test:assertTrue(isAfternoonAppointment({year: 2023, month: 3, day: 29, hour: 17, minute: 59}));
}

@test:Config {groups: ["task-3"]}
function appointmentJustBeforeNoonIsNotInTheAfternoon() {
    test:assertFalse(isAfternoonAppointment({year: 2023, month: 3, day: 29, hour: 11, minute: 59}));
}

@test:Config {groups: ["task-3"]}
function appointmentAtSixIsNotInTheAfternoon() {
    test:assertFalse(isAfternoonAppointment({year: 2023, month: 3, day: 29, hour: 18, minute: 0}));
}

// Task 4: Describe the time and date of the appointment

@test:Config {groups: ["task-4"]}
function describesAnAfternoonAppointment() {
    time:Civil appointment = {year: 2023, month: 3, day: 29, hour: 15, minute: 0, utcOffset: {hours: 0, minutes: 0}};
    test:assertEquals(description(appointment), "You have an appointment on Wednesday, March 29, 2023 at 15:00");
}

@test:Config {groups: ["task-4"]}
function describesAMorningAppointment() {
    time:Civil appointment = {year: 2019, month: 7, day: 6, hour: 9, minute: 5, utcOffset: {hours: 0, minutes: 0}};
    test:assertEquals(description(appointment), "You have an appointment on Saturday, July 6, 2019 at 09:05");
}

@test:Config {groups: ["task-4"]}
function describesAParsedAppointment() returns error? {
    time:Civil appointment = check time:civilFromString("2024-01-01T10:30:00Z");
    test:assertEquals(description(appointment), "You have an appointment on Monday, January 1, 2024 at 10:30");
}

@test:Config {groups: ["task-4"]}
function describesAnAppointmentInDecember() {
    time:Civil appointment = {year: 2023, month: 12, day: 31, hour: 17, minute: 45, utcOffset: {hours: 0, minutes: 0}};
    test:assertEquals(description(appointment), "You have an appointment on Sunday, December 31, 2023 at 17:45");
}

@test:Config {groups: ["task-4"]}
function describingAnAppointmentWithoutTimeZoneIsAnError() {
    time:Civil appointment = {year: 2023, month: 3, day: 29, hour: 15, minute: 0};
    test:assertTrue(description(appointment) is error);
}

// Task 5: Return the anniversary date

@test:Config {groups: ["task-5"]}
function anniversaryIsOnSeptember15ThisYear() {
    int thisYear = time:utcToCivil(time:utcNow()).year;
    test:assertEquals(anniversaryDate(), {year: thisYear, month: 9, day: 15});
}

// Task 6: Send a reminder

@test:Config {groups: ["task-6"]}
function reminderIsTheDayBefore() returns error? {
    time:Civil appointment = {year: 2023, month: 3, day: 29, hour: 15, minute: 0, utcOffset: {hours: 0, minutes: 0}};
    time:Civil reminder = check reminderTime(appointment);
    test:assertEquals([reminder.year, reminder.month, reminder.day, reminder.hour, reminder.minute], [2023, 3, 28, 15, 0]);
}

@test:Config {groups: ["task-6"]}
function reminderIsInThePreviousMonth() returns error? {
    time:Civil appointment = {year: 2023, month: 3, day: 1, hour: 10, minute: 15, utcOffset: {hours: 0, minutes: 0}};
    time:Civil reminder = check reminderTime(appointment);
    test:assertEquals([reminder.year, reminder.month, reminder.day, reminder.hour, reminder.minute], [2023, 2, 28, 10, 15]);
}

@test:Config {groups: ["task-6"]}
function reminderIsOnALeapDay() returns error? {
    time:Civil appointment = {year: 2024, month: 3, day: 1, hour: 11, minute: 0, utcOffset: {hours: 0, minutes: 0}};
    time:Civil reminder = check reminderTime(appointment);
    test:assertEquals([reminder.year, reminder.month, reminder.day, reminder.hour, reminder.minute], [2024, 2, 29, 11, 0]);
}

@test:Config {groups: ["task-6"]}
function reminderIsInThePreviousYear() returns error? {
    time:Civil appointment = {year: 2024, month: 1, day: 1, hour: 8, minute: 30, utcOffset: {hours: 0, minutes: 0}};
    time:Civil reminder = check reminderTime(appointment);
    test:assertEquals([reminder.year, reminder.month, reminder.day, reminder.hour, reminder.minute], [2023, 12, 31, 8, 30]);
}

@test:Config {groups: ["task-6"]}
function reminderForAnAppointmentWithoutTimeZoneIsAnError() {
    time:Civil appointment = {year: 2023, month: 3, day: 29, hour: 15, minute: 0};
    test:assertTrue(reminderTime(appointment) is error);
}
