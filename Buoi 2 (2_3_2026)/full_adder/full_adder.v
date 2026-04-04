module full_adder (
    input wire A,
    input wire B,
    input wire Cin,
    output wire Sum,
    output wire Cout
);

    // Tính toán đầu ra Sum (Phép XOR 3 ngõ vào)
    assign Sum = A ^ B ^ Cin;
    
    // Tính toán đầu ra Cout (Phép tính số dư)
    assign Cout = (A & B) | (Cin & (A ^ B));
    
    // Lưu ý: Bạn cũng có thể viết rút gọn thay cho 2 dòng trên bằng cú pháp sau:
    // assign {Cout, Sum} = A + B + Cin;

endmodule