# Mini Radar Detection System (Arduino + Processing)

A 180-degree ultrasonic scanning radar prototype built with **Arduino** and **Processing IDE** that detects nearby obstacles, triggers local audio-visual alerts, and plots live target positions on a PC radar GUI over UART.

## Hardware Components
* **Microcontroller:** Arduino Uno / Nano
* **Sensor:** HC-SR04 Ultrasonic Distance Sensor (`Trig`: Pin 9, `Echo`: Pin 10)
* **Actuator:** SG90 / MG90S Servo Motor (PWM on Pin 6)
* **Alert Indicators:** Piezo Buzzer (Pin 7) & Status LED (Pin 8)

## How It Works
1. **180° Servo Sweep:** Steps the servo angle from `0°` to `180°` and back using PWM control.
2. **Ultrasonic Ranging:** Sends a 10 µs trigger pulse and measures echo pulse width (`pulseIn`) to compute distance (`duration * 0.0343 / 2` cm), clamping out-of-range readings to `400 cm`.
3. **Proximity Alert:** Activates a 1 kHz buzzer tone and LED indicator whenever an object is detected within `20 cm`.
4. **Custom UART Framing:** Streams comma-separated, period-delimited frames (`angle,distance.`) at `9600` baud to a **Processing** desktop app that converts polar coordinates into a live sweeping radar display.

## Files
* `radar_arduino.ino` — Embedded firmware for servo sweep, ultrasonic ranging, alert logic, and UART transmission.
* `radar_display.pde` — Processing GUI for serial frame parsing (`bufferUntil('.')`) and real-time polar visualization.
