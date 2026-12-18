public type Side "LEFT"|"RIGHT";

public type User record {|
    int id;
    string login;
    string name?;
    string avatar_url;
    boolean site_admin;
|};

public type Comment record {|
    int id;
    User user;
    string body;
|};

public function commentId(json comment) returns int|error {
    panic error("Please implement the 'commentId' function");
}

public function userName(json user) returns string? {
    panic error("Please implement the 'userName' function");
}

public function parseUser(string text) returns User|error {
    panic error("Please implement the 'parseUser' function");
}

public function parseComment(string text) returns Comment|error {
    panic error("Please implement the 'parseComment' function");
}

public function newComment(User author, string body, Side side) returns string {
    panic error("Please implement the 'newComment' function");
}
