
module seven_segment #(
    parameter NumDig = 5
)(
    input [13:0] binary_count,
    output reg [NumDig*7-1:0] seg_out
);

    integer i;
    reg [13:0] temp;
    reg [3:0] digit;

    function [6:0] decode;
        input [3:0] bcd;

        begin
            case (bcd)
                4'd0: decode = 7'b0000001;
                4'd1: decode = 7'b1001111;
                4'd2: decode = 7'b0010010;
                4'd3: decode = 7'b0000110;
                4'd4: decode = 7'b1001100;
                4'd5: decode = 7'b0100100;
                4'd6: decode = 7'b0100000;
                4'd7: decode = 7'b0001111;
                4'd8: decode = 7'b0000000;
                4'd9: decode = 7'b0000100;
                default: decode = 7'b1111111;
            endcase
        end
    endfunction

    always @(*) begin
        temp = binary_count;
        digit = 4'd0;
        seg_out = {NumDig*7{1'b1}};

        for (i = 0; i < NumDig; i = i + 1) begin
            digit = temp % 10;
            seg_out[i*7 +: 7] = decode(digit);
            temp = temp / 10;
        end
    end

endmodule
