module traffic_controller(
    input clk,
    input rst,

    output reg a_red,
    output reg a_yellow,
    output reg a_green,

    output reg b_red,
    output reg b_yellow,
    output reg b_green
);

    // State encoding
    localparam A_GREEN    = 3'd0;
    localparam A_YELLOW   = 3'd1;
    localparam ALL_RED_AB = 3'd2;
    localparam B_GREEN    = 3'd3;
    localparam B_YELLOW   = 3'd4;
    localparam ALL_RED_BA = 3'd5;

    // Timing parameters (clock cycles)
    parameter GREEN_TIME  = 10;
    parameter YELLOW_TIME = 3;
    parameter RED_TIME    = 2;

    reg [2:0] state;
    reg [31:0] timer;

    // State register and timer
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= A_GREEN;
            timer <= 0;
        end
        else begin
            case (state)

                A_GREEN: begin
                    if (timer == GREEN_TIME - 1) begin
                        timer <= 0;
                        state <= A_YELLOW;
                    end
                    else
                        timer <= timer + 1;
                end

                A_YELLOW: begin
                    if (timer == YELLOW_TIME - 1) begin
                        timer <= 0;
                        state <= ALL_RED_AB;
                    end
                    else
                        timer <= timer + 1;
                end

                ALL_RED_AB: begin
                    if (timer == RED_TIME - 1) begin
                        timer <= 0;
                        state <= B_GREEN;
                    end
                    else
                        timer <= timer + 1;
                end

                B_GREEN: begin
                    if (timer == GREEN_TIME - 1) begin
                        timer <= 0;
                        state <= B_YELLOW;
                    end
                    else
                        timer <= timer + 1;
                end

                B_YELLOW: begin
                    if (timer == YELLOW_TIME - 1) begin
                        timer <= 0;
                        state <= ALL_RED_BA;
                    end
                    else
                        timer <= timer + 1;
                end

                ALL_RED_BA: begin
                    if (timer == RED_TIME - 1) begin
                        timer <= 0;
                        state <= A_GREEN;
                    end
                    else
                        timer <= timer + 1;
                end

                default: begin
                    state <= A_GREEN;
                    timer <= 0;
                end

            endcase
        end
    end

    // Output logic
    always @(*) begin

        // Default: both roads red
        a_red    = 1'b1;
        a_yellow = 1'b0;
        a_green  = 1'b0;

        b_red    = 1'b1;
        b_yellow = 1'b0;
        b_green  = 1'b0;

        case (state)

            A_GREEN: begin
                a_red   = 1'b0;
                a_green = 1'b1;
            end

            A_YELLOW: begin
                a_red    = 1'b0;
                a_yellow = 1'b1;
            end

            B_GREEN: begin
                b_red   = 1'b0;
                b_green = 1'b1;
            end

            B_YELLOW: begin
                b_red    = 1'b0;
                b_yellow = 1'b1;
            end

            default: begin
                // Both roads remain red
            end

        endcase
    end

endmodule
