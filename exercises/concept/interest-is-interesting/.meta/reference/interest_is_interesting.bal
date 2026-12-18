public function interestRate(decimal balance) returns float {
    if balance < 0d {
        return 3.213;
    } else if balance < 1000d {
        return 0.5;
    } else if balance < 5000d {
        return 1.621;
    }
    return 2.475;
}

public function interest(decimal balance) returns decimal {
    return balance * <decimal>interestRate(balance) / 100;
}

public function annualBalanceUpdate(decimal balance) returns decimal {
    return balance + interest(balance);
}

public function yearsBeforeDesiredBalance(decimal balance, decimal targetBalance) returns int {
    decimal current = balance;
    int years = 0;
    while current < targetBalance {
        current = annualBalanceUpdate(current);
        years += 1;
    }
    return years;
}

public function statementBalance(decimal balance) returns decimal {
    return balance.round(2);
}
