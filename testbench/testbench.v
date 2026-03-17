`timescale 1ns/1ps

module fifo_tb;

    parameter DATA_WIDTH = 8;
    parameter DEPTH = 8;

    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [DATA_WIDTH-1:0] data_in;

    wire [DATA_WIDTH-1:0] data_out;
    wire full;
    wire empty;

    // Instantiate FIFO
    fifo #(DATA_WIDTH, DEPTH) uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Debug monitor (VERY IMPORTANT)
    initial begin
        $monitor("Time=%0t | wr_en=%b rd_en=%b | data_in=%h data_out=%h | full=%b empty=%b",
                  $time, wr_en, rd_en, data_in, data_out, full, empty);
    end

    initial begin
        // Initial values
        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        // Reset
        #10 rst = 0;

        // ----------------------------
        // TEST 1: NORMAL WRITE
        // ----------------------------
        $display("\n--- TEST 1: WRITE ---");
        repeat (4) begin
            @(posedge clk);
            wr_en = 1;
            data_in = data_in + 1;
        end

        @(posedge clk);
        wr_en = 0;

        // ----------------------------
        // TEST 2: NORMAL READ
        // ----------------------------
        $display("\n--- TEST 2: READ ---");
        repeat (4) begin
            @(posedge clk);
            rd_en = 1;
        end

        @(posedge clk);
        rd_en = 0;

        // ----------------------------
        // TEST 3: FILL FIFO (FULL)
        // ----------------------------
        $display("\n--- TEST 3: FILL FIFO ---");
        repeat (DEPTH) begin
            @(posedge clk);
            wr_en = 1;
            data_in = data_in + 1;
        end

        @(posedge clk);
        wr_en = 0;

        // ----------------------------
        // TEST 4: WRITE WHEN FULL
        // ----------------------------
        $display("\n--- TEST 4: WRITE WHEN FULL ---");
        @(posedge clk);
        wr_en = 1;
        data_in = 8'hAA;

        @(posedge clk);
        wr_en = 0;

        // ----------------------------
        // TEST 5: EMPTY FIFO
        // ----------------------------
        $display("\n--- TEST 5: EMPTY FIFO ---");
        repeat (DEPTH) begin
            @(posedge clk);
            rd_en = 1;
        end

        @(posedge clk);
        rd_en = 0;

        // ----------------------------
        // TEST 6: READ WHEN EMPTY
        // ----------------------------
        $display("\n--- TEST 6: READ WHEN EMPTY ---");
        @(posedge clk);
        rd_en = 1;

        @(posedge clk);
        rd_en = 0;

        // ----------------------------
        // TEST 7: SIMULTANEOUS READ + WRITE
        // ----------------------------
        $display("\n--- TEST 7: SIMULTANEOUS ---");
        repeat (5) begin
            @(posedge clk);
            wr_en = 1;
            rd_en = 1;
            data_in = data_in + 1;
        end

        @(posedge clk);
        wr_en = 0;
        rd_en = 0;

        #20;
        $finish;
    end

endmodule