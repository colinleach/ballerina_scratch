public function exchangeMoney(float budget, float exchangeRate) returns float {
    return budget / exchangeRate;
}

public function getChange(float budget, float exchangingValue) returns float {
    return budget - exchangingValue;
}

public function getValueOfBills(int denomination, int numberOfBills) returns int {
    return denomination * numberOfBills;
}

public function getNumberOfBills(float amount, int denomination) returns int {
    return (<int>float:floor(amount)) / denomination;
}

public function getLeftoverOfBills(float amount, int denomination) returns float {
    return amount % denomination;
}

public function exchangeableValue(float budget, float exchangeRate, int spread, int denomination) returns int {
    float actualRate = exchangeRate * (1.0 + <float>spread / 100.0);
    float exchanged = exchangeMoney(budget, actualRate);
    return getValueOfBills(denomination, getNumberOfBills(exchanged, denomination));
}
