public function isEmphatic(int[] ratings) returns boolean {
    return ratings.every(rating => rating == 1 || rating == 5);
}

public function emphatics(int[][] customers) returns int[][] {
    return customers.filter(isEmphatic);
}

public function toBinary(int[] ratings) returns int[] {
    return ratings.map(rating => rating == 5 ? 1 : 0);
}

public function toBinaryMatrix(int[][] customers) returns int[][] {
    return customers.map(toBinary);
}

public function cheeseScores(int[][] matrix) returns int[] {
    int[] scores = [];
    foreach int cheese in 0 ..< matrix[0].length() {
        scores.push(matrix.filter(row => row[cheese] == 1).length());
    }
    return scores;
}
