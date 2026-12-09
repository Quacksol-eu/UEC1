module sseg_mux #(
    parameter logic HOT_BIT = 1'b0
) (
    input  logic [3:0] input0,
    input  logic [3:0] input1,
    input  logic [3:0] input2,
    input  logic [3:0] input3,
    input  logic [3:0] sel,
    output logic [3:0] input_selected
);

    always_comb begin
        input_selected = 4'bxxxx;
        if (HOT_BIT) begin
            case (sel)
                4'b0001: input_selected = input0;
                4'b0010: input_selected = input1;
                4'b0100: input_selected = input2;
                4'b1000: input_selected = input3;
                default: input_selected = 4'bxxxx;
            endcase
        end else begin
            case (sel)
                4'b1110: input_selected = input0;
                4'b1101: input_selected = input1;
                4'b1011: input_selected = input2;
                4'b0111: input_selected = input3;
                default: input_selected = 4'bxxxx;
            endcase
        end
    end

endmodule