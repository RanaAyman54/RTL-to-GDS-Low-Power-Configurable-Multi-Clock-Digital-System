module RST_SYNC #(
    parameter NUM_STAGES = 2
) (
    input CLK ,
    input RST ,
    output  SYNC_RST 
);

reg [NUM_STAGES-1:0] stages;

always @(posedge CLK or negedge RST) begin
    if(!RST) begin
        stages <= 0;
    end
    else begin
        stages <= {1'b1,stages[NUM_STAGES-1:1]};
    end   
end  

assign SYNC_RST = stages[0];
endmodule