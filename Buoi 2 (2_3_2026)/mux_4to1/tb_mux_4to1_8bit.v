`timescale 1ns / 1ps

module tb_mux_4to1_8bit;

    reg [7:0] in0, in1, in2, in3;
    reg [1:0] sel;
    wire [7:0] out;

    mux_4to1_8bit uut (
        .in0(in0), .in1(in1), .in2(in2), .in3(in3),
        .sel(sel),
        .out(out)
    );

    initial begin
        $display("--- Test MUX 4:1 8-bit ---");
        in0 = 8'h11; 
        in1 = 8'h22; 
        in2 = 8'h33; 
        in3 = 8'h44; 
        
        sel = 2'b00; #10; // Kỳ vọng ra 11
        sel = 2'b01; #10; // Kỳ vọng ra 22
        sel = 2'b10; #10; // Kỳ vọng ra 33
        sel = 2'b11; #10; // Kỳ vọng ra 44
        $finish;
    end

endmodule