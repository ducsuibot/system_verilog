`timescale 1ns/1ps

module tb_highway_fsm;

    // Khai báo ngõ vào (reg)
    reg clk;
    reg rst_n;
    reg car;
    reg Timeout;
    reg timeout;
    reg enable_h;

    // Khai báo ngõ ra (wire)
    wire enable_n;
    wire start_h;
    wire [2:0] light_h;

    // Khởi tạo module cần test
    highway_fsm DUT (
        .clk(clk),
        .rst_n(rst_n),
        .car(car),
        .Timeout(Timeout),
        .timeout(timeout),
        .enable_h(enable_h),
        .enable_n(enable_n),
        .start_h(start_h),
        .light_h(light_h)
    );

    // Tạo clock 10ns
    always #5 clk = ~clk;

    // Kịch bản test
    initial begin
        $dumpfile("wave_highway.vcd");
        $dumpvars(0, tb_highway_fsm);

        // Khởi tạo
        clk = 0; rst_n = 0;
        car = 0; Timeout = 0; timeout = 0; enable_h = 0;

        // Bỏ reset, mạch bắt đầu ở Green (100)
        #15 rst_n = 1;
        #20;

        // 1. Ép chuyển từ Xanh (100) -> Vàng (010)
        // Điều kiện: car = 1 VÀ Timeout = 1
        $display("[%0t] Test 1: Chuyen XANH -> VANG", $time);
        car = 1; Timeout = 1;
        #10; // Giữ 1 nhịp clock
        car = 0; Timeout = 0; // Trả về 0
        
        #30; // Chờ ở đèn vàng một lúc

        // 2. Ép chuyển từ Vàng (010) -> Đỏ (001)
        // Điều kiện: timeout = 1
        $display("[%0t] Test 2: Chuyen VANG -> DO", $time);
        timeout = 1;
        #10;
        timeout = 0;

        #30; // Chờ ở đèn đỏ một lúc

        // 3. Ép chuyển từ Đỏ (001) -> Xanh (100)
        // Điều kiện: enable_h = 1
        $display("[%0t] Test 3: Chuyen DO -> XANH", $time);
        enable_h = 1;
        #10;
        enable_h = 0;

        #30;
        $finish;
    end

    // Theo dõi kết quả
    initial begin
        $monitor("Time=%0t | rst=%b | car=%b, T=%b, t=%b, en_h=%b || light_h=%b (Out: en_n=%b, start_h=%b)", 
                 $time, rst_n, car, Timeout, timeout, enable_h, light_h, enable_n, start_h);
    end

endmodule