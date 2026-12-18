public type Identity record {|
    string email;
    string eyeColor;
|};

public function createAdmin(string email, string eyeColor) returns Identity & readonly {
    return {email, eyeColor};
}

public function developers() returns map<Identity> & readonly {
    return {
        "Bertrand": {email: "bert@ex.ism", eyeColor: "blue"},
        "Anders": {email: "anders@ex.ism", eyeColor: "brown"}
    };
}

public function freeze(Identity identity) returns Identity & readonly {
    return identity.cloneReadOnly();
}

public function canEdit(Identity identity) returns boolean {
    return !(identity is readonly);
}

public function withEmail(Identity identity, string email) returns Identity {
    return {email, eyeColor: identity.eyeColor};
}
