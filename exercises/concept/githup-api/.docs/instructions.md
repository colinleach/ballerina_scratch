# Instructions

The more you learn about programming, the more you start to think that this might be more than just a fad.
There might even be some business opportunities: people write code, and they want to save it, share it, work on it together, and maybe even get some feedback.

So you decide to build a service that encourages people to code: hup, hup, people, start using git!
You call it GitHup.

You start by building a JSON web API, and the users, pull requests and comments are soon done.
Here is an example of what the server sends when you ask it for the comments on a pull request:

```json
[
  {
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
      "self": {
        "href": "https://api.githup.com/repos/octodog/Hello-World/pulls/comments/1"
      },
      "html": {
        "href": "https://githup.com/octodog/Hello-World/pull/1#discussion-diff-1"
      },
      "pull_request": {
        "href": "https://api.githup.com/repos/octodog/Hello-World/pulls/1"
      }
    }
  },
  {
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
      "self": {
        "href": "https://api.githup.com/repos/octodog/Hello-World/pulls/comments/1"
      }
    }
  }
]
```

Now you need to read this JSON in Ballerina, and write it too.

~~~~exercism/note
The story is humorous, but these requirements come from GitHub's REST API for comments on pull request reviews.
Some fields have been left out to keep it simple, but this is close to the JSON of a real-world application.
~~~~

## 1. ID, please!

Both comments and users have an `id` field, which is a good place to start.

Implement the `commentId` function, which takes a JSON value, a `json`, and returns its `id` field as an `int`.
If the value is not an object, has no `id` field, or has an `id` that is not an integer, it returns an error.

```ballerina
commentId({id: 256, body: "Great stuff!"}) // => 256
commentId({body: "Great stuff!"})          // => an error
```

## 2. What is my name again?

As the example above shows, not every user has a name.

Implement the `userName` function, which takes a JSON value, a `json`, and returns its `name` field if that is a string.
Otherwise, it returns nil: this function never fails.

```ballerina
userName({id: 10, name: "Otto"}) // => "Otto"
userName({id: 10})               // => ()
userName(())                     // => ()
```

## 3. User? I hardly know her!

The stub declares a `User` record type, whose fields match the JSON of a user.

Implement the `parseUser` function, which takes the JSON text of a user, a `string`, and returns a `User`.
If the text is not valid JSON, or does not fit the `User` type, it returns an error.

```ballerina
parseUser("{\"id\": 101, \"login\": \"octodog\", \"avatar_url\": \"https://githup.com/a.gif\", \"site_admin\": false}")
// => {id: 101, login: "octodog", avatar_url: "https://githup.com/a.gif", site_admin: false}
```

## 4. Yes comments

The stub also declares a `Comment` record type, but it has only some of a comment's fields so far: `id`, `user` and `body`.
Since it is a closed record, a comment with more fields does not fit it yet.

Add the other fields of a comment to the `Comment` type:

- `pull_request_review_id`, the integer ID of the review the comment is part of.
  A standalone comment, which is not part of a review, has `null` here, but the field must still be there.
- `side`, which is either `"LEFT"`, for a comment on code that was removed, or `"RIGHT"`, for a comment on code that was added.
  The stub declares a type `Side` for these two strings.
- `_links`, an object of links.
  The names and number of the links vary from comment to comment, but every link is an object with an `href` field, which holds a string.

Then implement the `parseComment` function, which takes the JSON text of a comment, a `string`, and returns a `Comment`.
If the text is not valid JSON, or does not fit the `Comment` type, it returns an error.

For example, with the first comment of the JSON above as `text`:

```ballerina
Comment comment = check parseComment(text);
comment.pull_request_review_id // => 42
comment.side                   // => "RIGHT"
```

## 5. It all ties together

One feature is still missing: writing a new comment, to send to the server.

Implement the `newComment` function, which takes the comment's author, a `User`, its body, a `string`, and its side, a `Side`.
It returns the JSON text of an object with three fields: `user`, the author; `body`; and `side`.
The order of the fields does not matter.

```ballerina
User author = {id: 7, login: "q", avatar_url: "https://githup.com/q.gif", site_admin: false};
newComment(author, "Looks good to me", "RIGHT")
// => "{\"user\":{\"id\":7, \"login\":\"q\", \"avatar_url\":\"https://githup.com/q.gif\", \"site_admin\":false}, \"body\":\"Looks good to me\", \"side\":\"RIGHT\"}"
```
