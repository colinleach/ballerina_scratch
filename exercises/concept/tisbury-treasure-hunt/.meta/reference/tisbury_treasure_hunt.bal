public function getCoordinate([string, string] azaraRecord) returns string {
    return azaraRecord[1];
}

public function convertCoordinate(string coordinate) returns [string, string] {
    return [coordinate.substring(0, 1), coordinate.substring(1)];
}

public function compareRecords([string, string] azaraRecord, [string, [string, string], string] ruiRecord) returns boolean {
    return convertCoordinate(getCoordinate(azaraRecord)) == ruiRecord[1];
}

public function createRecord([string, string] azaraRecord, [string, [string, string], string] ruiRecord)
        returns [string, string, string, string] {
    var [treasure, coordinate] = azaraRecord;
    var [location, _, quadrant] = ruiRecord;
    return [coordinate, location, quadrant, treasure];
}
