module PULSE_GEN (
    input CLK ,
    input RST ,
    input LVL_SIG ,

    output  PULSE_SIG 
);

reg out_flop_sig;

always @(posedge CLK or negedge RST) begin
    if(!RST)begin
        out_flop_sig <= 0;
    end
    else begin
        out_flop_sig <= LVL_SIG ; 
    end
    
end

assign PULSE_SIG = LVL_SIG & !out_flop_sig;
    
endmodule