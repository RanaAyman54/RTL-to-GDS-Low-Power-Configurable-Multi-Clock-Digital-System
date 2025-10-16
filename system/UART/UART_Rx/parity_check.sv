module parity_check #(
    parameter DATA_WIDTH = 8 )(
    input CLK ,RST,
    input par_chk_en,
    input sampled_bit,
    input [DATA_WIDTH-1:0] P_DATA,
    input PAR_TYP,
    output reg Parity_Error
);

reg par_err;

always @(*) begin
    if (par_chk_en) begin
         if (PAR_TYP) begin //odd parity
                if(!sampled_bit && ^P_DATA)//data odd & par_bit=0
                    par_err = 0;
                else if (sampled_bit && ~^P_DATA)//data even & par_bit=1
                    par_err = 0;
                else
                    par_err = 1;                
            end
            else begin//even parity
                if(sampled_bit && ^P_DATA)//data odd & par_bit=1
                    par_err = 0;
                else if (!sampled_bit && ~^P_DATA)//data even & par_bit=0
                    par_err = 0;
                else
                    par_err = 1;                
            end       
    end  
    else 
        par_err = 0; 
end

 //register output
 always @(posedge CLK or negedge RST) begin
    if (!RST)
        Parity_Error <= 0;
    else 
        Parity_Error <= par_err;
    
 end




endmodule