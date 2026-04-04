`timescale 1ns / 1ps

module tb_mux_4to1_16bit;

    reg [15:0] in0, in1, in2, in3;
    reg [1:0] sel;
    wire [15:0] out;

    mux_4to1_16bit uut (
        .in0(in0), .in1(in1), .in2(in2), .in3(in3),
        .sel(sel),
        .out(out)
    );

    initial begin
        $display("--- Test MUX 4:1 16-bit ---");
        in0 = 16'h1111; 
        in1 = 16'h2222; 
        in2 = 16'h3333; 
        in3 = 16'h4444; 
        
        sel = 2'b00; #10; // Kỳ vọng ra 1111
        sel = 2'b01; #10; // Kỳ vọng ra 2222
        sel = 2'b10; #10; // Kỳ vọng ra 3333
        sel = 2'b11; #10; // Kỳ vọng ra 4444
        $finish;
    end

endmodule