module countryroad_fsm (
    input clk,
    input rst_n,
    input Timeout,
    input timeout,
    input enable_n,
    output reg enable_h,
    output reg start_n,
    output wire [2:0] light_n
);

    parameter [2:0] 
        red_n    = 3'b001,
        green_n  = 3'b100,
        yellow_n = 3'b010;

    reg [2:0] CurrentState;
    reg [2:0] NextState;

    assign light_n = CurrentState;

    // Đường nhánh mặc định là Đỏ
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            CurrentState <= red_n;
        else
            CurrentState <= NextState;
    end

    always @(NextState, CurrentState, enable_n, Timeout, timeout) begin
        NextState = CurrentState;
        start_n = 0;
        enable_h = 0;
        
        case (CurrentState)
            red_n: if (enable_n == 1) begin
                NextState = green_n;
                start_n = 1;
            end
            
            green_n: if (Timeout == 1) begin
                NextState = yellow_n;
                start_n = 1;
            end
            
            yellow_n: if (timeout == 1) begin
                NextState = red_n;
                enable_h = 1;
            end
        endcase
    end

endmodule