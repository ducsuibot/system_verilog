module timer #(
    parameter T_LONG_MAX = 10, 
    parameter T_SHORT_MAX = 3 
)(
    input clk,
    input rst_n,
    input start,
    output reg Timeout, 
    output reg timeout  
);

    reg [15:0] count;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= 16'd0;
            Timeout <= 0;
            timeout <= 0;
        end 
        else if (start) begin
            count <= 16'd0;
            Timeout <= 0;
            timeout <= 0;
        end 
        else begin
            count <= count + 16'd1; 
            
            // Cờ Timeout thời gian T dài
            if (count >= T_LONG_MAX - 1) Timeout <= 1;
            else Timeout <= 0;

            // Cờ timeout thời gian t ngắn
            if (count >= T_SHORT_MAX - 1) timeout <= 1;
            else timeout <= 0;
        end
    end

endmodule