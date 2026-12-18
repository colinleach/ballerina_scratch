public enum LogLevel {
    TRACE = "TRC",
    DEBUG = "DBG",
    INFO = "INF",
    WARNING = "WRN",
    ERROR = "ERR",
    FATAL = "FTL",
    UNKNOWN
}

public function parseLogLevel(string logLine) returns LogLevel {
    string code = logLine.substring(1, 4);
    if code is LogLevel {
        return code;
    }
    return UNKNOWN;
}

public function outputForShortLog(LogLevel level, string message) returns string {
    int encoded = 0;
    match level {
        TRACE => {
            encoded = 1;
        }
        DEBUG => {
            encoded = 2;
        }
        INFO => {
            encoded = 4;
        }
        WARNING => {
            encoded = 5;
        }
        ERROR => {
            encoded = 6;
        }
        FATAL => {
            encoded = 42;
        }
    }
    return encoded.toString() + ":" + message;
}
