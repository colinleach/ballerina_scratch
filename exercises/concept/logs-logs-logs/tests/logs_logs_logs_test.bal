import ballerina/test;

// Task 1: Give the log levels their codes

@test:Config {groups: ["task-1"], dataProvider: logLevelCodeCases}
function logLevelHasCode(LogLevel level, string code) {
    test:assertEquals(level, code);
}

function logLevelCodeCases() returns map<[LogLevel, string]> {
    return {
        "TRACE": [TRACE, "TRC"],
        "DEBUG": [DEBUG, "DBG"],
        "INFO": [INFO, "INF"],
        "WARNING": [WARNING, "WRN"],
        "ERROR": [ERROR, "ERR"],
        "FATAL": [FATAL, "FTL"]
    };
}

// Task 2: Parse the log level

@test:Config {groups: ["task-2"], dataProvider: parseLogLevelCases}
function parsesLogLevel(string logLine, LogLevel expected) {
    test:assertEquals(parseLogLevel(logLine), expected);
}

function parseLogLevelCases() returns map<[string, LogLevel]> {
    return {
        "trace": ["[TRC]: Line 84 - io:println(\"Hello World\");", TRACE],
        "debug": ["[DBG]: ; expected", DEBUG],
        "info": ["[INF]: Timezone changed", INFO],
        "warning": ["[WRN]: Timezone not set", WARNING],
        "error": ["[ERR]: Disk full", ERROR],
        "fatal": ["[FTL]: Not enough memory", FATAL]
    };
}

// Task 3: Support unknown log levels

@test:Config {groups: ["task-3"]}
function parsesUnknownLogLevel() {
    test:assertEquals(parseLogLevel("[XYZ]: Gibberish message.. beep boop.."), UNKNOWN);
}

@test:Config {groups: ["task-3"]}
function parsesLowercaseLogLevelAsUnknown() {
    test:assertEquals(parseLogLevel("[inf]: Timezone changed"), UNKNOWN);
}

@test:Config {groups: ["task-3"]}
function parsesNearlyKnownLogLevelAsUnknown() {
    test:assertEquals(parseLogLevel("[WRX]: Timezone not set"), UNKNOWN);
}

// Task 4: Convert a log line to the short format

@test:Config {groups: ["task-4"], dataProvider: shortLogCases}
function outputsShortLog(LogLevel level, string message, string expected) {
    test:assertEquals(outputForShortLog(level, message), expected);
}

function shortLogCases() returns map<[LogLevel, string, string]> {
    return {
        "trace": [TRACE, "Line 13 - int myNum = 42;", "1:Line 13 - int myNum = 42;"],
        "debug": [DEBUG, "The name 'LogLevel' is not defined", "2:The name 'LogLevel' is not defined"],
        "info": [INFO, "File moved", "4:File moved"],
        "warning": [WARNING, "Unsafe password", "5:Unsafe password"],
        "error": [ERROR, "Stack overflow", "6:Stack overflow"],
        "fatal": [FATAL, "Dumping all files", "42:Dumping all files"],
        "unknown": [UNKNOWN, "Something unknown happened", "0:Something unknown happened"]
    };
}
