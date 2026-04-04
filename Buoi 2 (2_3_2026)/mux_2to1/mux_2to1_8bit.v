module mux_2to1_8bit (
    input wire [7:0] in0,  
    input wire [7:0] in1,  
    input wire sel,
    output wire [7:0] out
);

    // Nếu sel = 1 thì out = in1, ngược lại out = in0
    assign out = sel ? in1 : in0;

endmodule