`timescale 1ns / 1ps

module tb_decoder_3to8;

    // Khai báo tín hiệu
    reg [2:0] in;
    wire [7:0] out;

    // Gọi module
    decoder_3to8 uut (
        .in(in),
        .out(out)
    );

    // Cấp tín hiệu mô phỏng
    initial begin
        $display("--- Test Decoder 3:8 ---");
        in = 3'b000; #10;
        in = 3'b001; #10;
        in = 3'b100; #10;
        in = 3'b111; #10;
        $finish;
    end

endmodule

