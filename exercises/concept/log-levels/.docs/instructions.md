# Instructions

In this exercise you will be processing lines from a log file.

Each log line is a string formatted as follows: `"[<LEVEL>]: <MESSAGE>"`.
There is always exactly one space after the colon, and the message runs to the end of the line.

There are three log levels:

- `INFO`
- `WARNING`
- `ERROR`

All strings in this exercise are in English, and use only [ASCII][wiki-ascii] characters.

## 1. Get the log level from a log line

Complete the `logLevel` function, which takes a log line, `line`, and returns its log level, in uppercase as in the line:

```ballerina
logLevel("[ERROR]: Invalid operation")
// => "ERROR"
```

## 2. Get the message from a log line

Complete the `message` function, which takes a log line, `line`, and returns its message:

```ballerina
message("[ERROR]: Invalid operation")
// => "Invalid operation"
```

The message can contain any characters, including more colons, and spaces at the end, which must be kept.

## 3. Reformat a log line

Complete the `reformat` function, which takes a log line, `line`, and returns it with the message first and the log level after it, in lowercase and in parentheses:

```ballerina
reformat("[INFO]: Operation completed")
// => "Operation completed (info)"
```

## 4. Convert to the short format

Another program reads logs in a shorter format, with a number in place of the log level, then a colon, then the message.
There is no space after the colon.

| Level     | Number |
| --------- | ------ |
| `INFO`    | 1      |
| `WARNING` | 2      |
| `ERROR`   | 3      |

The number is always a single digit.

Complete the `shortFormat` function, which takes a log line, `line`, and returns it in the short format:

```ballerina
shortFormat("[ERROR]: Invalid operation")
// => "3:Invalid operation"
```

## 5. Convert back to the long format

Complete the `longFormat` function, which takes a log line in the short format, `shortLine`, and returns it in the original format:

```ballerina
longFormat("2:Disk almost full")
// => "[WARNING]: Disk almost full"
```

[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
