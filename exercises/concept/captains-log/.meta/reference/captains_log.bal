import ballerina/random;

public function randomPlanet() returns string|error {
    string[] planetClasses = ["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"];
    return planetClasses[check random:createIntInRange(0, planetClasses.length())];
}

public function randomShipRegistryNumber() returns string|error {
    int number = check random:createIntInRange(1000, 10000);
    return string `NCC-${number}`;
}

public function randomStardate() returns float {
    return 41000.0 + random:createDecimal() * 1000.0;
}

public function randomRoundedStardate() returns float|error {
    int tenths = check random:createIntInRange(410000, 420001);
    return <float>tenths / 10.0;
}

public function pickStarships(string[] starships, int numberNeeded) returns string[]|error {
    string[] remaining = [];
    foreach string starship in starships {
        remaining.push(starship);
    }
    string[] picked = [];
    foreach int _ in 0 ..< numberNeeded {
        picked.push(remaining.remove(check random:createIntInRange(0, remaining.length())));
    }
    return picked;
}
