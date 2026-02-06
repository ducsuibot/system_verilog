module sequence_detector_110101(
    input logic clk,
    input logic rst_n,
    input logic w,  // input state
    output logic z,  //output state
    output logic [2:0] state_out
);
    // Dinh nghia trang thai = enum
    typedef enum logic [2: 0]{
        IDLE = 3'b000,
        S1 = 3'b001,
        S11 = 3'b010,
        S110 = 3'b011,
        S1101 = 3'b100,
        S11010 = 3'b101
    } state;

    state Current_state, Next_state;
    assign state_out = Current_state;
    // update state
    always_ff @(posedge clk or negedge rst_n) begin 
        if(!rst_n)
            Current_state <= IDLE;
        else
            Current_state <= Next_state;
    end

    // Logic of updating states
    always_comb begin 
        //default
        Next_state = Current_state;
        z = 1'b0;

        case(Current_state)
            IDLE: begin 
                if(w) Next_state = S1;
                else Next_state = IDLE;
            end
            S1: begin
                if(w) Next_state = S11;
                else Next_state = IDLE;
            end
            S11: begin
                if(w) Next_state = S11;
                else Next_state = S110;
            end
            S110: begin
                if(w) Next_state = S1101;
                else Next_state = IDLE;
            end
            S1101: begin
                if(w) Next_state = S11;
                else Next_state = S11010;
            end
            S11010: begin 
                if(w) begin
                    Next_state = S1;
                    z = 1'b1;
            end else begin
                Next_state = IDLE;
            end
            end
                default: Next_state = IDLE;
        endcase
    end
endmodule

