import ballerina/test;

// Task 1: Shift back the bits

@test:Config {groups: ["task-1"]}
function shiftsBackByTwo() {
    test:assertEquals(shiftBack(0x9, 2), 0x2);
}

@test:Config {groups: ["task-1"]}
function shiftsBackByFour() {
    test:assertEquals(shiftBack(0xFF, 4), 0xF);
}

@test:Config {groups: ["task-1"]}
function shiftsBackByZero() {
    test:assertEquals(shiftBack(0x2A, 0), 0x2A);
}

@test:Config {groups: ["task-1"]}
function shiftsBackANegativeValueWithZeros() {
    test:assertEquals(shiftBack(-16, 2), 0x3FFFFFFFFFFFFFFC);
}

@test:Config {groups: ["task-1"]}
function shiftsBackAllOnesWithZeros() {
    test:assertEquals(shiftBack(-1, 60), 0xF);
}

// Task 2: Set some bits

@test:Config {groups: ["task-2"]}
function setsBitsFromTheMask() {
    test:assertEquals(setBits(0x6, 0x5), 0x7);
}

@test:Config {groups: ["task-2"]}
function setsBitsInZero() {
    test:assertEquals(setBits(0x0, 0xA5), 0xA5);
}

@test:Config {groups: ["task-2"]}
function setsBitsThatAreAlreadySet() {
    test:assertEquals(setBits(0xF0, 0x30), 0xF0);
}

@test:Config {groups: ["task-2"]}
function setsNoBitsWithAnEmptyMask() {
    test:assertEquals(setBits(0x1234, 0x0), 0x1234);
}

// Task 3: Flip specific bits

@test:Config {groups: ["task-3"]}
function flipsBitsFromTheMask() {
    test:assertEquals(flipBits(0xC, 0x5), 0x9);
}

@test:Config {groups: ["task-3"]}
function flipsBitsOnAndOff() {
    test:assertEquals(flipBits(0xF0, 0xFF), 0x0F);
}

@test:Config {groups: ["task-3"]}
function flipsNoBitsWithAnEmptyMask() {
    test:assertEquals(flipBits(0x1234, 0x0), 0x1234);
}

@test:Config {groups: ["task-3"]}
function flipsEveryBitWithAFullMask() {
    test:assertEquals(flipBits(0x5, -1), -6);
}

// Task 4: Clear specific bits

@test:Config {groups: ["task-4"]}
function clearsBitsFromTheMask() {
    test:assertEquals(clearBits(0x6, 0x5), 0x2);
}

@test:Config {groups: ["task-4"]}
function clearsBitsThatAreAlreadyClear() {
    test:assertEquals(clearBits(0xF0, 0x0F), 0xF0);
}

@test:Config {groups: ["task-4"]}
function clearsNoBitsWithAnEmptyMask() {
    test:assertEquals(clearBits(0x1234, 0x0), 0x1234);
}

@test:Config {groups: ["task-4"]}
function clearsEveryBitWithAFullMask() {
    test:assertEquals(clearBits(0x1234, -1), 0);
}

@test:Config {groups: ["task-4"]}
function clearsTheSignBit() {
    test:assertEquals(clearBits(-1, 1 << 63), 0x7FFFFFFFFFFFFFFF);
}

// Task 5: Check a bit

@test:Config {groups: ["task-5"]}
function rightmostBitIsSet() {
    test:assertTrue(isBitSet(0x5, 0));
}

@test:Config {groups: ["task-5"]}
function secondBitIsNotSet() {
    test:assertFalse(isBitSet(0x5, 1));
}

@test:Config {groups: ["task-5"]}
function thirdBitIsSet() {
    test:assertTrue(isBitSet(0x5, 2));
}

@test:Config {groups: ["task-5"]}
function bitBeyondTheValueIsNotSet() {
    test:assertFalse(isBitSet(0x5, 10));
}

@test:Config {groups: ["task-5"]}
function signBitOfANegativeValueIsSet() {
    test:assertTrue(isBitSet(-8, 63));
}

@test:Config {groups: ["task-5"]}
function signBitOfAPositiveValueIsNotSet() {
    test:assertFalse(isBitSet(0x7FFFFFFFFFFFFFFF, 63));
}
