
module data_generator (
    input clk,
    input rst,
    input tx_done,
    output reg [9:0] data
);

    always @(posedge clk) begin
        if (rst)
            data <= 10'd0;
        else if (tx_done)
            data <= data + 1'b1;
    end

endmodule
