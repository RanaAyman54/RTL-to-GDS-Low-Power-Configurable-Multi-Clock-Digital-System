module FIFO_WR #(
    parameter ADDR_WIDTH = 3,
    localparam PTR_WIDTH = ADDR_WIDTH + 1
) (
    input W_CLK,
    input W_RST,
    input W_INC,
    input [PTR_WIDTH-1:0] wq2_rptr,
    output FULL,
    output  [ADDR_WIDTH-1:0] w_addr,
    output reg [PTR_WIDTH-1:0] gray_wptr
);
reg [PTR_WIDTH-1:0] w_ptr;
wire [PTR_WIDTH-1:0] comb_gray_wptr;

always@(posedge W_CLK or negedge W_RST) begin
    if(!W_RST)begin
        //w_addr <= 0;
        w_ptr <= 0;
    end
    else begin
        if(W_INC && !FULL)begin
            //w_addr <= w_addr + 1;
            w_ptr <= w_ptr + 1 ;            
        end
    end
end

assign w_addr = w_ptr[PTR_WIDTH-2:0];

binary_gray_conv #(.WIDTH(PTR_WIDTH)) wr_conv (
    .binary(w_ptr),
    .gray(comb_gray_wptr)
);

assign FULL = comb_gray_wptr[PTR_WIDTH-1] != wq2_rptr[PTR_WIDTH-1] && comb_gray_wptr[PTR_WIDTH-2] != wq2_rptr[PTR_WIDTH-2] && comb_gray_wptr[PTR_WIDTH-3:0] == wq2_rptr[PTR_WIDTH-3:0];
 
// registered to avoid glitch
always @(posedge W_CLK or negedge W_RST) begin
    if(!W_RST)begin
        gray_wptr <= 0;
    end
    else begin
         gray_wptr <= comb_gray_wptr;
    end
end
endmodule