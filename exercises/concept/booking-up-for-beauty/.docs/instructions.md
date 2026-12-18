# Instructions

In this exercise, you will be working on an appointment scheduler for a beauty salon that opened on September 15th, 2012.

You have six tasks, which all involve appointment dates.
Times use the 24-hour clock, without AM and PM.
The scheduler keeps every time in UTC, so you need not convert between time zones.

## 1. Parse an appointment date

The salon's website sends each appointment as a string in RFC 3339 format, such as `"2023-07-25T13:45:00Z"`.

Implement the `scheduleAppointment` function, which takes an appointment as a `string`, and returns it as a `time:Civil`.
If the string is not a valid date and time in that format, it returns an error.

```ballerina
scheduleAppointment("2023-07-25T13:45:00Z")
// => a time:Civil with year 2023, month 7, day 25, hour 13 and minute 45
```

## 2. Check if an appointment has already passed

Implement the `hasPassed` function, which takes an appointment, a `time:Civil`, and returns `true` if it is earlier than the current moment, and `false` otherwise.
If the appointment has no time zone, it returns an error.

```ballerina
hasPassed({year: 1999, month: 12, day: 31, hour: 9, minute: 0, utcOffset: {hours: 0, minutes: 0}})
// => true
```

## 3. Check if an appointment is in the afternoon

Implement the `isAfternoonAppointment` function, which takes an appointment, a `time:Civil`, and returns `true` if it is in the afternoon, from 12:00 up to, but not including, 18:00, and `false` otherwise.

```ballerina
isAfternoonAppointment({year: 2023, month: 3, day: 29, hour: 15, minute: 0}) // => true
```

## 4. Describe the time and date of the appointment

Implement the `description` function, which takes an appointment, a `time:Civil`, and returns a description of its date and time, as a `string`.
The hour and the minute always have two digits each, but the day of the month has no leading zero.
The appointment may not have its day of the week filled in; if it has no time zone, the function returns an error.

```ballerina
description({year: 2023, month: 3, day: 29, hour: 15, minute: 0, utcOffset: {hours: 0, minutes: 0}})
// => "You have an appointment on Wednesday, March 29, 2023 at 15:00"

description({year: 2019, month: 7, day: 6, hour: 9, minute: 5, utcOffset: {hours: 0, minutes: 0}})
// => "You have an appointment on Saturday, July 6, 2019 at 09:05"
```


## 5. Return the anniversary date

Implement the `anniversaryDate` function, which returns this year's anniversary of the salon's opening, September 15th, as a `time:Date`.
Take this year from the current moment, in UTC.

```ballerina
anniversaryDate() // => {year: 2025, month: 9, day: 15}, if run during 2025
```

## 6. Send a reminder

The salon sends each customer a reminder exactly 24 hours before their appointment.

Implement the `reminderTime` function, which takes an appointment, a `time:Civil`, and returns the time to send its reminder, as a `time:Civil`.
If the appointment has no time zone, it returns an error.

```ballerina
reminderTime({year: 2023, month: 3, day: 1, hour: 10, minute: 15, utcOffset: {hours: 0, minutes: 0}})
// => a time:Civil with year 2023, month 2, day 28, hour 10 and minute 15
```
