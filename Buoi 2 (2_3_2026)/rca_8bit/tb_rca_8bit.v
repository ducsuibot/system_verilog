module tb_rca_8bit;

    // Khai báo ngõ vào/ra cho module RTL
    reg [7:0] A, B;
    reg Cin;
    wire [7:0] Sum;
    wire Cout;

    // Khai báo biến để chứa dữ liệu Golden Expected
    reg [7:0] exp_Sum;
    reg exp_Cout;

    // Tổng số bit trên 1 dòng của file txt: 8(A) + 8(B) + 1(Cin) + 8(Sum) + 1(Cout) = 26 bits
    reg [25:0] testvectors [0:131071]; 
    reg [25:0] current_tv;

    integer i, errors;

    // Khởi tạo RTL
    rca_8bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        // Nạp file dữ liệu nhị phân vào mảng testvectors
        // Chú ý: Cần đảm bảo file golden_tv.txt nằm cùng thư mục mô phỏng
        $readmemb("/home/hiura/Hiura/Kiem chung va kiem tra vi mach NDM/Buoi 2 (2_3_2026)/rca_8bit/golden_tv.txt", testvectors);
        errors = 0;
        
        $display("Bat dau mo phong 131,072 truong hop...");

        for (i = 0; i < 131072; i = i + 1) begin
            // Lấy 1 test vector (1 dòng) từ mảng
            current_tv = testvectors[i];
            
            // Cắt các bit (slicing) gán vào biến tương ứng
            A        = current_tv[25:18];
            B        = current_tv[17:10];
            Cin      = current_tv[9];
            exp_Sum  = current_tv[8:1];
            exp_Cout = current_tv[0];

            // Trễ 10 đơn vị thời gian để tín hiệu truyền qua các cổng logic
            #10;

            // Kiểm tra: Nếu kết quả RTL khác kết quả Golden Model
            if ({Cout, Sum} !== {exp_Cout, exp_Sum}) begin
                $display("FAIL tai vector %0d | A=%b, B=%b, Cin=%b", i, A, B, Cin);
                $display("   Expected : Sum=%b, Cout=%b", exp_Sum, exp_Cout);
                $display("   RTL Got  : Sum=%b, Cout=%b", Sum, Cout);
                errors = errors + 1;
            end
        end

        // Kết luận cuối cùng
        $display("---------------------------------------");
        if (errors == 0) begin
            $display(">> PASS: Tat ca 131,072 truong hop deu DUNG!");
        end else begin
            $display(">> ERROR: Co %0d loi xay ra trong qua trinh test.", errors);
        end
        $display("---------------------------------------");
        
        $finish;
    end

endmodule