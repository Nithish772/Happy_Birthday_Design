
module transmitter (
    input clk,
    input rst,
    input tx_ena_n,
    input [9:0] data_in,

    output serial_out,
    output tx_done,
    output serial_valid
);

    reg [3:0] bit_count;

    assign serial_valid = !tx_ena_n;

    assign serial_out = serial_valid ?
                        data_in[bit_count] : 1'b0;

    assign tx_done = serial_valid &&
                     (bit_count == 4'd9);

    always @(posedge clk) begin
        if (rst)
            bit_count <= 4'd0;
        else if (!tx_ena_n) begin
            if (bit_count == 4'd9)
                bit_count <= 4'd0;
            else
                bit_count <= bit_count + 1'b1;
        end
    end

endmodule
