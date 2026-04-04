module tb_full_adder;

    // Khai báo biến
    reg A, B, Cin;
    wire Sum, Cout;
    
    // Khai báo biến đếm cho vòng lặp
    integer i;

    // Khởi tạo module full_adder
    full_adder uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $display("Time\t A B Cin | Sum Cout");
        $display("---------------------------");
        $monitor("%0t\t %b %b  %b  |  %b   %b", $time, A, B, Cin, Sum, Cout);

        // Vòng lặp for chạy 8 trường hợp (từ 0 đến 7)
        for (i = 0; i < 8; i = i + 1) begin
            // Lấy 3 bit thấp nhất của 'i' gán lần lượt cho A, B và Cin
            {A, B, Cin} = i[2:0]; 
            
            // Trễ 10 đơn vị thời gian để quan sát kết quả của mỗi vòng lặp
            #10; 
        end

        // Kết thúc mô phỏng
        $finish;
    end

endmodule