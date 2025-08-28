`timescale 1ns / 1ps


module PU #(DATA_WIDTH = 32, FRACTIONAL = 25)(
input wire clk,
input wire rst_n,
input wire EN,
input wire set_to_zero_psum,
input wire [DATA_WIDTH-1:0] pixel,
input wire [DATA_WIDTH-1:0] weight,
output reg [DATA_WIDTH-1:0] out_PU
    );
//internal vars
reg [DATA_WIDTH-1:0] psum_reg;
wire [2*DATA_WIDTH-1:0] prod;
assign prod = pixel * weight;

always @(posedge clk or negedge rst_n) begin
    if (~rst_n) 
    begin
        psum_reg <= 0;
        out_PU <= 0;
    end
    else 
    if (EN)
    begin
        out_PU <= (prod >>> FRACTIONAL) + (prod[ FRACTIONAL ] ? 1 : 0) + psum_reg;
        if (~set_to_zero_psum) psum_reg <= (prod >>> FRACTIONAL) + (prod[ FRACTIONAL ] ? 1 : 0) + psum_reg;
        else psum_reg <= 0;
    end
end

endmodule
