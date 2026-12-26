
`timescale 1ns/1ps

module synchronous_fifo_tb;

    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full;
    wire empty;

    // DUT instantiation
    synchronous_fifo uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    // Write task
    task write_data(input [7:0] data);
    begin
        @(negedge clk);
        din = data;
        wr_en = 1;

        @(negedge clk);
        wr_en = 0;
    end
    endtask

    // Read task
    task read_data;
    begin
        @(negedge clk);
        rd_en = 1;

        @(negedge clk);
        $display("Read Data = %h", dout);
        rd_en = 0;
    end
    endtask

    // Simulation
    initial begin

        rst = 1;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        // Reset
        repeat(2) @(negedge clk);
        rst = 0;

        $display("FIFO TEST STARTED");

        // Write four values
        write_data(8'h10);
        write_data(8'h20);
        write_data(8'h30);
        write_data(8'h40);

        // Read four values
        read_data();
        read_data();
        read_data();
        read_data();

        // Fill FIFO completely
        write_data(8'hA1);
        write_data(8'hA2);
        write_data(8'hA3);
        write_data(8'hA4);
        write_data(8'hA5);
        write_data(8'hA6);
        write_data(8'hA7);
        write_data(8'hA8);

        #1;
        $display("FULL FLAG = %b", full);

        // Read all eight values
        repeat(8) read_data();

        #1;
        $display("EMPTY FLAG = %b", empty);

        #20;
        $display("FIFO TEST COMPLETED");

        $finish;
    end

    // Waveform generation
    initial begin
        $dumpfile("fifo.vcd");
        $dumpvars(0, synchronous_fifo_tb);
    end

endmodule
