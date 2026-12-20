
module happy_birthday_top #(
    parameter [3:0] MONTH = 4'd7,
    parameter [4:0] DATE  = 5'd10,
    parameter NumDig = 5,
    parameter CLK_FREQ = 10000
)(
    input i_clk,
    input i_rst,
    input i_tx_ena_n,

    output [NumDig*7-1:0] o_hit_count,
    output o_hit_count_valid
);

    wire [9:0] generated_data;
    wire serial_data;
    wire serial_valid;
    wire tx_done;
    wire hit;
    wire [13:0] count_value;

    data_generator u_generator (
        .clk(i_clk),
        .rst(i_rst),
        .tx_done(tx_done),
        .data(generated_data)
    );

    transmitter u_transmitter (
        .clk(i_clk),
        .rst(i_rst),
        .tx_ena_n(i_tx_ena_n),
        .data_in(generated_data),
        .serial_out(serial_data),
        .tx_done(tx_done),
        .serial_valid(serial_valid)
    );

    birthday_detector #(
        .MONTH(MONTH),
        .DATE(DATE)
    ) u_detector (
        .clk(i_clk),
        .rst(i_rst),
        .serial_in(serial_data),
        .serial_valid(serial_valid),
        .hit(hit)
    );

    hit_counter #(
        .CLK_FREQ(CLK_FREQ)
    ) u_counter (
        .clk(i_clk),
        .rst(i_rst),
        .hit(hit),
        .hit_count(count_value),
        .hit_count_valid(o_hit_count_valid)
    );

    seven_segment #(
        .NumDig(NumDig)
    ) u_display (
        .binary_count(count_value),
        .seg_out(o_hit_count)
    );

endmodule
