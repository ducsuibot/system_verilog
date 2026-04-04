`timescale 1ns / 1ps

module tb_mux_2to1_8bit;

    reg [7:0] in0;
    reg [7:0] in1;
    reg sel;
    wire [7:0] out;

    mux_2to1_8bit uut (
        .in0(in0),
        .in1(in1),
        .sel(sel),
        .out(out)
    );

    initial begin
        $display("--- Test MUX 2:1 8-bit ---");
        in0 = 8'hAA; // 10101010
        in1 = 8'hBB; // 10111011
        
        sel = 1'b0; #10; // Kỳ vọng ra AA
        sel = 1'b1; #10; // Kỳ vọng ra BB
        $finish;
    end

endmodule