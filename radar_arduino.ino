#include <Servo.h>

Servo radarServo;

const int trigPin = 9;
const int echoPin = 10;

const int buzzer = 7;
const int ledPin = 8;

long duration;
int distance;

void setup() {

  radarServo.attach(6);

  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);

  pinMode(buzzer, OUTPUT);
  pinMode(ledPin, OUTPUT);

  Serial.begin(9600);
}

void loop() {

  // Rotate from 0 to 180
  for (int angle = 0; angle <= 180; angle++) {

    radarServo.write(angle);

    delay(30);

    distance = getDistance();

    // Obstacle detected
    if(distance < 20) {

      tone(buzzer, 1000);

      digitalWrite(ledPin, HIGH);

      delay(100);

      digitalWrite(ledPin, LOW);

      delay(100);
    }
    else {

      noTone(buzzer);

      digitalWrite(ledPin, LOW);
    }

    Serial.print(angle);
    Serial.print(",");

    Serial.print(distance);
    Serial.println(".");
  }

  // Rotate from 180 to 0
  for (int angle = 180; angle >= 0; angle--) {

    radarServo.write(angle);

    delay(30);

    distance = getDistance();

    // Obstacle detected
    if(distance < 20) {

      tone(buzzer, 1000);

      digitalWrite(ledPin, HIGH);

      delay(100);

      digitalWrite(ledPin, LOW);

      delay(100);
    }
    else {

      noTone(buzzer);

      digitalWrite(ledPin, LOW);
    }

    Serial.print(angle);
    Serial.print(",");

    Serial.print(distance);
    Serial.println(".");
  }
}

int getDistance() {

  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);

  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);

  digitalWrite(trigPin, LOW);

  duration = pulseIn(echoPin, HIGH);

  distance = duration * 0.0343 / 2;

  // Remove wrong readings
  if(distance > 400 || distance <= 0) {

    distance = 400;
  }

  return distance;
}
