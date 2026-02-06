module top_module_5s (
    input  logic clk_50m,    // Gắn vào chân Clock 50MHz (PIN_53)
    input  logic rst_n,      // Gắn vào nút Reset (PIN_88)
    input  logic w,          // Gắn vào Switch/Nút nhấn Input (PIN_51)
    output logic z,          // Gắn vào LED báo tìm thấy (PIN_136)
    output logic [2:0] state_out, // Gắn vào 3 LED trạng thái
    output logic led_heartbeat    // (Tùy chọn) Gắn thêm 1 LED để nhìn nhịp 5s
);

    // 1. Khai báo biến cho bộ chia xung
    logic [27:0] counter; // 28 bit để đếm đủ 125 triệu
    logic clk_5s;         // Clock chậm 5 giây

    // 2. Logic chia xung: 50MHz -> 0.2Hz (Chu kỳ 5s)
    always_ff @(posedge clk_50m or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 0;
            clk_5s <= 0;
        end else begin
            // Đếm đến 125,000,000 (tương đương 2.5 giây)
            if (counter == 124_999_999) begin 
                counter <= 0;
                clk_5s <= ~clk_5s; // Đảo trạng thái (0->1 hoặc 1->0)
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // Gán clock chậm ra 1 đèn LED để bạn nhìn thấy nhịp đập của nó
    assign led_heartbeat = clk_5s;

    // 3. Gọi Module Sequence Detector của bạn
    // Quan trọng: Nối .clk() vào clk_5s vừa tạo
    sequence_detector_110101 dut (
        .clk(clk_5s),      // <--- Dùng Clock 5s ở đây
        .rst_n(rst_n),
        .w(w),
        .z(z),
        .state_out(state_out)
    );

endmodule