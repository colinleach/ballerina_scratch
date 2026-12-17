public type NumberBox record {|
    int|float number;
|};

public type FancyNumberBox record {|
    string fancyNumber;
|};

public function describeNumber(int|float number) returns string {
    panic error("Please implement the 'describeNumber' function");
}

public function describeNumberBox(NumberBox box) returns string {
    panic error("Please implement the 'describeNumberBox' function");
}

public function extractFancyNumber(FancyNumberBox box) returns int {
    panic error("Please implement the 'extractFancyNumber' function");
}

public function describeFancyNumberBox(FancyNumberBox box) returns string {
    panic error("Please implement the 'describeFancyNumberBox' function");
}

public function describeAnything(anydata item) returns string {
    panic error("Please implement the 'describeAnything' function");
}
