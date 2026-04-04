module mux_4to1_16bit (
    input wire [15:0] in0, // Đầu vào dữ liệu 0 (16-bit)
    input wire [15:0] in1, // Đầu vào dữ liệu 1 (16-bit)
    input wire [15:0] in2, // Đầu vào dữ liệu 2 (16-bit)
    input wire [15:0] in3, // Đầu vào dữ liệu 3 (16-bit)
    input wire [1:0] sel,  // Chân chọn (2-bit)
    output reg [15:0] out  // Đầu ra (16-bit) - Khai báo 'reg' để dùng trong khối always
);

    always @(*) begin
        case (sel)
            2'b00: out = in0;
            2'b01: out = in1;
            2'b10: out = in2;
            2'b11: out = in3;
            default: out = 16'b0; // Đảm bảo an toàn, tránh sinh ra chốt (latch) không mong muốn
        endcase
    end

endmodule