module stop_check (
    input CLK ,RST,
    input stp_chk_en,
    input sampled_bit,
    output reg Stop_Error
);

wire stp_err;

assign stp_err = (stp_chk_en)? ((sampled_bit)? 0 : 1) : 0;

 //register output
 always @(posedge CLK or negedge RST) begin
    if (!RST)
        Stop_Error <= 0;
    else 
        Stop_Error <= stp_err;
    
 end
    
endmodule