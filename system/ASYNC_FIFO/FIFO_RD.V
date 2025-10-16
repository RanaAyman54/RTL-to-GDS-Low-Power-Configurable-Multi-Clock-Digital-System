module FIFO_RD #(
    parameter ADDR_WIDTH = 3,
    localparam PTR_WIDTH = ADDR_WIDTH + 1
) (
    input R_CLK,
    input R_RST,
    input R_INC,
    input [PTR_WIDTH-1:0] rq2_wptr,
    output EMPTY,
    output  [ADDR_WIDTH-1:0] r_addr,
    output reg [PTR_WIDTH-1:0] gray_rptr
);
reg [PTR_WIDTH-1:0] r_ptr;
wire [PTR_WIDTH-1:0] comb_gray_rptr;

always@(posedge R_CLK or negedge R_RST) begin
    if(!R_RST)begin
        //r_addr <= 0;
        r_ptr <= 0;
    end
    else begin
        if(R_INC && !EMPTY)begin
           // r_addr <= r_addr + 1;
            r_ptr <= r_ptr + 1 ;            
        end
    end
end

assign r_addr = r_ptr[PTR_WIDTH-2:0];

binary_gray_conv #(.WIDTH(PTR_WIDTH)) wr_conv (
    .binary(r_ptr),
    .gray(comb_gray_rptr)
);

assign EMPTY = rq2_wptr == comb_gray_rptr;


// registered to avoid glitch dakhl 3la synchronizer
always @(posedge R_CLK or negedge R_RST) begin
    if(!R_RST)begin
        gray_rptr <= 0;
    end
    else begin
         gray_rptr <= comb_gray_rptr;
    end
end
    
endmodule