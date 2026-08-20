`timescale 1ns/1ps

module face_attendance_system (
    input wire clk,
    input wire reset,
    input wire face_detected,
    input wire [3:0] student_id,

    output reg attendance_marked,
    output reg [7:0] attendance_count
);

reg [15:0] student_present;

always @(posedge clk or posedge reset) begin

    if (reset) begin
        attendance_marked <= 1'b0;
        attendance_count <= 8'd0;
        student_present <= 16'd0;
    end

    else begin

        attendance_marked <= 1'b0;

        if (face_detected) begin

            if (!student_present[student_id]) begin

                student_present[student_id] <= 1'b1;
                attendance_count <= attendance_count + 1'b1;
                attendance_marked <= 1'b1;

            end
        end
    end
end

endmodule