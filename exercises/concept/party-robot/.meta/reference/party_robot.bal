public function welcome(string name) returns string {
    return string `Welcome to my party, ${name}!`;
}

public function happyBirthday(string name, int age) returns string {
    return string `Happy birthday ${name}! You are now ${age} years old!`;
}

public function assignTable(string name, int tableNumber, string seatmate, string direction, float distance)
        returns string {
    string tableText = tableNumber.toString().padZero(3);
    string distanceText = distance.toFixedString(1);
    return welcome(name) + "\n"
        + string `You have been assigned to table ${tableText}. `
        + string `Your table is ${direction}, exactly ${distanceText} meters from here.` + "\n"
        + string `You will be sitting next to ${seatmate}.`;
}
