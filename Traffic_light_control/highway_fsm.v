module highway_fsm(
    input clk,
    input rst_n,
    input car,
    input Timeout,
    input timeout,
    input enable_h,
    output reg enable_n,
    output reg start_h,
    output [2: 0] light_h
);

    reg [2: 0] state, next_state;
    parameter [2: 0]
        green_h = 3'b100,
        yellow_h = 3'b010,
        red_h = 3'b001;
    
    assign light_h = state;

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            state <= green_h;
        end else begin
            state <= next_state;
        end
    end

    always @(car, Timeout, timeout, enable_h, state) begin
        next_state = state;
        start_h = 0;
        enable_n = 0;
        
        case(state)
            // Đèn đang xanh. Nếu có ô tô ở đường bên kia VÀ đếm hết T (Timeout =1)thì chuyển đèn vàng và phát lệnh đếm giờ.
            green_h: if(car ==1 && Timeout ==1) begin 
                next_state = yellow_h;
                start_h = 1;
            end
            // Đèn đang vàng. Chờ đến khi đếm hết t (timeout =1) thì chuyển đỏ và cho phép bên kia hoạt động enable_n =1.
            yellow_h: if(timeout ==1) begin
                next_state = red_h;
                enable_n = 1;
            end
            // Đèn đang đỏ. Chờ tín hiệu enable_h từ bên kia thì xanh và phát lệnh đếm giờ (start_h)
            red_h: if(enable_h ==1) begin
                next_state = green_h;
                start_h = 1;
            end
        endcase
    end
endmodule