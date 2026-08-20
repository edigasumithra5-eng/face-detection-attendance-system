`timescale 1ns/1ps

module face_attendance_system_tb;

reg clk;
reg reset;
reg face_detected;
reg [3:0] student_id;

wire attendance_marked;
wire [7:0] attendance_count;

face_attendance_system DUT (

    .clk(clk),
    .reset(reset),
    .face_detected(face_detected),
    .student_id(student_id),

    .attendance_marked(attendance_marked),
    .attendance_count(attendance_count)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $dumpfile("simulation/face_attendance.vcd");
    $dumpvars(0, face_attendance_system_tb);

    $monitor(
        "Time=%0t | Face=%b | Student ID=%d | Attendance Marked=%b | Total Attendance=%d",
        $time,
        face_detected,
        student_id,
        attendance_marked,
        attendance_count
    );

    // Reset
    reset = 1;
    face_detected = 0;
    student_id = 0;

    #10;

    reset = 0;

    // Student 1
    #10;
    student_id = 1;
    face_detected = 1;

    #10;
    face_detected = 0;

    // Student 2
    #10;
    student_id = 2;
    face_detected = 1;

    #10;
    face_detected = 0;

    // Student 3
    #10;
    student_id = 3;
    face_detected = 1;

    #10;
    face_detected = 0;

    // Student 2 again
    // Attendance should NOT increase
    #10;
    student_id = 2;
    face_detected = 1;

    #10;
    face_detected = 0;

    // Student 4
    #10;
    student_id = 4;
    face_detected = 1;

    #10;
    face_detected = 0;

    #10;

    $display("------------------------------------------");
    $display("       FINAL ATTENDANCE RESULT");
    $display("------------------------------------------");

    $display("Total Students Present = %d", attendance_count);

    if (attendance_count == 4)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");

    $display("------------------------------------------");

    #10;
    $finish;

end

endmodule