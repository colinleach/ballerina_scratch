# Instructions

The authentication system of your company is in need of some attention.
You have been asked to tidy it up, and to fix some security holes: at the moment, any code that is given an identity can change it.

Each identity is an `Identity` record, which the stub already declares:

```ballerina
public type Identity record {|
    string email;
    string eyeColor;
|};
```

## 1. Create an admin that cannot be tampered with

Implement the `createAdmin` function, which takes an email address and an eye color, both `string`.
It returns the admin's identity, an `Identity & readonly`, which no code can change.

```ballerina
createAdmin("admin@ex.ism", "green") // => {email: "admin@ex.ism", eyeColor: "green"}
```

## 2. List the developers

Two developers have special privileges:

| Name       | Email           | Eye color |
| ---------- | --------------- | --------- |
| `Bertrand` | `bert@ex.ism`   | `blue`    |
| `Anders`   | `anders@ex.ism` | `brown`   |

Implement the `developers` function, which takes no arguments.
It returns a map from each developer's name to their identity, a `map<Identity> & readonly`, so that no code can add, remove or change a developer.

```ballerina
developers()["Anders"] // => {email: "anders@ex.ism", eyeColor: "brown"}
```

## 3. Freeze an identity

Sometimes an identity must be kept safe from changes after it is checked.

Implement the `freeze` function, which takes an identity, an `Identity`.
It returns a read-only copy of the identity, an `Identity & readonly`.
The original identity must stay changeable, and later changes to it must not affect the copy.

```ballerina
Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
Identity & readonly frozen = freeze(guest);
guest.email = "new@ex.ism";
frozen.email // => "guest@ex.ism"
```

## 4. Check whether an identity can be edited

Implement the `canEdit` function, which takes an identity, an `Identity`.
It returns `true` if the identity can be changed, and `false` if it is read-only.

```ballerina
Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
canEdit(guest)                               // => true
canEdit(createAdmin("admin@ex.ism", "green")) // => false
```

## 5. Copy an identity with a new email address

Read-only identities cannot be changed, so a new email address needs a new identity.

Implement the `withEmail` function, which takes an identity, an `Identity`, and a new email address, a `string`.
It returns a new identity, an `Identity`, with the new email address and the same eye color.
The new identity can be changed, and the original is left unchanged, whether it is read-only or not.
There is no need to test which it is: reading its fields works the same for both.


```ballerina
Identity admin = createAdmin("admin@ex.ism", "green");
withEmail(admin, "boss@ex.ism") // => {email: "boss@ex.ism", eyeColor: "green"}
admin.email                     // => "admin@ex.ism"
```
