public function canDoFastAttack(boolean knightIsAwake) returns boolean {
    return !knightIsAwake;
}

public function canSpy(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake) returns boolean {
    return knightIsAwake || archerIsAwake || prisonerIsAwake;
}

public function canSignalPrisoner(boolean archerIsAwake, boolean prisonerIsAwake) returns boolean {
    return prisonerIsAwake && !archerIsAwake;
}

public function canFreePrisoner(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake,
        boolean petDogIsPresent) returns boolean {
    return (petDogIsPresent && !archerIsAwake)
        || (!petDogIsPresent && prisonerIsAwake && !knightIsAwake && !archerIsAwake);
}
