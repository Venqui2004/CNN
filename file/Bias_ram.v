`timescale 1ns / 1ps

module Bias_ram #(DATA_WIDTH = 32, NUM_FILTER = 64)
(
    input wire clk,
    input wire rst_n,
    input wire write_en,
    input wire read_en,
    input wire [DATA_WIDTH-1:0] idx_out, 
    input wire [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out,
    output reg full
);

reg [DATA_WIDTH-1:0] ram [0:NUM_FILTER-1];

reg [DATA_WIDTH-1:0] write_ptr;

always @(posedge clk or negedge rst_n) begin
        if (~rst_n) begin
            write_ptr <= 0;
            full <= 0;
        end else if (write_en) begin
            ram[write_ptr % NUM_FILTER] <= data_in;
            write_ptr <= (write_ptr == NUM_FILTER-1) ? write_ptr : write_ptr + 1;
        end
        else if (write_ptr == NUM_FILTER-1) begin
                full <= 1; 
        end
    end

always @(posedge clk or negedge rst_n) begin 
    if(~rst_n) begin 
        data_out <= 0;
    end
    else if(read_en)begin
            data_out <=  ram[idx_out];
    end
end

endmodule
