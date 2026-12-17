public function nameBadge(int? id, string name, string? department) returns string {
    string label = department is () ? "OWNER" : department.toUpperAscii();
    string badge = name + " - " + label;
    if id is () {
        return badge;
    }
    return "[" + id.toString() + "] - " + badge;
}

public function salariesNoId(int?[] ids, int[] salaries) returns int {
    int total = 0;
    foreach int i in 0 ..< ids.length() {
        if ids[i] is () {
            total += salaries[i];
        }
    }
    return total;
}
