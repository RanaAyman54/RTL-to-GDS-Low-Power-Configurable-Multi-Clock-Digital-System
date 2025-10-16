module FIFO_DATA_SYNC #(
    parameter NUM_STAGES = 2 , BUS_WIDTH = 4
)(
    input CLK ,
    input RST ,
    input [BUS_WIDTH-1:0] unsync_bus ,
    output reg [BUS_WIDTH-1:0] sync_bus
);

reg [NUM_STAGES-1:0] sync [0:BUS_WIDTH-1] ;
integer i;

always @(posedge CLK or negedge RST) begin
    if(!RST)begin
        for ( i = 0; i < BUS_WIDTH ; i=i+1)begin
        sync[i] <= 0; 
        end      
    end
    else begin
        for ( i = 0; i < BUS_WIDTH ; i=i+1)begin
        sync[i] <= {unsync_bus[i],sync[i][NUM_STAGES-1:1]}; 
        end 
    end    
end

always @(*)
 begin
  for (i=0; i<BUS_WIDTH; i=i+1)
    sync_bus[i] = sync[i][0] ; 
 end 
   
endmodule