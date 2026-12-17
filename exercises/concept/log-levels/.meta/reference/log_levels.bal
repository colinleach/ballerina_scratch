public function logLevel(string line) returns string {
    if line.startsWith("[INFO]") {
        return "INFO";
    } else if line.startsWith("[WARNING]") {
        return "WARNING";
    } else {
        return "ERROR";
    }
}

public function message(string line) returns string {
    // Skip "[", the level, "]", ":" and " "
    return line.substring(logLevel(line).length() + 4);
}

public function reformat(string line) returns string {
    return message(line) + " (" + logLevel(line).toLowerAscii() + ")";
}

function codeForLevel(string level) returns int {
    if level == "INFO" {
        return 1;
    } else if level == "WARNING" {
        return 2;
    } else {
        return 3;
    }
}

public function shortFormat(string line) returns string {
    return codeForLevel(logLevel(line)).toString() + ":" + message(line);
}

function levelForCode(string code) returns string {
    if code == "1" {
        return "INFO";
    } else if code == "2" {
        return "WARNING";
    } else {
        return "ERROR";
    }
}

public function longFormat(string shortLine) returns string {
    return "[" + levelForCode(shortLine.substring(0, 1)) + "]: " + shortLine.substring(2);
}
