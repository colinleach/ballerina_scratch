public type Greeter object {
    public function languageName() returns string;
    public function greet(string name) returns string;
};

public function sayHello(string name, Greeter greeter) returns string {
    return "I can speak " + greeter.languageName() + ": " + greeter.greet(name);
}

public class Italian {
    *Greeter;

    public function languageName() returns string {
        return "Italian";
    }

    public function greet(string name) returns string {
        return "Ciao " + name + "!";
    }
}

public class Portuguese {
    *Greeter;

    public function languageName() returns string {
        return "Portuguese";
    }

    public function greet(string name) returns string {
        return "Olá " + name + "!";
    }
}

public function sayHelloInEveryLanguage(string name, Greeter[] greeters) returns string[] {
    string[] greetings = [];
    foreach Greeter greeter in greeters {
        greetings.push(sayHello(name, greeter));
    }
    return greetings;
}
