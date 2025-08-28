`timescale 1ns / 1ps

module PE_array #(
    parameter DATA_WIDTH = 16,
    parameter FRACTIONAL = 11,
    parameter D_BUFF = 4,
    parameter W_BUFF = 16
)(
    input  wire clk,
    input  wire rst_n,
    input  wire EN,
    input  wire set_to_zero_psum,
    input  wire [0:D_BUFF*W_BUFF*DATA_WIDTH-1] pixel,
    input  wire [0:D_BUFF*DATA_WIDTH-1] weight,
    output wire [0:D_BUFF*W_BUFF*DATA_WIDTH-1] out_PE_array
);

    genvar i;
    generate
        for (i = 0; i < D_BUFF; i = i + 1) begin : PE_generate
            PE #(
                .DATA_WIDTH(DATA_WIDTH),
                .FRACTIONAL(FRACTIONAL),
                .W_BUFF(W_BUFF)
            ) PE_instance (
                .clk(clk),
                .rst_n(rst_n),
                .pixel(pixel[i*W_BUFF*DATA_WIDTH +: W_BUFF*DATA_WIDTH]),
                .weight(weight[i*DATA_WIDTH +: DATA_WIDTH]),
                .out_PE(out_PE_array[i*W_BUFF*DATA_WIDTH +: W_BUFF*DATA_WIDTH]),
                .EN(EN),
                .set_to_zero_psum(set_to_zero_psum)
            );
        end
    endgenerate

endmodule
