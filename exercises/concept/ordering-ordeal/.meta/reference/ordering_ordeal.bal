import ballerina/lang.array;

public type Order record {|
    int id;
    string customer;
    int quantity;
|};

public function sortQuantities(int[] quantities) returns int[] {
    return quantities.sort(array:DESCENDING);
}

public function sortCustomers(string[] customers) returns string[] {
    return customers.sort(array:ASCENDING, customer => customer.toLowerAscii());
}

public function productionSchedule(Order[] orders) returns Order[] {
    return orders.sort(array:DESCENDING, o => o.quantity);
}

public function shippingSchedule(Order[] schedule) returns Order[] {
    Order[] byArrival = schedule.sort(array:ASCENDING, o => o.id);
    return byArrival.sort(array:ASCENDING, o => o.customer);
}
