# Introduction

## Dates and Times

Ballerina's standard library handles dates and times in the module `ballerina/time`, which must be imported at the top of the file:

```ballerina
import ballerina/time;
```

The modules named after built-in types, such as `int` and `string`, are always available, but every other module must be imported, and an import that is never used is a compile error.

It has two main ways of representing a moment:

- `time:Civil`, the date and time as people write them, which is good for reading and showing them;
- `time:Utc`, a point on the timeline, which is good for comparing moments and doing arithmetic.

### `time:Civil`

A `time:Civil` is a record, from the [Records concept][concept-records], with the fields `year`, `month` (1 to 12), `day`, `hour` and `minute`, and some optional ones, including `second`, and `dayOfWeek`, from 0 for Sunday to 6 for Saturday.

`time:civilFromString` reads a date and time in [RFC 3339][web-rfc-3339] format, which is the date with dashes, a `T`, the time with colons, and `Z` for UTC (or an offset such as `+05:30`):

```ballerina
time:Civil appointment = check time:civilFromString("2023-07-25T13:45:00Z");
appointment.hour      // => 13
appointment.dayOfWeek // => 2, Tuesday
```

It returns an error for any other format, and for an impossible date, such as February 30.

Since `dayOfWeek` is optional, reading it gives a `time:DayOfWeek?`, which may be nil, as in the [Nil concept][concept-nil]: check it with `is time:DayOfWeek` before using it as a number.

A `Civil` can also be written as a record, though then its `dayOfWeek` is nil.
The `utcOffset` field gives its time zone, as hours and minutes ahead of UTC:

```ballerina
time:Civil lunch = {year: 2023, month: 3, day: 29, hour: 12, minute: 30, utcOffset: {hours: 0, minutes: 0}};
```

### `time:Utc`

`time:utcNow()` gives the current moment, as a `time:Utc`.
Two `Utc` values can be compared with `<` and `>`: the earlier one is the smaller.

`time:utcAddSeconds` adds a number of seconds to a `Utc`, which may be negative:

```ballerina
time:Utc yesterday = time:utcAddSeconds(time:utcNow(), -86400); // 24 hours ago
```

The seconds have the type `time:Seconds`, which is not an `int`.
A number written directly, such as `-86400` or `24 * 60 * 60`, works, but an `int` variable or `int` constant does not: the compiler reports `incompatible types: expected '...:Seconds', found 'int'`.

### Converting

`time:utcFromCivil` converts a `Civil` to a `Utc`.
It needs the `Civil`'s time zone, from its `utcOffset` field, or a `timeAbbrev` field of `"Z"`, and returns an error without either, so its result is `time:Utc|error`.

`time:utcToCivil` converts a `Utc` back to a `Civil`, in UTC, with every field filled in, including `dayOfWeek`:

```ballerina
time:Utc lunchTime = check time:utcFromCivil(lunch);
time:Civil filled = time:utcToCivil(lunchTime);
filled.dayOfWeek // => 3, Wednesday
```

### Dates without times

`time:Date` is a record with only `year`, `month` and `day`:

```ballerina
time:Date anniversary = {year: 2025, month: 9, day: 15};
```

The module has no function to write a date as words, such as `"Wednesday, March 29"`: build the string yourself, with a string template, from the [String Templates concept][concept-string-templates].

[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[web-rfc-3339]: https://www.rfc-editor.org/rfc/rfc3339
