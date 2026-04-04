`timescale 1ns/1ps

module tb_countryroad_fsm;

    // Khai báo ngõ vào (reg)
    reg clk;
    reg rst_n;
    reg Timeout;
    reg timeout;
    reg enable_n;

    // Khai báo ngõ ra (wire)
    wire enable_h;
    wire start_n;
    wire [2:0] light_n;

    // Khởi tạo module cần test
    countryroad_fsm DUT (
        .clk(clk),
        .rst_n(rst_n),
        .Timeout(Timeout),
        .timeout(timeout),
        .enable_n(enable_n),
        .enable_h(enable_h),
        .start_n(start_n),
        .light_n(light_n)
    );

    // Tạo clock 10ns
    always #5 clk = ~clk;

    // Kịch bản test
    initial begin
        $dumpfile("wave_countryroad.vcd");
        $dumpvars(0, tb_countryroad_fsm);

        // Khởi tạo
        clk = 0; rst_n = 0;
        Timeout = 0; timeout = 0; enable_n = 0;

        // Bỏ reset, mạch bắt đầu ở Red (001)
        #15 rst_n = 1;
        #20;

        // 1. Ép chuyển từ Đỏ (001) -> Xanh (100)
        // Điều kiện: nhận được enable_n = 1 từ cao tốc
        $display("[%0t] Test 1: Chuyen DO -> XANH", $time);
        enable_n = 1;
        #10;
        enable_n = 0;
        
        #30;

        // 2. Ép chuyển từ Xanh (100) -> Vàng (010)
        // Điều kiện: đếm hết thời gian T (Timeout = 1)
        $display("[%0t] Test 2: Chuyen XANH -> VANG", $time);
        Timeout = 1;
        #10;
        Timeout = 0;

        #30;

        // 3. Ép chuyển từ Vàng (010) -> Đỏ (001)
        // Điều kiện: đếm hết thời gian t (timeout = 1)
        $display("[%0t] Test 3: Chuyen VANG -> DO", $time);
        timeout = 1;
        #10;
        timeout = 0;

        #30;
        $finish;
    end

    // Theo dõi kết quả
    initial begin
        $monitor("Time=%0t | rst=%b | en_n=%b, T=%b, t=%b || light_n=%b (Out: en_h=%b, start_n=%b)", 
                 $time, rst_n, enable_n, Timeout, timeout, light_n, enable_h, start_n);
    end

endmodule