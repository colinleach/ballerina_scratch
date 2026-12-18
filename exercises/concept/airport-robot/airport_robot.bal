public type Greeter object {
    // Declare the methods of a greeter here.
};

public function sayHello(string name, Greeter greeter) returns string {
    panic error("Please implement the 'sayHello' function");
}

public class Italian {
    *Greeter;

    public function languageName() returns string {
        panic error("Please implement the 'languageName' method");
    }

    public function greet(string name) returns string {
        panic error("Please implement the 'greet' method");
    }
}

public class Portuguese {
    *Greeter;

    public function languageName() returns string {
        panic error("Please implement the 'languageName' method");
    }

    public function greet(string name) returns string {
        panic error("Please implement the 'greet' method");
    }
}

public function sayHelloInEveryLanguage(string name, Greeter[] greeters) returns string[] {
    panic error("Please implement the 'sayHelloInEveryLanguage' function");
}
