// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Button Debouncer FSM
// ============================================================================
module my_debouncer (
    input  wire sys_clk,
    input  wire sys_rst,
    input  wire sw_in,            
    output reg  db_out         
);
    
    localparam [2:0]
        ST_ZERO    = 3'b000,
        ST_W1_1    = 3'b001,
        ST_W1_2    = 3'b010,
        ST_W1_3    = 3'b011,
        ST_ONE     = 3'b100,
        ST_W0_1    = 3'b101,
        ST_W0_2    = 3'b110,
        ST_W0_3    = 3'b111;

    reg [2:0] curr_state, next_state;
    reg [10:0] t_counter;
    wire max_tick;
    
    always @(posedge sys_clk or posedge sys_rst) begin
        if (sys_rst) begin
            curr_state <= ST_ZERO;
            t_counter <= 0;
        end else begin
            curr_state <= next_state;
            if (t_counter >= 9) begin
                t_counter <= 0;
            end else begin
                t_counter <= t_counter + 1;
            end
        end
    end

    assign max_tick = (t_counter == 9);

    always @(*) begin
        next_state = curr_state; 
        case (curr_state)
            ST_ZERO: begin
                db_out = 1'b0;
                if (sw_in) next_state = ST_W1_1;
            end
            ST_W1_1: begin
                db_out = 1'b0;
                if (!sw_in) next_state = ST_ZERO;
                else if (max_tick) next_state = ST_W1_2;
            end
            ST_W1_2: begin
                db_out = 1'b0;
                if (!sw_in) next_state = ST_ZERO;
                else if (max_tick) next_state = ST_W1_3;
            end
            ST_W1_3: begin
                db_out = 1'b0;
                if (!sw_in) next_state = ST_ZERO;
                else if (max_tick) next_state = ST_ONE;
            end
            ST_ONE: begin
                db_out = 1'b1;
                if (!sw_in) next_state = ST_W0_1;
            end
            ST_W0_1: begin
                db_out = 1'b1;
                if (sw_in) next_state = ST_ONE;
                else if (max_tick) next_state = ST_W0_2;
            end
            ST_W0_2: begin
                db_out = 1'b1;
                if (sw_in) next_state = ST_ONE;
                else if (max_tick) next_state = ST_W0_3;
            end
            ST_W0_3: begin
                db_out = 1'b1;
                if (sw_in) next_state = ST_ONE;
                else if (max_tick) next_state = ST_ZERO;
            end
            default: next_state = ST_ZERO;
        endcase
    end
endmodule
