module mux #(
    parameter SEL_WIDTH = 2
) (
    input CLK , RST,
    input [SEL_WIDTH-1:0] mux_sel,
    input [2**SEL_WIDTH-1:0] in,
    output reg out
);

wire mux_out;

assign mux_out = in[mux_sel];

//register output
always @(posedge CLK or negedge RST) begin
    if(!RST)
        out <= 0 ;
    else
        out <= mux_out;    
end
    
endmodule