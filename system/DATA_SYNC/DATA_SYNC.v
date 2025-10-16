module DATA_SYNC #(
    parameter NUM_STAGES = 2 , BUS_WIDTH = 8
)(
    input CLK ,
    input RST ,
    input bus_enable , //source domain enable signal
    input [BUS_WIDTH-1:0] unsync_bus ,
    output reg enable_pulse , //destination domain enable signal
    output reg [BUS_WIDTH-1:0] sync_bus
);

reg [NUM_STAGES-1:0] sync ;

reg enable;
wire mux_enable;


always @(posedge CLK or negedge RST) begin
    if(!RST)begin
        sync <= 0; 
        enable <= 0;       
    end
    else begin
        {sync,enable} <= {bus_enable,sync[NUM_STAGES-1:0]};
    end    
end

assign mux_enable = !enable && sync[0];

always @(posedge CLK or negedge RST) begin
    if(!RST)begin
        sync_bus <= 0;
        enable_pulse <= 0;        
    end
    else begin
        if(mux_enable) begin
            sync_bus <= unsync_bus;
        end        
        enable_pulse <= mux_enable;
    end     
end
    
endmodule