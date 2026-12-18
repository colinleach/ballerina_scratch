public function shiftBack(int value, int amount) returns int {
    return value >>> amount;
}

public function setBits(int value, int mask) returns int {
    return value | mask;
}

public function flipBits(int value, int mask) returns int {
    return value ^ mask;
}

public function clearBits(int value, int mask) returns int {
    return value & ~mask;
}

public function isBitSet(int value, int position) returns boolean {
    return (value & (1 << position)) != 0;
}
