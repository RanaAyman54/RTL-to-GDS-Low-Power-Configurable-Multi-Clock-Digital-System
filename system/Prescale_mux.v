module Prescale_mux #(
    parameter DIV_RATIO = 8
) (
    input [5:0] Prescale,
    output reg [DIV_RATIO-1:0] div_ratio
);
always @(*) begin
    case (Prescale)
        6'd32: div_ratio = 1;
        6'd16: div_ratio = 2;
        6'd8:  div_ratio = 4;
        6'd4:  div_ratio = 8; 
        default : div_ratio = 1;   
    endcase
end
    
endmodule