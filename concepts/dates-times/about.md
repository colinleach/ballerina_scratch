# About

Ballerina's standard library handles dates and times in the module `ballerina/time`.
It has two main ways of representing a moment:

- `time:Utc`, a point on the timeline, which is good for storing moments, comparing them and doing arithmetic;
- `time:Civil`, the date and time as people write them, with a year, month, day, hour, minute and second, which is good for reading and showing them.

The [UTC time][ref-bbe-time-utc], [Time with zone offset][ref-bbe-time-civil] and [Time formatting/parsing][ref-bbe-time-format] examples give a short tour.

## Importing the module

`ballerina/time` must be imported, as `ballerina/random` must, from the [Randomness concept][concept-randomness]:

```ballerina
import ballerina/time;
```

It comes with Ballerina, so nothing needs to be downloaded.

## `time:Utc`

A `time:Utc` is a tuple, `[int, decimal]`: the number of whole seconds since the start of 1970, in [Coordinated Universal Time][wiki-utc] (UTC), and a fraction of a second.
`time:utcNow()` gives the current moment:

```ballerina
time:Utc now = time:utcNow(); // => [1797602889,0.349456435], for example
```

`time:utcFromString` reads a string in [RFC 3339][web-rfc-3339] format, and `time:utcToString` writes one:

```ballerina
time:Utc meeting = check time:utcFromString("2023-03-29T15:00:00Z");
time:utcToString(meeting) // => "2023-03-29T15:00:00Z"
```

RFC 3339 is the internet's standard form of [ISO 8601][wiki-iso-8601]: the date with dashes, a `T`, the time with colons, and then the offset from UTC, either `Z` for UTC itself or a form such as `+05:30`.
The offset is required: `"2023-03-29T15:00:00"` returns an error.
Other formats, such as `"03/29/2023"`, also return an error, since the module has no general parser for them.

Because `Utc` is a tuple, from the [Tuples concept][concept-tuples], two of them can be compared with `<` and `>`, which compare the seconds first.

## Arithmetic

`time:utcAddSeconds` adds a number of seconds to a moment, and `time:utcDiffSeconds` gives the seconds between two moments, as a `time:Seconds`, which is a `decimal`, from the [Decimal concept][concept-decimal]:

```ballerina
time:Utc dayBefore = time:utcAddSeconds(meeting, -86400);
time:utcToString(dayBefore)               // => "2023-03-28T15:00:00Z"
time:utcDiffSeconds(meeting, dayBefore)     // => 86400
```

Adding 86,400 seconds moves a `Utc` on by one day, since UTC has no daylight saving time.
The module has no functions to add months or years, whose lengths vary: build a new `Civil` for those.

## `time:Civil`

A `time:Civil` is a record, from the [Records concept][concept-records], with the fields `year`, `month` (1 to 12), `day`, `hour` and `minute`, and some optional ones:

- `second`, a `time:Seconds`, which is a `decimal`;

- `utcOffset`, a record of `hours` and `minutes`, which says which time zone the time is in;
- `timeAbbrev`, such as `"Z"`;
- `dayOfWeek`, a `time:DayOfWeek`, from 0 for Sunday to 6 for Saturday, as the constants `time:SUNDAY` to `time:SATURDAY`.

Reading an optional field gives a value that may be nil, so `appointment.dayOfWeek` is a `time:DayOfWeek?`, and needs a check such as `is time:DayOfWeek` before it can be used as an `int`.

`time:civilFromString` reads an RFC 3339 string into a `Civil`, filling in every field:

```ballerina
time:Civil appointment = check time:civilFromString("2023-07-25T13:45:00Z");
appointment.hour      // => 13
appointment.dayOfWeek // => 2, Tuesday
```

It checks the date, so `"2023-02-30T10:00:00Z"` returns an error, with the message `... Invalid date 'FEBRUARY 30'`.
`time:civilToString` writes a `Civil` back as RFC 3339, leaving out zero seconds: `"2023-07-25T13:45Z"`.

A `Civil` can also be written as a record:

```ballerina
time:Civil lunch = {year: 2023, month: 3, day: 29, hour: 12, minute: 30, second: 0, utcOffset: {hours: 0, minutes: 0}};
```

Nothing fills in its `dayOfWeek` then: it is nil until the `Civil` is converted, as below.

## Converting between `Utc` and `Civil`

`time:utcToCivil` converts a `Utc` to a `Civil` in UTC, with every field filled in, including `dayOfWeek`.
`time:utcFromCivil` converts a `Civil` to a `Utc`.
It needs to know the time zone, from a `utcOffset`, or a `timeAbbrev` of `"Z"`; without either, the moment is unknown, and it returns an error, with the message `civilTime.utcOffset must not be null`:

```ballerina
time:Utc lunchTime = check time:utcFromCivil(lunch);
time:Civil filled = time:utcToCivil(lunchTime);
filled.dayOfWeek // => 3, Wednesday
```

Other abbreviations, such as `"EST"`, do not count: a `Civil` with only those gives the same error.

A `Civil` with an offset other than zero is converted to the right moment:

```ballerina
time:Civil india = check time:civilFromString("2023-03-29T20:30:00+05:30");
time:utcToString(check time:utcFromCivil(india)) // => "2023-03-29T15:00:00Z"
```

## Dates without times

`time:Date` is a record with only `year`, `month` and `day`, for a date without a time:

```ballerina
time:Date anniversary = {year: 2025, month: 9, day: 15};
```

## Formatting

The module has no function to write a date in a form such as `"Wednesday, March 29"`: build it with a string template, from the [String Templates concept][concept-string-templates], and arrays of the names of the days and months.

## Time zones

The module can also load time zones by name, such as `"America/New_York"`, with `time:getZone`, or the computer's own time zone, with `new time:TimeZone()`, to convert between UTC and local time.
The [Time zone][ref-bbe-time-zone] example shows how.

[concept-decimal]: https://exercism.org/tracks/ballerina/concepts/decimal
[concept-randomness]: https://exercism.org/tracks/ballerina/concepts/randomness
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-time-civil]: https://ballerina.io/learn/by-example/time-utc-and-civil/
[ref-bbe-time-format]: https://ballerina.io/learn/by-example/time-formatting-and-parsing/
[ref-bbe-time-utc]: https://ballerina.io/learn/by-example/time-utc/
[ref-bbe-time-zone]: https://ballerina.io/learn/by-example/time-zone/
[web-rfc-3339]: https://www.rfc-editor.org/rfc/rfc3339
[wiki-iso-8601]: https://en.wikipedia.org/wiki/ISO_8601
[wiki-utc]: https://en.wikipedia.org/wiki/Coordinated_Universal_Time
