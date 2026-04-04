module mux_4to1_8bit (
    input wire [7:0] in0, // Đầu vào dữ liệu 0 (8-bit)
    input wire [7:0] in1, // Đầu vào dữ liệu 1 (8-bit)
    input wire [7:0] in2, // Đầu vào dữ liệu 2 (8-bit)
    input wire [7:0] in3, // Đầu vào dữ liệu 3 (8-bit)
    input wire [1:0] sel, // Chân chọn (2-bit)
    output reg [7:0] out  // Đầu ra (8-bit) - Khai báo 'reg' để dùng trong khối always
);

    always @(*) begin
        case (sel)
            2'b00: out = in0;
            2'b01: out = in1;
            2'b10: out = in2;
            2'b11: out = in3;
            default: out = 8'b0; // Đổi từ 16'b0 thành 8'b0 cho phù hợp với độ rộng 8-bit
        endcase
    end

endmodule