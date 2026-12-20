
module hit_counter #(
    parameter CLK_FREQ = 10000
)(
    input clk,
    input rst,
    input hit,

    output reg [13:0] hit_count,
    output reg hit_count_valid
);

    reg [13:0] timer;
    reg [13:0] count;

    always @(posedge clk) begin
        if (rst) begin
            timer <= 14'd0;
            count <= 14'd0;
            hit_count <= 14'd0;
            hit_count_valid <= 1'b0;
        end
        else begin
            hit_count_valid <= 1'b0;

            if (timer == CLK_FREQ - 1) begin
                timer <= 14'd0;

                // Include a hit on the final clock
                hit_count <= count + hit;

                count <= 14'd0;
                hit_count_valid <= 1'b1;
            end
            else begin
                timer <= timer + 1'b1;

                if (hit)
                    count <= count + 1'b1;
            end
        end
    end

endmodule
