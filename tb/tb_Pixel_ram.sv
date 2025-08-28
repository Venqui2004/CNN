`timescale 1ns / 1ps

module tb_Pixel_ram();

parameter SIZE_MAX = 320, W_BUFF = 10, D_BUFF = 4, DATA_WIDTH = 16;

reg clk;
reg EN;
reg read_en;
reg write_en;
reg [DATA_WIDTH-1:0] idx_in;
reg [DATA_WIDTH-1:0] idx_out;
reg [DATA_WIDTH-1:0] offset;
reg [DATA_WIDTH-1:0] data_in;
wire [0:D_BUFF-1][0:W_BUFF-1][DATA_WIDTH-1:0] data_out;

Pixel_ram #(SIZE_MAX,W_BUFF,D_BUFF,DATA_WIDTH) tb_Pixel_ram (.*);
wire [0:SIZE_MAX-1][DATA_WIDTH-1:0] RAM;

assign RAM = tb_Pixel_ram.RAM;

initial
begin
    clk = 0;
    forever #10 clk = ~clk;
    EN = 0;
    read_en = 0;
    write_en = 0;
end    

int file_pixel; 
initial begin
    file_pixel =  $fopen("E:/Workspace/Project2/RTL/data test/pixel_RAM.txt","r");
end


initial 
begin
    #100;
    @(posedge clk);
    EN = 1;
    for (int i=0;i<SIZE_MAX;i++)
    begin
        @(posedge clk);
        write_en = 1;
        idx_in = i;
        $fscanf(file_pixel,"%b",data_in);
    end
    @(posedge clk);
    offset = 16;
    for (int i=0;i<17;i++)
    begin
        for (int j=0;j<7;j++)
        begin
            @(posedge clk);
            read_en = 1;
            idx_out = j+i*offset;
        end
    end
    $finish;
end

endmodule
