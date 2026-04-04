`timescale 1ns / 1ps

module tb_encoder_8to3;

    reg [7:0] in;
    wire [2:0] out;

    encoder_8to3 uut (
        .in(in),
        .out(out)
    );

    initial begin
        $display("--- Test Encoder 8:3 ---");
        in = 8'b00000001; #10; // Kỳ vọng ra 000
        in = 8'b00010000; #10; // Kỳ vọng ra 100
        in = 8'b10000000; #10; // Kỳ vọng ra 111
        in = 8'b00000011; #10; // Lỗi (2 bit 1), kỳ vọng ra 000 (default)
        $finish;
    end

endmodule

