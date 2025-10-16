module ASYNC_FIFO #(
    parameter DATA_WIDTH = 8 ,
    parameter FIFO_DEPTH = 4 ,
    parameter NUM_STAGES = 2 ,
    localparam ADDR_WIDTH = $clog2(FIFO_DEPTH) ,
    localparam PTR_WIDTH = ADDR_WIDTH + 1
) (
    input W_CLK ,
    input W_RST ,
    input W_INC ,
    input R_CLK ,
    input R_RST ,
    input R_INC ,
    input [DATA_WIDTH-1:0] WR_DATA ,
    output EMPTY ,
    output FULL ,
    output [DATA_WIDTH-1:0] RD_DATA 
);

wire [ADDR_WIDTH-1:0] w_addr , r_addr;
wire [PTR_WIDTH-1:0] gray_wptr, gray_rptr;
wire [PTR_WIDTH-1:0] wq2_rptr, rq2_wptr;

FIFO_MEM_CNTRL #(.FIFO_DEPTH(FIFO_DEPTH),.DATA_WIDTH(DATA_WIDTH)) mem (
    .W_CLK(W_CLK),
    .W_RST(W_RST),
    .W_INC(W_INC),
    .FULL(FULL),
    .W_DATA(WR_DATA),
    .w_addr(w_addr),
    .r_addr (r_addr),
    .R_DATA(RD_DATA)
);

FIFO_RD #(.ADDR_WIDTH(ADDR_WIDTH)) read (
    .R_CLK(R_CLK),
    .R_RST(R_RST),
    .R_INC(R_INC),
    .rq2_wptr(rq2_wptr),
    .EMPTY(EMPTY),
    .r_addr(r_addr),
    .gray_rptr(gray_rptr)
);

FIFO_WR #(.ADDR_WIDTH(ADDR_WIDTH)) write (
    .W_CLK(W_CLK),
    .W_RST(W_RST),
    .W_INC(W_INC),
    .wq2_rptr(wq2_rptr),
    .FULL(FULL),
    .w_addr(w_addr),
    .gray_wptr(gray_wptr)
);

FIFO_DATA_SYNC #(.NUM_STAGES(NUM_STAGES),.BUS_WIDTH(PTR_WIDTH)) sync_read (
    .CLK(R_CLK),
    .RST(R_RST),
    .unsync_bus(gray_wptr),
    .sync_bus(rq2_wptr)
);

FIFO_DATA_SYNC #(.NUM_STAGES(NUM_STAGES),.BUS_WIDTH(PTR_WIDTH)) sync_write (
    .CLK(W_CLK),
    .RST(W_RST),
    .unsync_bus(gray_rptr),
    .sync_bus(wq2_rptr)
);
    
endmodule