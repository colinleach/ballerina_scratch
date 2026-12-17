import ballerina/test;

// Task 1: Get the log level from a log line

@test:Config {groups: ["task-1"], dataProvider: logLevelCases}
function logLevelTest(string line, string expected) {
    test:assertEquals(logLevel(line), expected);
}

function logLevelCases() returns map<[string, string]> {
    return {
        "info": ["[INFO]: Operation completed", "INFO"],
        "warning": ["[WARNING]: Disk almost full", "WARNING"],
        "error": ["[ERROR]: Invalid operation", "ERROR"],
        "short message": ["[INFO]: OK", "INFO"],
        "message naming another level": ["[ERROR]: [INFO] was expected", "ERROR"]
    };
}

// Task 2: Get the message from a log line

@test:Config {groups: ["task-2"], dataProvider: messageCases}
function messageTest(string line, string expected) {
    test:assertEquals(message(line), expected);
}

function messageCases() returns map<[string, string]> {
    return {
        "info": ["[INFO]: Operation completed", "Operation completed"],
        "warning": ["[WARNING]: Disk almost full", "Disk almost full"],
        "error": ["[ERROR]: Invalid operation", "Invalid operation"],
        "message with a colon": ["[ERROR]: Stack overflow: too deep", "Stack overflow: too deep"],
        "message with quotes": ["[INFO]: User said \"hi\"", "User said \"hi\""],
        "message with spaces at the end": ["[WARNING]: Low disk  ", "Low disk  "]
    };
}

// Task 3: Reformat a log line

@test:Config {groups: ["task-3"], dataProvider: reformatCases}
function reformatTest(string line, string expected) {
    test:assertEquals(reformat(line), expected);
}

function reformatCases() returns map<[string, string]> {
    return {
        "info": ["[INFO]: Operation completed", "Operation completed (info)"],
        "warning": ["[WARNING]: Disk almost full", "Disk almost full (warning)"],
        "error": ["[ERROR]: Invalid operation", "Invalid operation (error)"],
        "short message": ["[INFO]: OK", "OK (info)"]
    };
}

// Task 4: Convert to the short format

@test:Config {groups: ["task-4"], dataProvider: shortFormatCases}
function shortFormatTest(string line, string expected) {
    test:assertEquals(shortFormat(line), expected);
}

function shortFormatCases() returns map<[string, string]> {
    return {
        "info": ["[INFO]: Operation completed", "1:Operation completed"],
        "warning": ["[WARNING]: Disk almost full", "2:Disk almost full"],
        "error": ["[ERROR]: Invalid operation", "3:Invalid operation"],
        "message with a colon": ["[ERROR]: Stack overflow: too deep", "3:Stack overflow: too deep"]
    };
}

// Task 5: Convert back to the long format

@test:Config {groups: ["task-5"], dataProvider: longFormatCases}
function longFormatTest(string shortLine, string expected) {
    test:assertEquals(longFormat(shortLine), expected);
}

function longFormatCases() returns map<[string, string]> {
    return {
        "info": ["1:Operation completed", "[INFO]: Operation completed"],
        "warning": ["2:Disk almost full", "[WARNING]: Disk almost full"],
        "error": ["3:Invalid operation", "[ERROR]: Invalid operation"],
        "message with a colon": ["2:Low memory: 5% free", "[WARNING]: Low memory: 5% free"],
        "message starting with a digit": ["1:2 files saved", "[INFO]: 2 files saved"]
    };
}
