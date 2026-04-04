`timescale 1ns / 1ps

module tb_timer();

    // Khai báo các tham số (có thể thay đổi để test các trường hợp khác)
    parameter T_LONG_MAX = 10;
    parameter T_SHORT_MAX = 3;

    // Khai báo các tín hiệu kết nối với module (DUT)
    reg clk;
    reg rst_n;
    reg start;
    wire Timeout; // Dành cho T_LONG_MAX
    wire timeout; // Dành cho T_SHORT_MAX

    // Khởi tạo module timer (Device Under Test)
    timer #(
        .T_LONG_MAX(T_LONG_MAX),
        .T_SHORT_MAX(T_SHORT_MAX)
    ) uut (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .Timeout(Timeout),
        .timeout(timeout)
    );

    // Tạo xung clock (Chu kỳ 10ns -> Tần số 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end

    // Tạo kịch bản test (Stimulus)
    initial begin
        // 1. Khởi tạo giá trị ban đầu
        rst_n = 0;
        start = 0;

        // 2. Kích hoạt reset (mức thấp)
        #15;
        rst_n = 1; // Nhả reset để mạch hoạt động
        
        // 3. Cấp xung start để bắt đầu timer
        #10;
        start = 1;
        #10;
        start = 0; // Kéo start xuống 0 để timer bắt đầu đếm lên

        // 4. Chờ để quan sát các cờ timeout bật lên
        // - timeout (ngắn) sẽ lên 1 sau 3 chu kỳ
        // - Timeout (dài) sẽ lên 1 sau 10 chu kỳ
        #150; // Chờ 15 chu kỳ clock (15 * 10ns)

        // 5. Test trường hợp reset lại timer bằng tín hiệu start khi đang đếm/đã đếm xong
        start = 1;
        #10;
        start = 0;

        // Chờ để quan sát lại quá trình đếm
        #150;

        // 6. Kết thúc mô phỏng
        $display("Hoàn thành mô phỏng!");
        $finish;
    end

    // Khối này dùng để xuất file dữ liệu sóng (waveform) ra định dạng VCD
    initial begin
        $dumpfile("tb_timer.vcd");
        $dumpvars(0, tb_timer);
    end

endmodule