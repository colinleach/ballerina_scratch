import ballerina/test;

// Changes an identity through the plain type, which panics for a read-only one.
function updateAuthTestEmail(Identity identity) {
    identity.email = "attacker@ex.ism";
}

// Task 1: Create an admin that cannot be tampered with

@test:Config {groups: ["task-1"]}
function createsAdminWithEmailAndEyeColor() {
    Identity admin = createAdmin("admin@ex.ism", "green");
    test:assertEquals(admin, {email: "admin@ex.ism", eyeColor: "green"});
}

@test:Config {groups: ["task-1"]}
function createsReadOnlyAdmin() {
    Identity admin = createAdmin("admin@ex.ism", "green");
    test:assertTrue(admin is readonly);
}

@test:Config {groups: ["task-1"]}
function changingAdminPanics() {
    Identity admin = createAdmin("admin@ex.ism", "green");
    error? result = trap updateAuthTestEmail(admin);
    test:assertTrue(result is error);
}

// Task 2: List the developers

@test:Config {groups: ["task-2"]}
function listsBothDevelopers() {
    map<Identity> expected = {
        "Bertrand": {email: "bert@ex.ism", eyeColor: "blue"},
        "Anders": {email: "anders@ex.ism", eyeColor: "brown"}
    };
    test:assertEquals(developers(), expected);
}

@test:Config {groups: ["task-2"]}
function createsReadOnlyDevelopers() {
    map<Identity> devs = developers();
    test:assertTrue(devs is readonly);
}

@test:Config {groups: ["task-2"]}
function createsReadOnlyDeveloperIdentities() {
    map<Identity> devs = developers();
    Identity anders = devs.get("Anders");
    test:assertTrue(anders is readonly);
}

// Task 3: Freeze an identity

@test:Config {groups: ["task-3"]}
function freezesIdentityWithSameFields() {
    Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
    Identity frozen = freeze(guest);
    test:assertEquals(frozen, {email: "guest@ex.ism", eyeColor: "blue"});
    test:assertTrue(frozen is readonly);
}

@test:Config {groups: ["task-3"]}
function leavesOriginalIdentityChangeable() {
    Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
    _ = freeze(guest);
    test:assertFalse(guest is readonly);
}

@test:Config {groups: ["task-3"]}
function frozenIdentityIgnoresLaterChangesToOriginal() {
    Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
    Identity frozen = freeze(guest);
    guest.email = "new@ex.ism";
    test:assertEquals(frozen.email, "guest@ex.ism");
}

// Task 4: Check whether an identity can be edited

@test:Config {groups: ["task-4"]}
function canEditChangeableIdentity() {
    Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
    test:assertTrue(canEdit(guest));
}

@test:Config {groups: ["task-4"]}
function cannotEditAdmin() {
    test:assertFalse(canEdit(createAdmin("admin@ex.ism", "green")));
}

@test:Config {groups: ["task-4"]}
function cannotEditDeveloper() {
    test:assertFalse(canEdit(developers().get("Bertrand")));
}

@test:Config {groups: ["task-4"]}
function cannotEditFrozenIdentity() {
    Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
    test:assertFalse(canEdit(freeze(guest)));
}

// Task 5: Copy an identity with a new email address

@test:Config {groups: ["task-5"]}
function copiesReadOnlyIdentityWithNewEmail() {
    Identity admin = createAdmin("admin@ex.ism", "green");
    test:assertEquals(withEmail(admin, "boss@ex.ism"), {email: "boss@ex.ism", eyeColor: "green"});
}

@test:Config {groups: ["task-5"]}
function leavesReadOnlyIdentityUnchanged() {
    Identity admin = createAdmin("admin@ex.ism", "green");
    _ = withEmail(admin, "boss@ex.ism");
    test:assertEquals(admin.email, "admin@ex.ism");
}

@test:Config {groups: ["task-5"]}
function returnsChangeableIdentity() {
    Identity admin = createAdmin("admin@ex.ism", "green");
    Identity copy = withEmail(admin, "boss@ex.ism");
    test:assertFalse(copy is readonly);
}

@test:Config {groups: ["task-5"]}
function leavesChangeableIdentityUnchanged() {
    Identity guest = {email: "guest@ex.ism", eyeColor: "blue"};
    Identity copy = withEmail(guest, "new@ex.ism");
    test:assertEquals(guest.email, "guest@ex.ism");
    test:assertEquals(copy, {email: "new@ex.ism", eyeColor: "blue"});
}
