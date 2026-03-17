module fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 8
)(
    input clk,
    input rst,

    input wr_en,
    input rd_en,

    input  [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out,

    output full,
    output empty
);

    // Memory
    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    // Pointer width
    localparam PTR_WIDTH = $clog2(DEPTH);

    // Pointers
    reg [PTR_WIDTH-1:0] write_ptr;
    reg [PTR_WIDTH-1:0] read_ptr;

    // Count
    reg [PTR_WIDTH:0] count;

    // ----------------------------
    // WRITE LOGIC
    // ----------------------------
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            write_ptr <= 0;
        end 
        else if (wr_en && !full) begin
            mem[write_ptr] <= data_in;
            write_ptr <= write_ptr + 1;
        end
    end

    // ----------------------------
    // READ LOGIC
    // ----------------------------
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            read_ptr <= 0;
            data_out <= 0;
        end 
        else if (rd_en && !empty) begin
            data_out <= mem[read_ptr];
            read_ptr <= read_ptr + 1;
        end
    end

    // ----------------------------
    // COUNT LOGIC
    // ----------------------------
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 0;
        end 
        else begin
            case ({wr_en && !full, rd_en && !empty})
                2'b10: count <= count + 1; // write only
                2'b01: count <= count - 1; // read only
                2'b11: count <= count;     // both
                default: count <= count;
            endcase
        end
    end

    // ----------------------------
    // STATUS FLAGS
    // ----------------------------
    assign full  = (count == DEPTH);
    assign empty = (count == 0);

endmodule