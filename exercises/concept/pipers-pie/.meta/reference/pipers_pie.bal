public function factorial(int n) returns int {
    if n == 0 {
        return 1;
    }
    return n * factorial(n - 1);
}

public function doubleFactorial(int n) returns int {
    if n <= 1 {
        return 1;
    }
    return n * doubleFactorial(n - 2);
}

public function pipersPi(int maxTerm) returns float {
    float term = 2.0 * <float>factorial(maxTerm) / <float>doubleFactorial(2 * maxTerm + 1);
    if maxTerm == 0 {
        return term;
    }
    return pipersPi(maxTerm - 1) + term;
}
