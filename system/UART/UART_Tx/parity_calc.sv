module parity_calc #(
    parameter DATA_WIDTH = 8)
    (
    input CLK ,RST,
    input [DATA_WIDTH-1:0] P_DATA,
    input Data_Valid,
    input PAR_TYP,
    input busy,
    output reg par_bit
);

reg [DATA_WIDTH-1:0] Data;

//sequential to avoid comb loop in syn 
always @(posedge CLK or negedge RST) begin
    if(!RST)
        Data <= 0;
    else if (Data_Valid && !busy)         
        Data <= P_DATA ;    
end

//sequential to avoid latch in syn 
always @(posedge CLK or negedge RST)
 begin
  if(!RST)
   begin
    par_bit <= 'b0 ;
   end
  else
   begin
    if (Data_Valid) begin
    case (PAR_TYP)
        0 : begin //even parity
            par_bit <= ^Data; 
        end
        1 : begin //odd parity
            par_bit <= ~^Data;
        end
        
    endcase
    end    
end 
end   
endmodule