
module birthday_detector #(
    parameter [3:0] MONTH = 4'd7,
    parameter [4:0] DATE  = 5'd10
)(
    input clk,
    input rst,
    input serial_in,
    input serial_valid,

    output hit
);

    localparam [8:0] PATTERN = {MONTH, DATE};

    reg [8:0] shift_reg;
    reg [3:0] received_bits;

    wire [8:0] next_shift;

    assign next_shift = {serial_in, shift_reg[8:1]};

    assign hit = serial_valid &&
                 (received_bits >= 4'd8) &&
                 (next_shift == PATTERN);

    always @(posedge clk) begin
        if (rst) begin
            shift_reg <= 9'd0;
            received_bits <= 4'd0;
        end
        else if (serial_valid) begin
            shift_reg <= next_shift;

            if (received_bits < 4'd9)
                received_bits <= received_bits + 1'b1;
        end
    end

endmodule
