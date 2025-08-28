`timescale 1ns / 1ps
    
module Pixel_ram #(SIZE_MAX = 5096, W_BUFF = 16, D_BUFF = 4, DATA_WIDTH = 16)(
input wire clk,
input wire EN,
input wire read_en,
input wire write_en,
input wire [DATA_WIDTH-1:0] idx_in,
input wire [DATA_WIDTH-1:0] idx_out,
input wire [DATA_WIDTH-1:0] idx_bank,
input wire [DATA_WIDTH-1:0] offset_row,
input wire [DATA_WIDTH-1:0] data_in,
output reg [0:D_BUFF*W_BUFF*DATA_WIDTH-1] data_out //[D_BUFF][W_BUFF]
    );
    
    
reg [0:DATA_WIDTH*SIZE_MAX-1] RAM;
integer i,j;

always @(posedge clk)
begin
    if (EN)
    begin
        if (write_en)
        begin
            RAM[idx_in*DATA_WIDTH +: DATA_WIDTH] <= data_in;
        end
        if (read_en)
        begin
            for (i=0;i<D_BUFF;i=i+1)
            begin
                data_out[(i*W_BUFF*DATA_WIDTH) +: W_BUFF*DATA_WIDTH] <= RAM[(idx_out + i*offset_row + idx_bank*offset_row*D_BUFF)*DATA_WIDTH +: W_BUFF*DATA_WIDTH];
            end
        end
    end
end

endmodule
