// Task 1: give the first six members the codes that the log lines use.
public enum LogLevel {
    TRACE,
    DEBUG,
    INFO,
    WARNING,
    ERROR,
    FATAL,
    UNKNOWN
}

public function parseLogLevel(string logLine) returns LogLevel {
    panic error("Please implement the 'parseLogLevel' function");
}

public function outputForShortLog(LogLevel level, string message) returns string {
    panic error("Please implement the 'outputForShortLog' function");
}
