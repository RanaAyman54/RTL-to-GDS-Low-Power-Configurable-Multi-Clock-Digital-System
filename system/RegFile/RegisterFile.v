module RegisterFile #(
    parameter ADDR_WIDTH = 4 ,
    parameter DATA_WIDTH = 8 
    )(
    input CLK , RST ,
    input RdEn ,WrEn ,
    input [ADDR_WIDTH-1:0] Address ,
    input [DATA_WIDTH-1:0] WrData ,

    output reg [DATA_WIDTH-1:0] RdData,
    output reg RdData_Valid,
    output [DATA_WIDTH-1:0] REG0 ,
    output [DATA_WIDTH-1:0] REG1 ,
    output [DATA_WIDTH-1:0] REG2 ,
    output [DATA_WIDTH-1:0] REG3
);

reg [DATA_WIDTH-1:0] register_file [2**ADDR_WIDTH-1:0];

integer i;

always @(posedge CLK or negedge RST) begin
    if(!RST)begin
        RdData <= 0;
        RdData_Valid <= 0;
        for (i=0 ; i<(2**ADDR_WIDTH) ; i=i+1)begin
        if(i == 2) begin
            register_file[i] <= 'b1000_0001; //uart config
        end
        else if (i==3) begin
            register_file[i] <= 'b0010_0000; //div ratio
        end
        else begin
            register_file[i] <= 'b0;
        end
        end
    end
    else begin
        if (WrEn && !RdEn)begin
            register_file[Address] <= WrData;
        end
        else if (RdEn && !WrEn)begin
            RdData <= register_file[Address];
            RdData_Valid <= 1;
        end
        else begin
            RdData_Valid <= 0;
        end
    end    
end 

assign REG0 = register_file[0];
assign REG1 = register_file[1];
assign REG2 = register_file[2];
assign REG3 = register_file[3];

endmodule