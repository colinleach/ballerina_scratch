public function parseCard(string card) returns int {
    match card {
        "ace" => {
            return 11;
        }
        "two" => {
            return 2;
        }
        "three" => {
            return 3;
        }
        "four" => {
            return 4;
        }
        "five" => {
            return 5;
        }
        "six" => {
            return 6;
        }
        "seven" => {
            return 7;
        }
        "eight" => {
            return 8;
        }
        "nine" => {
            return 9;
        }
        "ten"|"jack"|"queen"|"king" => {
            return 10;
        }
        _ => {
            return 0;
        }
    }
}

public function firstTurn(string card1, string card2, string dealerCard) returns string {
    int dealerScore = parseCard(dealerCard);
    match parseCard(card1) + parseCard(card2) {
        22 => {
            return "P";
        }
        21 if dealerScore < 10 => {
            return "W";
        }
        var score if score >= 17 => {
            return "S";
        }
        var score if score >= 12 && dealerScore < 7 => {
            return "S";
        }
        _ => {
            return "H";
        }
    }
}
