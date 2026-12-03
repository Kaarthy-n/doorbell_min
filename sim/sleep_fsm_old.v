module sleep_fsm_old #(
    parameter IDLE_BITS = 24
) (
    input  wire clk,
    input  wire rst_n,
    input  wire activity,
    output reg  sleep_out
);

    localparam AWAKE = 1'b0;
    localparam SLEEP = 1'b1;

    reg state;
    reg [IDLE_BITS-1:0] idle_cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= AWAKE;
            idle_cnt  <= {IDLE_BITS{1'b0}};
            sleep_out <= 1'b0;
        end else begin
            case (state)
                AWAKE: begin
                    if (activity) begin
                        idle_cnt <= {IDLE_BITS{1'b0}};
                    end else if (idle_cnt == {IDLE_BITS{1'b1}}) begin
                        state     <= SLEEP;
                        sleep_out <= 1'b1;
                    end else begin
                        idle_cnt <= idle_cnt + 1'b1;
                    end
                end

                SLEEP: begin
                    if (activity) begin
                        state     <= AWAKE;
                        sleep_out <= 1'b0;
                        idle_cnt  <= {IDLE_BITS{1'b0}};
                    end
                    // else: remain in SLEEP, sleep_out stays 1
                end
            endcase
        end
    end

endmodule