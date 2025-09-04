`timescale 1ns / 1ps
    
module Dual_Pixel_ram #(SIZE_MAX = 5096, W_BUFF = 16, D_BUFF = 4, DATA_WIDTH = 16)(
input wire clk,
input wire [0:1] EN,
input wire [0:1] read_en,
input wire [0:1] write_en,
input wire [DATA_WIDTH-1:0] idx_in,
input wire [DATA_WIDTH-1:0] idx_out,
input wire [DATA_WIDTH-1:0] idx_bank,
input wire [DATA_WIDTH-1:0] offset_row,
input wire [DATA_WIDTH-1:0] data_in,
output wire [0:D_BUFF*W_BUFF*DATA_WIDTH-1] data_out //[D_BUFF][W_BUFF]
    );
	    
	    
wire [0:D_BUFF*W_BUFF*DATA_WIDTH-1] data_out0,data_out1;
	
assign data_out = (read_en[0]) ? data_out0 : (read_en[1]) ? data_out1 : 0;
	    
Pixel_ram #(SIZE_MAX, W_BUFF, D_BUFF, DATA_WIDTH) Pixel_ram_instance0 
(
    .clk(clk),
    .EN(EN[0]),
    .read_en(read_en[0]),
    .write_en(write_en[0]),
    .idx_in(idx_in),
    .idx_out(idx_out),
    .idx_bank(idx_bank),
    .offset_row(offset_row),
    .data_in(data_in),
    .data_out(data_out0)
);

Pixel_ram #(SIZE_MAX, W_BUFF, D_BUFF, DATA_WIDTH) Pixel_ram_instance1 
(
    .clk(clk),
    .EN(EN[1]),
    .read_en(read_en[1]),
    .write_en(write_en[1]),
    .idx_in(idx_in),
    .idx_out(idx_out),
    .idx_bank(idx_bank),
    .offset_row(offset_row),
    .data_in(data_in),
    .data_out(data_out1)
);

endmodule