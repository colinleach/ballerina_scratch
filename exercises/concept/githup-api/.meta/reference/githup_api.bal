public type Side "LEFT"|"RIGHT";

public type User record {|
    int id;
    string login;
    string name?;
    string avatar_url;
    boolean site_admin;
|};

public type Link record {|
    string href;
|};

public type Comment record {|
    int id;
    int? pull_request_review_id;
    User user;
    string body;
    Side side;
    map<Link> _links;
|};

public function commentId(json comment) returns int|error {
    int id = check comment.id;
    return id;
}

public function userName(json user) returns string? {
    json|error name = user?.name;
    if name is string {
        return name;
    }
    return ();
}

public function parseUser(string text) returns User|error {
    return text.fromJsonStringWithType();
}

public function parseComment(string text) returns Comment|error {
    return text.fromJsonStringWithType();
}

public function newComment(User author, string body, Side side) returns string {
    json comment = {user: author, body, side};
    return comment.toJsonString();
}
