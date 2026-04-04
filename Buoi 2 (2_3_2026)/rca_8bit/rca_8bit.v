// Module Full Adder 1-bit cơ sở
module full_adder (
    input wire A,
    input wire B,
    input wire Cin,
    output wire Sum,
    output wire Cout
);
    assign {Cout, Sum} = A + B + Cin;
endmodule

// Module Ripple Carry Adder 8-bit
module rca_8bit (
    input wire [7:0] A,
    input wire [7:0] B,
    input wire Cin,
    output wire [7:0] Sum,
    output wire Cout
);
    // Khai báo mảng wire để lưu các bit carry truyền giữa các khối Full Adder
    wire [8:0] carry;
    
    assign carry[0] = Cin;
    assign Cout = carry[8];

    // Dùng generate block để tạo ra 8 bộ full_adder nối tiếp nhau
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_fa
            full_adder fa (
                .A(A[i]),
                .B(B[i]),
                .Cin(carry[i]),
                .Sum(Sum[i]),
                .Cout(carry[i+1])
            );
        end
    endgenerate

endmodule