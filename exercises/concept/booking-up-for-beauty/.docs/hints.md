# Hints

## General

- The stub already imports `ballerina/time`.
- The [UTC time][ref-bbe-time-utc] and [Time with zone offset][ref-bbe-time-civil] examples show the module's functions.
- `check`, from the [Errors concept][concept-errors], passes on an error from a function that returns one.

## 1. Parse an appointment date

- One function reads an RFC 3339 string into a `time:Civil`, and already returns an error for anything else.

## 2. Check if an appointment has already passed

- A `time:Civil` cannot be compared with the current moment directly: convert it to a `time:Utc` first.
- Two `time:Utc` values can be compared with `<`.

## 3. Check if an appointment is in the afternoon

- Only the appointment's `hour` field matters.

## 4. Describe the time and date of the appointment

- Arrays of the names of the days and months, from the [Arrays concept][concept-arrays], turn numbers into names: note that months start from 1, but array indexes from 0.
- A `time:Civil` written as a record has no day of the week, but converting it to a `time:Utc` and back fills it in.
- `dayOfWeek` is optional, so it must be checked for nil, as in the [Nil concept][concept-nil], before it can be an index.
- A string template, from the [String Templates concept][concept-string-templates], can build the description; a number below 10 needs a `0` before it.

## 5. Return the anniversary date

- Converting the current moment to a `time:Civil` gives this year.

## 6. Send a reminder

- Arithmetic on times is done on `time:Utc` values, in seconds.
- There are 24 × 60 × 60 seconds in 24 hours.
- `time:utcAddSeconds` takes a `time:Seconds`, not an `int`, so write the number of seconds directly in the call, as the introduction shows, rather than in an `int` variable or constant.


[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[ref-bbe-time-civil]: https://ballerina.io/learn/by-example/time-utc-and-civil/
[ref-bbe-time-utc]: https://ballerina.io/learn/by-example/time-utc/
