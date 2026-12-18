import ballerina/lang.regexp;

public function isValidCommand(string message) returns boolean {
    return re `(?i:chatbot).*`.isFullMatch(message);
}

public function removeEmoji(string message) returns string {
    return re `emoji[0-9]+`.replaceAll(message, "");
}

public function checkPhoneNumber(string number) returns string {
    if re `\(\+[0-9]{2}\) [0-9]{3}-[0-9]{3}-[0-9]{3}`.isFullMatch(number) {
        return "Thanks! You can now download me to your phone.";
    }
    return "Oops, it seems like I cannot reach out to " + number;
}

public function getUrls(string message) returns string[] {
    string[] urls = [];
    foreach regexp:Span span in re `(\w+\.)+\w+`.findAll(message) {
        urls.push(span.substring());
    }
    return urls;
}

public function niceToMeetYou(string fullName) returns string {
    regexp:Groups? groups = re `^(\w+), (\w+)$`.findGroups(fullName)
;
    if groups is regexp:Groups {
        regexp:Span? surname = groups[1];
        regexp:Span? name = groups[2];
        if surname is regexp:Span && name is regexp:Span {
            return "Nice to meet you, " + name.substring() + " " + surname.substring();
        }
    }
    return "Nice to meet you, " + fullName;
}
