# Instructions

In this exercise, you will be processing log lines.

Each log line is a string formatted as `"[<LVL>]: <MESSAGE>"`, where `<LVL>` is always three characters.

These are the different log levels:

| Level   | Code in the log |
| ------- | --------------- |
| trace   | `TRC`           |
| debug   | `DBG`           |
| info    | `INF`           |
| warning | `WRN`           |
| error   | `ERR`           |
| fatal   | `FTL`           |

The stub already declares a `LogLevel` enum, with a member for each level, and one more, `UNKNOWN`, for a log line whose level is none of these.

You have four tasks.

## 1. Give the log levels their codes

At the moment, each member of `LogLevel` has its own name as its value, so `TRACE` is `"TRACE"`.

Change the enum so that each of the first six members has the code from the table as its value, so that `TRACE` is `"TRC"`.
`UNKNOWN` keeps its name as its value.

```ballerina
TRACE // => "TRC"
FATAL // => "FTL"
```

## 2. Parse the log level

Implement the `parseLogLevel` function, which takes a log line, a `string`.
It returns the line's level, a `LogLevel`.

```ballerina
parseLogLevel("[INF]: File deleted") // => INFO
```

## 3. Support unknown log levels

Unfortunately, some log lines have a level that is none of the six.
Change `parseLogLevel` to return `UNKNOWN` for them.
The codes are case-sensitive, so `inf` is unknown too.

```ballerina
parseLogLevel("[XYZ]: Overly specific, out of context message") // => UNKNOWN
```

## 4. Convert a log line to the short format

To save disk space, the log lines are to be stored in a shorter format, `"<ENCODED_LEVEL>:<MESSAGE>"`, where the encoded level is a number:

| Level     | Number |
| --------- | ------ |
| `UNKNOWN` | 0      |
| `TRACE`   | 1      |
| `DEBUG`   | 2      |
| `INFO`    | 4      |
| `WARNING` | 5      |
| `ERROR`   | 6      |
| `FATAL`   | 42     |

Implement the `outputForShortLog` function, which takes a log level, a `LogLevel`, and a message, a `string`.
It returns the short log line, a `string`.

```ballerina
outputForShortLog(ERROR, "Stack overflow") // => "6:Stack overflow"
```
