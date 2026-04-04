module traffic_light_top (
    input clk,       // Xung clock 50MHz/100MHz từ chân thạch anh trên FPGA
    input rst_n,     // Nút gạt hoặc nút nhấn Reset
    input car,       // Nút gạt hoặc nút nhấn giả lập Sensor
    output [2:0] light_h, // 3 LED cho đường ưu tiên
    output [2:0] light_n  // 3 LED cho đường nhánh
);

    // Dây kết nối nội bộ
    wire start_h, start_n, start;
    wire Timeout, timeout;
    wire enable_h, enable_n;
    
    // Khai báo dây clock chậm
    wire clk_slow;

    assign start = start_h | start_n;

    // // 1. Khởi tạo khối Chia tần số (Clock Divider)
    // clock_divider #(
    //     .FREQ_IN(50_000_000), // Sửa lại số này nếu board của bạn không phải 50MHz
    //     .FREQ_OUT(1)          // 1Hz = 1 giây mỗi nhịp
    // ) CLK_DIV_BLOCK (
    //     .clk_in(clk),
    //     .rst_n(rst_n),
    //     .clk_out(clk_slow)    // Dây này mang xung chậm 1Hz
    // );

    // 2. Khởi tạo khối Highway (Sử dụng clk_slow)
    highway_fsm HIGHWAY (
        .clk(clk),       // <-- Cấp clock chậm vào đây
        .rst_n(rst_n),
        .car(car),
        .Timeout(Timeout),
        .timeout(timeout),
        .enable_h(enable_h),
        .enable_n(enable_n),
        .start_h(start_h),
        .light_h(light_h)
    );

    // 3. Khởi tạo khối Country Road (Sử dụng clk_slow)
    countryroad_fsm COUNTRY_ROAD (
        .clk(clk),       // <-- Cấp clock chậm vào đây
        .rst_n(rst_n),
        .Timeout(Timeout),
        .timeout(timeout),
        .enable_n(enable_n),
        .enable_h(enable_h),
        .start_n(start_n),
        .light_n(light_n)
    );

    // 4. Khởi tạo khối Timer (Sử dụng clk_slow)
    timer TIMER_BLOCK (
        .clk(clk),       // <-- Cấp clock chậm vào đây
        .rst_n(rst_n),
        .start(start),
        .Timeout(Timeout),
        .timeout(timeout)
    );

endmodule