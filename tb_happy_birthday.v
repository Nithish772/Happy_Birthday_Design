
`timescale 1ns/1ps

module tb_happy_birthday;

    reg i_clk;
    reg i_rst;
    reg i_tx_ena_n;

    wire [34:0] o_hit_count;
    wire o_hit_count_valid;

    integer expected_hits;
    integer updates;
    integer sample_count;
    reg [8:0] history;

    happy_birthday_top #(
        .MONTH(4'd7),
        .DATE(5'd10),
        .NumDig(5),
        .CLK_FREQ(10000)
    ) dut (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_tx_ena_n(i_tx_ena_n),
        .o_hit_count(o_hit_count),
        .o_hit_count_valid(o_hit_count_valid)
    );

    // 10 kHz clock generation
    initial i_clk = 0;

    always #50000 i_clk = ~i_clk;

    // Independent reference detector
    always @(posedge i_clk) begin
        if (i_rst) begin
            history = 0;
            sample_count = 0;
            expected_hits = 0;
            updates = 0;
        end
        else begin
            if (!i_tx_ena_n) begin
                history = history >> 1;
                history[8] = dut.serial_data;

                sample_count = sample_count + 1;

                if (sample_count >= 9 &&
                    history == 9'b011101010)
                    expected_hits = expected_hits + 1;
            end

            // Wait for nonblocking assignments
            #1;

            if (o_hit_count_valid) begin
                updates = updates + 1;

                if (dut.count_value !== expected_hits)
                    $fatal(1, "Hit count mismatch");

                $display("Interval %0d: Hits = %0d",
                         updates, dut.count_value);

                $display("Seven segment = %b",
                         o_hit_count);

                expected_hits = 0;
            end
        end
    end

    initial begin
        $dumpfile("birthday.vcd");
        $dumpvars(0, tb_happy_birthday);

        i_rst = 1;
        i_tx_ena_n = 1;

        repeat (2) @(negedge i_clk);

        i_rst = 0;
        i_tx_ena_n = 0;

        // Simulate three seconds
        repeat (30000) @(negedge i_clk);

        if (updates != 3)
            $fatal(1, "Display update error");

        $display("ALL TEST CASES PASSED");

        $finish;
    end

endmodule
