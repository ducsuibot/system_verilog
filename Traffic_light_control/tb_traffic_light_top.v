`timescale 1ns/1ps

module tb_traffic_light_top;

    // 1. Khai báo các tín hiệu tương tác với mạch
    reg clk;
    reg rst_n;
    reg car;
    
    wire [2:0] light_h;
    wire [2:0] light_n;

    // 2. Khởi tạo module Tổng (Device Under Test)
    traffic_light_top DUT (
        .clk(clk),
        .rst_n(rst_n),
        .car(car),
        .light_h(light_h),
        .light_n(light_n)
    );

    // 3. Tạo xung clock (Chu kỳ 10ns -> Tần số 100MHz mô phỏng)
    always #5 clk = ~clk;

    // 4. Kịch bản mô phỏng (Stimulus)
    initial begin
        // Phục vụ việc xuất file Waveform (dành cho ModelSim, GTKWave)
        $dumpfile("wave_traffic_light.vcd");
        $dumpvars(0, tb_traffic_light_top);

        // --- BƯỚC 1: Khởi tạo và Reset hệ thống ---
        clk = 0;
        rst_n = 0; // Nhấn giữ nút Reset
        car = 0;   // Không có xe ở đường nhánh
        
        #20 rst_n = 1; // Nhả nút Reset sau 20ns
        
        // Chờ một khoảng thời gian để xem hệ thống duy trì ở trạng thái mặc định
        // (Cao tốc XANH, Đường nhánh ĐỎ)
        #150; 

        // --- BƯỚC 2: Có xe xuất hiện ở đường nhánh ---
        $display("--> Thoi diem: %0t ns | Co o to xuat hien o duong nhanh!", $time);
        car = 1;

        // --- BƯỚC 3: Chờ hệ thống tự động chuyển đổi qua các chu kỳ ---
        // Lưu ý: Thời gian chờ ở đây phụ thuộc vào thông số T_LONG_MAX và T_SHORT_MAX 
        // trong module timer của bạn. Nếu bạn đặt T = 10, t = 3 thì 500ns là dư sức 
        // để mạch chạy hết 1 vòng (Cao tốc Vàng -> Đỏ, Nhánh Xanh -> Vàng -> Đỏ).
        #500; 

        // --- BƯỚC 4: Xe ở đường nhánh đã đi qua hết ---
        $display("--> Thoi diem: %0t ns | O to duong nhanh da di qua het!", $time);
        car = 0;

        // Chờ thêm một lúc để thấy Cao tốc tiếp tục giữ màu Xanh
        #200;

        // Kết thúc mô phỏng
        $finish;
    end

    // 5. In kết quả ra màn hình Console để dễ theo dõi (Giả sử quy ước [2]=Đỏ, [1]=Vàng, [0]=Xanh)
    initial begin
        $monitor("Time=%0t ns | rst_n=%b | car=%b || CaoToc=%b | Nhanh=%b", 
                 $time, rst_n, car, light_h, light_n);
    end

endmodule