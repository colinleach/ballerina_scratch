public class Car {
    private int speed;
    private int batteryDrain;
    private int battery = 100;
    private int distance = 0;

    public function init(int speed, int batteryDrain) returns error? {
        if speed <= 0 {
            return error("Speed must be positive");
        }
        if batteryDrain <= 0 {
            return error("Battery drain must be positive");
        }
        self.speed = speed;
        self.batteryDrain = batteryDrain;
    }

    public function displayDistance() returns string {
        return "Driven " + self.distance.toString() + " meters";
    }

    public function displayBattery() returns string {
        return "Battery at " + self.battery.toString() + "%";
    }

    public function drive() returns error? {
        if self.battery < self.batteryDrain {
            return error("Not enough battery");
        }
        self.battery -= self.batteryDrain;
        self.distance += self.speed;
    }

    public function canFinish(int trackDistance) returns boolean {
        return self.battery / self.batteryDrain * self.speed >= trackDistance;
    }
}
