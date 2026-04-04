`timescale 1ns / 1ps

module tb_mux_2to1_16bit;

    reg [15:0] in0;
    reg [15:0] in1;
    reg sel;
    wire [15:0] out;

    mux_2to1_16bit uut (
        .in0(in0),
        .in1(in1),
        .sel(sel),
        .out(out)
    );

    initial begin
        $display("--- Test MUX 2:1 16-bit ---");
        in0 = 16'hAAAA; 
        in1 = 16'hBBBB; 
        
        sel = 1'b0; #10; // Kỳ vọng ra AAAA
        sel = 1'b1; #10; // Kỳ vọng ra BBBB
        $finish;
    end

endmodule