import ballerina/test;

// Task 1: ID, please!

@test:Config {groups: ["task-1"]}
function readsTheIdOfAComment() {
    test:assertEquals(commentId({id: 256, body: "Great stuff!"}), 256);
}

@test:Config {groups: ["task-1"]}
function readsTheIdOfAUser() {
    test:assertEquals(commentId({id: 101, login: "octodog"}), 101);
}

@test:Config {groups: ["task-1"]}
function missingIdIsAnError() {
    test:assertTrue(commentId({body: "Great stuff!"}) is error);
}

@test:Config {groups: ["task-1"]}
function idThatIsNotAnIntegerIsAnError() {
    test:assertTrue(commentId({id: "256"}) is error);
}

@test:Config {groups: ["task-1"]}
function idOfSomethingNotAnObjectIsAnError() {
    test:assertTrue(commentId([256]) is error);
}

// Task 2: What is my name again?

@test:Config {groups: ["task-2"]}
function readsANameThatIsThere() {
    test:assertEquals(userName({id: 10, name: "Otto"}), "Otto");
}

@test:Config {groups: ["task-2"]}
function missingNameIsNil() {
    test:assertEquals(userName({id: 10}), ());
}

@test:Config {groups: ["task-2"]}
function nullNameIsNil() {
    test:assertEquals(userName({id: 10, name: ()}), ());
}

@test:Config {groups: ["task-2"]}
function nameOfNullIsNil() {
    test:assertEquals(userName(()), ());
}

@test:Config {groups: ["task-2"]}
function nameThatIsNotAStringIsNil() {
    test:assertEquals(userName({id: 10, name: 42}), ());
}

@test:Config {groups: ["task-2"]}
function nameOfSomethingNotAnObjectIsNil() {
    test:assertEquals(userName("Otto"), ());
}

// Task 3: User? I hardly know her!

@test:Config {groups: ["task-3"]}
function parsesAUserWithoutAName() {
    string text = string `{
        "id": 101,
        "login": "octodog",
        "avatar_url": "https://githup.com/images/error/octodog_happy.gif",
        "site_admin": false
    }`;
    User expected = {
        id: 101,
        login: "octodog",
        avatar_url: "https://githup.com/images/error/octodog_happy.gif",
        site_admin: false
    };
    test:assertEquals(parseUser(text), expected);
}

@test:Config {groups: ["task-3"]}
function parsesAUserWithAName() {
    string text = string `{"id": 2, "login": "hexacat", "name": "Alex Kate",
        "avatar_url": "https://githup.com/images/error/hexacat_happy.gif", "site_admin": true}`;
    User expected = {
        id: 2,
        login: "hexacat",
        name: "Alex Kate",
        avatar_url: "https://githup.com/images/error/hexacat_happy.gif",
        site_admin: true
    };
    test:assertEquals(parseUser(text), expected);
}

@test:Config {groups: ["task-3"]}
function userWithoutALoginIsAnError() {
    string text = string `{"id": 101, "avatar_url": "https://githup.com/a.gif", "site_admin": false}`;
    test:assertTrue(parseUser(text) is error);
}

@test:Config {groups: ["task-3"]}
function userWithAnIdThatIsNotAnIntegerIsAnError() {
    string text = string `{"id": "x", "login": "octodog", "avatar_url": "https://githup.com/a.gif", "site_admin": false}`;
    test:assertTrue(parseUser(text) is error);
}

@test:Config {groups: ["task-3"]}
function userFromInvalidJsonIsAnError() {
    test:assertTrue(parseUser("{\"id\": 101,") is error);
}

// Task 4: Yes comments

@test:Config {groups: ["task-4"]}
function parsesACommentInAReview() {
    string text = string `{
        "id": 256,
        "pull_request_review_id": 42,
        "user": {
            "id": 101,
            "login": "octodog",
            "avatar_url": "https://githup.com/images/error/octodog_happy.gif",
            "site_admin": false
        },
        "body": "Great stuff!",
        "side": "RIGHT",
        "_links": {
            "self": {"href": "https://api.githup.com/repos/octodog/Hello-World/pulls/comments/1"},
            "html": {"href": "https://githup.com/octodog/Hello-World/pull/1#discussion-diff-1"},
            "pull_request": {"href": "https://api.githup.com/repos/octodog/Hello-World/pulls/1"}
        }
    }`;
    Comment|error comment = parseComment(text);
    if comment is error {
        test:assertFail("expected a comment, got the error " + comment.message());
    }
    test:assertEquals(comment.toJson(), checkpanic text.fromJsonString());
}

