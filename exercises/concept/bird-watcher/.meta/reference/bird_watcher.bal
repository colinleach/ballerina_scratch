const int DAYS_PER_WEEK = 7;

public function totalBirdCount(int[] birdsPerDay) returns int {
    int total = 0;
    foreach int count in birdsPerDay {
        total += count;
    }
    return total;
}

public function birdsInWeek(int[] birdsPerDay, int week) returns int {
    int firstDay = (week - 1) * DAYS_PER_WEEK;
    int total = 0;
    foreach int day in firstDay ..< firstDay + DAYS_PER_WEEK {
        total += birdsPerDay[day];
    }
    return total;
}

public function hasDayWithoutBirds(int[] birdsPerDay) returns boolean {
    foreach int count in birdsPerDay {
        if count == 0 {
            return true;
        }
    }
    return false;
}

public function fixBirdCountLog(int[] birdsPerDay) returns int[] {
    int day = 0;
    while day < birdsPerDay.length() {
        birdsPerDay[day] += 1;
        day += 2;
    }
    return birdsPerDay;
}
