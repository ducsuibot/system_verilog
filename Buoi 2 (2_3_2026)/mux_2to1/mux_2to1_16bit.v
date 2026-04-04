module mux_2to1_16bit (
    input wire [15:0] in0,  // Đầu vào 0, rộng 16 bit
    input wire [15:0] in1,  // Đầu vào 1, rộng 16 bit
    input wire sel,         // Chân lựa chọn (1 bit)
    output wire [15:0] out  // Đầu ra, rộng 16 bit
);

    // Nếu sel = 1 thì out = in1, ngược lại nếu sel = 0 thì out = in0
    assign out = sel ? in1 : in0;

endmodule