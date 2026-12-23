`timescale 1ns/1ns
module tb_fifo_sync();

    // Testbench parameters
    parameter FIFO_DEPTH = 8;
    parameter DATA_WIDTH = 32;

    // Testbench signals
    reg clk = 0;
    reg rst_n;
    reg cs;
    reg wr_en;
    reg rd_en;
    reg [DATA_WIDTH-1:0] data_in;
    wire [DATA_WIDTH-1:0] data_out;
    wire empty;
    wire full;

    integer i;

    // Instantiate the DUT
    fifo_sync #(
        .FIFO_DEPTH(FIFO_DEPTH),
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk      (clk),
        .rst_n    (rst_n),
        .cs       (cs),
        .wr_en    (wr_en),
        .rd_en    (rd_en),
        .data_in  (data_in),
        .data_out (data_out),
        .empty    (empty),
        .full     (full)
    );

    // Create the clock signal
    always #5 clk = ~clk;

    // Drive inputs on the falling edge so they are stable
    // before the DUT samples them on the next rising edge.
    task write_data(input [DATA_WIDTH-1:0] d_in);
        begin
            @(negedge clk);
            cs = 1;
            wr_en = 1;
            rd_en = 0;
            data_in = d_in;

            // The DUT performs the write at the next rising edge.
            @(posedge clk);
            #1;
            $display("%0t write_data: data_in = %0d", $time, d_in);
            $display("%0t Full = %0b, Empty = %0b", $time, full, empty);
            $display("\t---------------------------");

            @(negedge clk);
            wr_en = 0;
            cs = 0;
        end
    endtask

    task read_data;
        begin
            @(negedge clk);
            cs = 1;
            wr_en = 0;
            rd_en = 1;

            // The DUT updates data_out after this rising edge.
            @(posedge clk);
            #1; // Allow nonblocking assignments in the DUT to update.
            $display("%0t read_data: data_out = %0d", $time, data_out);
            $display("%0t Full = %0b, Empty = %0b", $time, full, empty);
            $display("\t---------------------------");

            @(negedge clk);
            rd_en = 0;
            cs = 0;
        end
    endtask

    // Apply reset and run stimulus scenarios.
    initial begin
        rst_n = 0;
        cs = 0;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        // Keep reset active across clock edges, then release it
        // away from the active rising edge.
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1;

        $display("\nSCENARIO 1: Basic write and read");
        write_data(10);
        write_data(55);
        read_data();
        read_data();

        $display("\nSCENARIO 2: Repeated write/read");
        for (i = 0; i < FIFO_DEPTH; i = i + 1) begin
            write_data(2**i);
            read_data();
        end

        $display("\nSCENARIO 3: FIFO capacity");
        for (i = 0; i <= FIFO_DEPTH; i = i + 1) begin
            write_data(2**i);
        end

        for (i = 0; i < FIFO_DEPTH; i = i + 1) begin
            read_data();
        end

        #10;
        $finish;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_fifo_sync);
    end

endmodule
