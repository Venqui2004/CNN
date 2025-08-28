`timescale 1ns / 1ps

module tb_PU();
paramater DATA_WIDTH = 8;
paramater FRACTIONAL = 0;
reg clk;
reg rst_n;
reg select;
reg [DATA_WIDTH-1:0] pixel;
reg [DATA_WIDTH-1:0] weight;
reg [DATA_WIDTH-1:0] psum;
wire [DATA_WIDTH-1:0] out_PU;

PU #(DATA_WIDTH,FRACTIONAL) tb_PU(.*);

initial
begin 
    clk = 0;
    forever #10 clk = ~ clk;
end

endmodule
