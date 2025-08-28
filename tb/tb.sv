`timescale 1ns / 1ps

module tb();

parameter DATA_WIDTH = 16, FRACTIONAL = 11, D_BUFF = 4, W_BUFF = 16;
reg clk;
reg rst_n;
reg EN;
reg set_to_zero_psum;
reg  [0:D_BUFF-1][0:W_BUFF-1][DATA_WIDTH-1:0] pixel;
reg  [0:D_BUFF-1][DATA_WIDTH-1:0] weight;
wire [0:D_BUFF-1][0:W_BUFF-1][DATA_WIDTH-1:0] out_PE_array;

PE_array #(DATA_WIDTH,FRACTIONAL,D_BUFF,W_BUFF) tb_PE_array (.*);

//reg  [0:W_BUFF-1][DATA_WIDTH-1:0] pixel_PE;
//reg  [DATA_WIDTH-1:0] weight_PE;
//wire [0:W_BUFF-1][DATA_WIDTH-1:0] out_PE;

//reg  [DATA_WIDTH-1:0] pixel_PU;
//reg  [DATA_WIDTH-1:0] weight_PU;
//wire [DATA_WIDTH-1:0] out_PU;
//wire  [DATA_WIDTH-1:0] psum_PU;

//assign pixel_PE = tb_PE_array.PE_generate[0].PE_instance.pixel;
//assign weight_PE = tb_PE_array.PE_generate[0].PE_instance.weight;
//assign out_PE = tb_PE_array.PE_generate[0].PE_instance.out_PE;

//assign pixel_PU = tb_PE_array.PE_generate[0].PE_instance.PU_generate[1].PU_instance.pixel;
//assign weight_PU = tb_PE_array.PE_generate[0].PE_instance.PU_generate[1].PU_instance.weight;
//assign out_PU = tb_PE_array.PE_generate[0].PE_instance.PU_generate[1].PU_instance.out_PU;
//assign psum_PU = tb_PE_array.PE_generate[0].PE_instance.PU_generate[1].PU_instance.psum_reg;

initial
begin
    clk = 0;
    rst_n = 0;
    EN = 0;
    set_to_zero_psum = 0;
    forever #10 clk = ~clk;
end

reg [0:100][0:100][DATA_WIDTH-1:0] pixel_RAM;
reg [0:100][DATA_WIDTH-1:0] weight_RAM;

int file_weight,file_pixel; 
initial begin
    file_weight = $fopen("E:/Workspace/Project2/RTL/data test/weight_RAM.txt","r");
    file_pixel =  $fopen("E:/Workspace/Project2/RTL/data test/pixel_RAM.txt","r");
end

int cnt = 0;

initial 
begin
    #100;
    @(posedge clk);
    rst_n = 1;
    @(posedge clk);
    EN = 1;
    for (int k=0;k<5;k++)
    begin
        @(posedge clk);
        if (k==0) set_to_zero_psum = 1;
        else set_to_zero_psum = 0;
        
        for (int j=0;j<4;j++)        
        for (int i=0;i<16;i++)
            $fscanf(file_pixel,"%b",pixel[j][i]);
        
        for (int i=0;i<4;i++)
            $fscanf(file_weight,"%b",weight[i]);
        
    end

end

endmodule
