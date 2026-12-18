public function getCoordinate([string, string] azaraEntry) returns string {
    return azaraEntry[1];
}

public function convertCoordinate(string coordinate) returns [string, string] {
    return [coordinate.substring(0, 1), coordinate.substring(1)];
}

public function compareEntries([string, string] azaraEntry, [string, [string, string], string] ruiEntry) returns boolean {
    return convertCoordinate(getCoordinate(azaraEntry)) == ruiEntry[1];
}

public function createEntry([string, string] azaraEntry, [string, [string, string], string] ruiEntry)
        returns [string, string, string, string] {
    var [treasure, coordinate] = azaraEntry;
    var [location, _, quadrant] = ruiEntry;
    return [coordinate, location, quadrant, treasure];
}
