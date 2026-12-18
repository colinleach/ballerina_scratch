public type Order record {|
    int id;
    string customer;
    int quantity;
|};

public function sortQuantities(int[] quantities) returns int[] {
    panic error("Please implement the 'sortQuantities' function");
}

public function sortCustomers(string[] customers) returns string[] {
    panic error("Please implement the 'sortCustomers' function");
}

public function productionSchedule(Order[] orders) returns Order[] {
    panic error("Please implement the 'productionSchedule' function");
}

public function shippingSchedule(Order[] schedule) returns Order[] {
    panic error("Please implement the 'shippingSchedule' function");
}
