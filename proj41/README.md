# Face Detection Attendance System Using Verilog

## 📌 Project Title

**Face Detection Attendance System Using Verilog HDL**

## 📖 Project Description

The Face Detection Attendance System is an educational digital hardware project designed using Verilog HDL.

The system receives a simulated face-detection signal and a student ID. When a face is detected, the system checks whether the student has already been marked present. If the student has not been recorded previously, attendance is marked and the total attendance count is increased.

This project demonstrates the basic RTL logic that could be used as part of a larger FPGA-based attendance system.

## 🎯 Objectives

* Detect a simulated face-detection event.
* Identify a student using a student ID.
* Automatically mark attendance.
* Prevent duplicate attendance.
* Count the total number of students present.
* Verify the design using a Verilog testbench.
* Generate a VCD waveform for simulation.

## ⚠️ Important Note

This Verilog project does not perform actual image processing or facial recognition. Real face detection requires a camera and an image-processing/AI system.

For this RTL project, the output of a hypothetical face-recognition module is represented by the `face_detected` input and `student_id` input.

## 🛠️ Technologies Used

* Verilog HDL
* Visual Studio Code
* Icarus Verilog
* GTKWave
* GitHub

## 📂 Project Structure

```text
face-detection-attendance-system/
│
├── src/
│   └── face_attendance_system.v
│
├── testbench/
│   └── face_attendance_system_tb.v
│
├── simulation/
│   └── face_attendance.vcd
│
├── README.md
└── output.txt
```

## ⚙️ Working Principle

```text
             Face Detection
                   |
                   v
          +----------------+
          | Face Detected? |
          +-------+--------+
                  |
                 YES
                  |
                  v
          +----------------+
          |   Student ID   |
          +-------+--------+
                  |
                  v
          +----------------+
          | Already Marked?|
          +---+--------+---+
              |        |
             YES       NO
              |        |
              |        v
              |   Mark Attendance
              |        |
              |        v
              |   Increase Counter
              |
              v
        No Duplicate Entry
```

## 🔌 Input Signals

| Signal          |  Width | Description                   |
| --------------- | -----: | ----------------------------- |
| `clk`           |  1 bit | System clock                  |
| `reset`         |  1 bit | Resets attendance             |
| `face_detected` |  1 bit | Indicates detected face       |
| `student_id`    | 4 bits | Student identification number |

## 📤 Output Signals

| Signal              |  Width | Description                     |
| ------------------- | -----: | ------------------------------- |
| `attendance_marked` |  1 bit | Indicates successful attendance |
| `attendance_count`  | 8 bits | Total students present          |

## 🧪 Test Scenario

The testbench performs the following operations:

1. Reset the attendance system.
2. Detect Student 1.
3. Detect Student 2.
4. Detect Student 3.
5. Detect Student 2 again.
6. Detect Student 4.
7. Display the final attendance count.
8. Verify that duplicate attendance was not counted.

## 📊 Expected Result

```text
Student 1 → Attendance Marked
Student 2 → Attendance Marked
Student 3 → Attendance Marked
Student 2 → Already Marked
Student 4 → Attendance Marked

Total Students Present = 4
TEST PASSED
```

## ▶️ Running the Project in VS Code

Open the project folder in Visual Studio Code.

Open:

```text
Terminal → New Terminal
```

Compile the Verilog design and testbench:

```bash
iverilog -o attendance_sim src/face_attendance_system.v testbench/face_attendance_system_tb.v
```

Run the simulation:

```bash
vvp attendance_sim
```

## 🌊 Waveform Simulation

The testbench creates:

```text
simulation/face_attendance.vcd
```

This VCD file can be viewed using GTKWave.

Important signals to observe:

* `clk`
* `reset`
* `face_detected`
* `student_id`
* `attendance_marked`
* `attendance_count`

## 🧪 Test Cases

| Test Case | Student ID | Face | Expected Result    |
| --------- | ---------: | :--: | ------------------ |
| 1         |          1 |   1  | Attendance marked  |
| 2         |          2 |   1  | Attendance marked  |
| 3         |          3 |   1  | Attendance marked  |
| 4         |          2 |   1  | Duplicate rejected |
| 5         |          4 |   1  | Attendance marked  |

## 🚀 Future Improvements

* Connect a real camera module.
* Add an FPGA-compatible camera interface.
* Add a real face-recognition processor.
* Add LCD or OLED display.
* Add date and time recording.
* Store attendance in external memory.
* Add RFID as an alternative identification method.
* Add Wi-Fi connectivity for attendance reports.

## 🎓 Applications

* Schools
* Colleges
* Laboratories
* Offices
* Training centers
* Educational FPGA demonstrations

## 📜 Conclusion

The Face Detection Attendance System demonstrates how Verilog HDL can be used to implement attendance-control logic. The project detects a simulated face event, identifies the student, prevents duplicate attendance and maintains an attendance count.

The design is suitable for learning RTL design, counters, registers, testbench development and Verilog simulation.

## ⚠️ Educational Disclaimer

This project is an RTL/FPGA educational model. It does not implement a complete real-world facial recognition system and should not be used as a standalone biometric attendance or security system.
