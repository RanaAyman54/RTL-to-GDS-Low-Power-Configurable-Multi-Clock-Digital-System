module FIFO_MEM_CNTRL #(
    parameter FIFO_DEPTH = 4 ,
    parameter DATA_WIDTH = 8 ,
    localparam ADDR_WIDTH = $clog2(FIFO_DEPTH)    
) (
    input W_CLK,
    input W_RST,
    input W_INC,
    input FULL,
    input [DATA_WIDTH-1:0] W_DATA,
    input [ADDR_WIDTH-1:0] w_addr,
    input [ADDR_WIDTH-1:0] r_addr,
    output [DATA_WIDTH-1:0] R_DATA
);

reg [DATA_WIDTH-1:0] MEM [0:FIFO_DEPTH-1];
wire w_clk_en;
integer i;

assign R_DATA =  MEM[r_addr];

assign w_clk_en = W_INC && !FULL ;

always @(posedge W_CLK or negedge W_RST) begin
    if(!W_RST) begin
      for (i=0 ; i< FIFO_DEPTH ; i=i+1) begin
        MEM[i] <= 0;
      end 
    end
    else begin
        if (w_clk_en) begin
        MEM[w_addr] <= W_DATA;
        end        
    end
end
    
endmodule