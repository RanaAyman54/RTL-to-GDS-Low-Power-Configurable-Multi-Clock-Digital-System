module deserializer #(
    parameter DATA_WIDTH = 8  
) (
    input CLK,RST,
    input deser_en,
    input [5:0] edge_cnt,
    input [5:0] Prescale,
    input sampled_bit,
    output reg [DATA_WIDTH-1:0] P_DATA
);

always @(posedge CLK or negedge RST) begin
    if (!RST)begin
       P_DATA <= 0;
    end
    else begin
            if (deser_en && edge_cnt == (Prescale - 2) ) begin
            P_DATA <= {sampled_bit,P_DATA[7:1]}	; 
            end    
       
    end    
end
    
endmodule