@test:Config {groups: ["task-4"]}
function parsesAStandaloneCommentWithOneLink() {
    string text = string `{
        "id": 11,
        "pull_request_review_id": null,
        "user": {
            "id": 2,
            "login": "hexacat",
            "name": "Alex Kate",
            "avatar_url": "https://githup.com/images/error/hexacat_happy.gif",
            "site_admin": true
        },
        "body": "Amazing stuff!",
        "side": "LEFT",
        "_links": {
            "self": {"href": "https://api.githup.com/repos/octodog/Hello-World/pulls/comments/1"}
        }
    }`;
    Comment|error comment = parseComment(text);
    if comment is error {
        test:assertFail("expected a comment, got the error " + comment.message());
    }
    test:assertEquals(comment.toJson(), checkpanic text.fromJsonString());
}

@test:Config {groups: ["task-4"]}
function commentWithoutAReviewIdIsAnError() {
    string text = string `{"id": 11,
        "user": {"id": 2, "login": "hexacat", "avatar_url": "https://githup.com/a.gif", "site_admin": true},
        "body": "Amazing stuff!", "side": "LEFT", "_links": {}}`;
    test:assertTrue(parseComment(text) is error);
}

@test:Config {groups: ["task-4"]}
function commentOnAnUnknownSideIsAnError() {
    string text = string `{"id": 11, "pull_request_review_id": null,
        "user": {"id": 2, "login": "hexacat", "avatar_url": "https://githup.com/a.gif", "site_admin": true},
        "body": "Amazing stuff!", "side": "MIDDLE", "_links": {}}`;
    test:assertTrue(parseComment(text) is error);
}

@test:Config {groups: ["task-4"]}
function commentWithALinkWithoutAnHrefIsAnError() {
    string text = string `{"id": 11, "pull_request_review_id": null,
        "user": {"id": 2, "login": "hexacat", "avatar_url": "https://githup.com/a.gif", "site_admin": true},
        "body": "Amazing stuff!", "side": "LEFT", "_links": {"self": {"url": "https://githup.com"}}}`;
    test:assertTrue(parseComment(text) is error);
}

// Task 5: It all ties together

@test:Config {groups: ["task-5"]}
function writesANewCommentByAUserWithoutAName() {
    User author = {
        id: 101,
        login: "octodog",
        avatar_url: "https://githup.com/images/error/octodog_happy.gif",
        site_admin: false
    };
    json expected = {
        user: {
            id: 101,
            login: "octodog",
            avatar_url: "https://githup.com/images/error/octodog_happy.gif",
            site_admin: false
        },
        body: "Looks good to me",
        side: "RIGHT"
    };
    test:assertEquals(newComment(author, "Looks good to me", "RIGHT").fromJsonString(), expected);
}

@test:Config {groups: ["task-5"]}
function writesANewCommentByAUserWithAName() {
    User author = {
        id: 2,
        login: "hexacat",
        name: "Alex Kate",
        avatar_url: "https://githup.com/images/error/hexacat_happy.gif",
        site_admin: true
    };
    json expected = {
        user: {
            id: 2,
            login: "hexacat",
            name: "Alex Kate",
            avatar_url: "https://githup.com/images/error/hexacat_happy.gif",
            site_admin: true
        },
        body: "Why was this removed?",
        side: "LEFT"
    };
    test:assertEquals(newComment(author, "Why was this removed?", "LEFT").fromJsonString(), expected);
}

@test:Config {groups: ["task-5"]}
function writesANewCommentWithQuotesInTheBody() {
    User author = {id: 7, login: "q", avatar_url: "https://githup.com/q.gif", site_admin: false};
    json expected = {
        user: {id: 7, login: "q", avatar_url: "https://githup.com/q.gif", site_admin: false},
        body: "Say \"hello\"",
        side: "RIGHT"
    };
    test:assertEquals(newComment(author, "Say \"hello\"", "RIGHT").fromJsonString(), expected);
}
