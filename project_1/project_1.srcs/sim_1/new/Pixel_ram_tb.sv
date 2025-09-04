`timescale 1ns / 1ps

module Pixel_ram_tb;

    // Parameters
    localparam SIZE_MAX   = 128;   // gi?m xu?ng cho d? test
    localparam W_BUFF     = 8;    // chi?u r?ng block
    localparam D_BUFF     = 4;    // s? depth block
    localparam DATA_WIDTH = 16;    // chi?u r?ng d? li?u

    // Inputs
    reg clk;
    reg EN;
    reg read_en;
    reg write_en;
    reg [DATA_WIDTH-1:0] idx_in;
    reg [DATA_WIDTH-1:0] idx_out;
    reg [DATA_WIDTH-1:0] idx_bank;
    reg [DATA_WIDTH-1:0] offset_row;
    reg [DATA_WIDTH-1:0] data_in;

    // Outputs
    wire [0:D_BUFF*W_BUFF*DATA_WIDTH-1] data_out;

    // DUT
    Pixel_ram #(
        .SIZE_MAX(SIZE_MAX),
        .W_BUFF(W_BUFF),
        .D_BUFF(D_BUFF),
        .DATA_WIDTH(DATA_WIDTH)
    ) uut (
        .clk(clk),
        .EN(EN),
        .read_en(read_en),
        .write_en(write_en),
        .idx_in(idx_in),
        .idx_out(idx_out),
        .idx_bank(idx_bank),
        .offset_row(offset_row),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock
    always #5 clk = ~clk;
    wire [0:DATA_WIDTH*SIZE_MAX-1] RAM;
    assign RAM = uut.RAM;
    integer k;

    initial begin
        $display("=== Pixel_ram Testbench Start ===");
        clk = 0;
        EN = 0;
        read_en = 0;
        write_en = 0;
        idx_in = 0;
        idx_out = 0;
        idx_bank = 0;
        offset_row = 16'd16;
        data_in = 0;

        #10 EN = 1;

        $display("\n--- Writing values ---");
        for (k = 0; k < 128; k = k + 1) begin
            @(posedge clk);
            write_en = 1;
            idx_in   = k;
            data_in  = k;
            $display("Write: idx_in=%0d, data_in=0x%0d", idx_in, data_in);
        end
        @(posedge clk);
        write_en = 0;

        @(posedge clk);
        $display("\n--- Reading block ---");
        read_en = 1;
        idx_out = 2;
        offset_row = 16'd16;   // m?i row cách nhau 16 ô nh?
        idx_bank = 0;
        @(posedge clk);
        $display("Read: data_out = %h", data_out);

         @(posedge clk);
         idx_out = 8;
         idx_bank = 1; // ð?i bank
         @(posedge clk);
         $display("Read: data_out = %h", data_out);

        read_en = 0;

        #50;
        $display("=== Pixel_ram Testbench End ===");
        $finish;
    end

endmodule
