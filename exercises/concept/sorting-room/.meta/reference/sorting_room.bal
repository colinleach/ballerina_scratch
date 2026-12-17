public type NumberBox record {|
    int|float number;
|};

public type FancyNumberBox record {|
    string fancyNumber;
|};

function oneDecimal(int|float number) returns string {
    float value = number is int ? <float>number : number;
    return value.toFixedString(1);
}

public function describeNumber(int|float number) returns string {
    return "This is the number " + oneDecimal(number);
}

public function describeNumberBox(NumberBox box) returns string {
    return "This is a box containing the number " + oneDecimal(box.number);
}

public function extractFancyNumber(FancyNumberBox box) returns int {
    int|error number = int:fromString(box.fancyNumber);
    return number is int ? number : 0;
}

public function describeFancyNumberBox(FancyNumberBox box) returns string {
    return "This is a fancy box containing the number " + oneDecimal(extractFancyNumber(box));
}

public function describeAnything(anydata item) returns string {
    if item is int|float {
        return describeNumber(item);
    } else if item is NumberBox {
        return describeNumberBox(item);
    } else if item is FancyNumberBox {
        return describeFancyNumberBox(item);
    }
    return "Return to sender";
}
