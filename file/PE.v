`timescale 1ns / 1ps

module PE #(
    parameter DATA_WIDTH = 32,
    parameter FRACTIONAL = 25,
    parameter W_BUFF = 16
)(
    input wire clk,
    input wire rst_n,
    input wire EN,
    input wire set_to_zero_psum,
    input wire [0:W_BUFF*DATA_WIDTH-1] pixel,
    input wire [DATA_WIDTH-1:0] weight,
    output wire [0:W_BUFF*DATA_WIDTH-1] out_PE
);
    genvar i;
    generate
        for (i = 0; i < W_BUFF; i = i + 1) begin : PU_generate
            PU #(
                .DATA_WIDTH(DATA_WIDTH),
                .FRACTIONAL(FRACTIONAL)
            ) PU_instance (
                .clk(clk),
                .rst_n(rst_n),
                .pixel(pixel[i*DATA_WIDTH +: DATA_WIDTH]),
                .weight(weight),
                .set_to_zero_psum(set_to_zero_psum),
                .out_PU(out_PE[i*DATA_WIDTH +: DATA_WIDTH]),
                .EN(EN)
            );
        end
    endgenerate

endmodule