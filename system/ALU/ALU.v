module ALU #(
    parameter FUNC_WIDTH = 4,
    parameter DATA_WIDTH = 8,
    localparam OUT_WIDTH = DATA_WIDTH + DATA_WIDTH
) (
    input CLK,
    input RST,
    input [DATA_WIDTH-1:0] A,B,
    input [FUNC_WIDTH-1:0] ALU_FUN,
    input Enable,

    output reg [OUT_WIDTH-1:0] ALU_OUT,
    output reg OUT_VALID
);

always @(posedge CLK or negedge RST) begin
    if(!RST)begin
        ALU_OUT <= 0;
        OUT_VALID <= 0;
    end
    else begin
        if(Enable)begin
            OUT_VALID <= 1;
            case (ALU_FUN)
            4'b0000 : ALU_OUT <= A + B;
            4'b0001 : ALU_OUT <= A - B;
            4'b0010 : ALU_OUT <= A * B;
            4'b0011 : ALU_OUT <= A / B;
            4'b0100 : ALU_OUT <= A & B;
            4'b0101 : ALU_OUT <= A | B;
            4'b0110 : ALU_OUT <= ~(A & B);
            4'b0111 : ALU_OUT <= ~(A | B);
            4'b1000 : ALU_OUT <= A ^ B;
            4'b1001 : ALU_OUT <= ~(A ^ B);
            4'b1010 : ALU_OUT <= (A == B)? 1 : 0;
            4'b1011 : ALU_OUT <= (A > B)? 2 : 0;
            4'b1100 : ALU_OUT <= (A < B)? 3 : 0;
            4'b1101 : ALU_OUT <= A >> 1 ;
            4'b1110 : ALU_OUT <= A << 1 ;
            default : begin 
                      ALU_OUT <= 'b0;
                      OUT_VALID <= 0;
                    end    
            endcase       
        end 
    end   
end
endmodule