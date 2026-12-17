import ballerina/test;

// Task 1: Extract coordinates

@test:Config {groups: ["task-1"], dataProvider: getCoordinateCases}
function extractsCoordinate(string treasure, string coordinate) {
    test:assertEquals(getCoordinate([treasure, coordinate]), coordinate);
}

function getCoordinateCases() returns map<[string, string]> {
    return {
        "Scrimshaw Whale's Tooth": ["Scrimshaw Whale's Tooth", "2A"],
        "Brass Spyglass": ["Brass Spyglass", "4B"],
        "Robot Parrot": ["Robot Parrot", "1C"],
        "Glass Starfish": ["Glass Starfish", "6D"],
        "Crystal Crab": ["Crystal Crab", "6A"],
        "Angry Monkey Figurine": ["Angry Monkey Figurine", "5B"]
    };
}

// Task 2: Format coordinates

@test:Config {groups: ["task-2"], dataProvider: convertCoordinateCases}
function convertsCoordinateToTuple(string coordinate, [string, string] expected) {
    test:assertEquals(convertCoordinate(coordinate), expected);
}

function convertCoordinateCases() returns map<[string, [string, string]]> {
    return {
        "2A": ["2A", ["2", "A"]],
        "4B": ["4B", ["4", "B"]],
        "6A": ["6A", ["6", "A"]],
        "8C": ["8C", ["8", "C"]]
    };
}

// Task 3: Match coordinates

@test:Config {groups: ["task-3"], dataProvider: compareRecordsCases}
function comparesCoordinates([string, string] azaraRecord, [string, [string, string], string] ruiRecord, boolean expected) {
    test:assertEquals(compareRecords(azaraRecord, ruiRecord), expected);
}

function compareRecordsCases() returns map<[[string, string], [string, [string, string], string], boolean]> {
    return {
        "Scrimshaw Whale's Tooth at Deserted Docks": [
            ["Scrimshaw Whale's Tooth", "2A"],
            ["Deserted Docks", ["2", "A"], "Blue"],
            true
        ],
        "Glass Starfish at Tangled Seaweed Patch": [
            ["Glass Starfish", "6D"],
            ["Tangled Seaweed Patch", ["6", "D"], "Orange"],
            true
        ],
        "Vintage Pirate Hat at Quiet Inlet": [
            ["Vintage Pirate Hat", "7E"],
            ["Quiet Inlet (Island of Mystery)", ["7", "E"], "Orange"],
            true
        ],
        "Model Ship in Large Bottle at Harbor Managers Office": [
            ["Model Ship in Large Bottle", "8A"],
            ["Harbor Managers Office", ["8", "A"], "Purple"],
            true
        ],
        "Brass Spyglass not at Seaside Cottages": [
            ["Brass Spyglass", "4B"],
            ["Seaside Cottages", ["1", "C"], "Blue"],
            false
        ],
        "Angry Monkey Figurine not at Aqua Lagoon": [
            ["Angry Monkey Figurine", "5B"],
            ["Aqua Lagoon (Island of Mystery)", ["1", "F"], "Yellow"],
            false
        ],
        "Brass Spyglass not at Spiky Rocks": [
            ["Brass Spyglass", "4B"],
            ["Spiky Rocks", ["3", "D"], "Yellow"],
            false
        ],
        "Brass Spyglass not at Hidden Spring, in the same row": [
            ["Brass Spyglass", "4B"],
            ["Hidden Spring (Island of Mystery)", ["4", "E"], "Yellow"],
            false
        ],
        "Angry Monkey Figurine not at Abandoned Lighthouse, in the same column": [
            ["Angry Monkey Figurine", "5B"],
            ["Abandoned Lighthouse", ["4", "B"], "Blue"],
            false
        ]
    };
}

// Task 4: Combine matched records

@test:Config {groups: ["task-4"], dataProvider: createRecordCases}
function combinesMatchedRecords([string, string] azaraRecord, [string, [string, string], string] ruiRecord,
        [string, string, string, string] expected) {
    test:assertEquals(createRecord(azaraRecord, ruiRecord), expected);
}

function createRecordCases() returns map<[[string, string], [string, [string, string], string], [string, string, string, string]]> {
    return {
        "Scrimshaw Whale's Tooth at Deserted Docks": [
            ["Scrimshaw Whale's Tooth", "2A"],
            ["Deserted Docks", ["2", "A"], "Blue"],
            ["2A", "Deserted Docks", "Blue", "Scrimshaw Whale's Tooth"]
        ],
        "Glass Starfish at Tangled Seaweed Patch": [
            ["Glass Starfish", "6D"],
            ["Tangled Seaweed Patch", ["6", "D"], "Orange"],
            ["6D", "Tangled Seaweed Patch", "Orange", "Glass Starfish"]
        ],
        "Brass Spyglass at Abandoned Lighthouse": [
            ["Brass Spyglass", "4B"],
            ["Abandoned Lighthouse", ["4", "B"], "Blue"],
            ["4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass"]
        ],
        "Pirate Flag at Windswept Hilltop": [
            ["Pirate Flag", "7F"],
            ["Windswept Hilltop (Island of Mystery)", ["7", "F"], "Orange"],
            ["7F", "Windswept Hilltop (Island of Mystery)", "Orange", "Pirate Flag"]
        ]
    };
}
