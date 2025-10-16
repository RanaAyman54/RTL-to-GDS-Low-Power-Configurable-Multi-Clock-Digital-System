module serializer #(
    parameter DATA_WIDTH = 8
) (
    input CLK, RST,
    input [DATA_WIDTH-1:0] P_DATA,
    input ser_en,
    input Data_Valid,
    input busy,
    output  ser_done,
    output  ser_data
);

reg [$clog2(DATA_WIDTH):0] counter ;
wire count_max ;
reg [DATA_WIDTH-1:0] Data;

assign count_max = (counter == DATA_WIDTH );

always @(posedge CLK or negedge RST) begin
    if (!RST) begin 
       counter <= 0;
    end
    else begin
        if (ser_en && !count_max)
        counter <= counter + 1;
        else
        counter <= 0;
    end    
end

always @(posedge CLK or negedge RST) begin
    if(!RST)
        Data <= 0;
    else if (Data_Valid && !busy)         
        Data <= P_DATA ;    
end

assign ser_data = (ser_en && !count_max)? Data[counter] : 0;
assign ser_done = (counter == (DATA_WIDTH - 1))? 1 : 0;
   
endmodule