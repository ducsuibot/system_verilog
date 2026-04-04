module clock_divider #(
    parameter FREQ_IN  = 50_000_000, // Tần số xung clock đầu vào từ board (VD: 50MHz)
    parameter FREQ_OUT = 1           // Tần số xung clock mong muốn ở đầu ra (VD: 1Hz)
)(
    input clk_in,      // Xung clock nhanh từ FPGA
    input rst_n,       // Nút nhấn reset
    output reg clk_out // Xung clock chậm cấp cho FSM và Timer
);

    // Tính toán ngưỡng đếm (chia đôi vì clk_out cần đảo trạng thái 2 lần trong 1 chu kỳ)
    localparam MAX_COUNT = FREQ_IN / (2 * FREQ_OUT);
    
    reg [31:0] counter;

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 32'd0;
            clk_out <= 1'b0;
        end 
        else begin
            if (counter >= MAX_COUNT - 1) begin
                counter <= 32'd0;
                clk_out <= ~clk_out; // Đảo trạng thái xung clock
            end 
            else begin
                counter <= counter + 32'd1;
            end
        end
    end

endmodule