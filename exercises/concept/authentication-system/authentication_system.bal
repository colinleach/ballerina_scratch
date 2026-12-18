public type Identity record {|
    string email;
    string eyeColor;
|};

public function createAdmin(string email, string eyeColor) returns Identity & readonly {
    panic error("Please implement the 'createAdmin' function");
}

public function developers() returns map<Identity> & readonly {
    panic error("Please implement the 'developers' function");
}

public function freeze(Identity identity) returns Identity & readonly {
    panic error("Please implement the 'freeze' function");
}

public function canEdit(Identity identity) returns boolean {
    panic error("Please implement the 'canEdit' function");
}

public function withEmail(Identity identity, string email) returns Identity {
    panic error("Please implement the 'withEmail' function");
}
