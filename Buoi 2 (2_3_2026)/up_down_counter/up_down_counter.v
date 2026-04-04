module up_down_counter (
    input wire clk,
    input wire rst_n,       // Reset không đồng bộ (tích cực mức thấp)
    input wire up_down,     // 1: Đếm tăng (Up), 0: Đếm giảm (Down)
    output reg [7:0] count  // Đầu ra bộ đếm 8-bit
);

    // Mạch tuần tự: kích hoạt ở sườn lên của clock hoặc sườn xuống của reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= 8'b0000_0000; // Khi rst_n = 0, xóa bộ đếm về 0
        end else begin
            if (up_down)
                count <= count + 1'b1; // Đếm tăng
            else
                count <= count - 1'b1; // Đếm giảm
        end
    end

endmodule