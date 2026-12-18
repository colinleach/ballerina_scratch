public function transform(string:Char c) returns string {
    int code = c.toCodePointInt();
    if c == "-" {
        return "_";
    } else if c == " " || c == "\t" || c == "\n" {
        return "";
    } else if (code >= 65 && code <= 90) || (code >= 913 && code <= 937) {
        string:Char lower = checkpanic string:fromCodePointInt(code + 32);
        return "-" + lower;
    } else if code >= 48 && code <= 57 {
        return "";
    } else if code >= 945 && code <= 969 {
        return "?";
    }
    return c;
}

public function clean(string identifier) returns string {
    string result = "";
    foreach string:Char c in identifier {
        result += transform(c);
    }
    return result;
}
