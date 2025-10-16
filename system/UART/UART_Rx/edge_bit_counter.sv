module edge_bit_counter #(
    parameter  DATA_WIDTH = 8 )(
    input CLK, RST,
    input enable,
    input PAR_EN,
    input [5:0] Prescale,
    output reg [$clog2(DATA_WIDTH):0] bit_cnt,
    output reg [5:0] edge_cnt
);

wire count_max;
wire bit_cnt_max;

assign count_max = (edge_cnt == Prescale -1);
assign bit_cnt_max =(PAR_EN)? (bit_cnt == DATA_WIDTH + 3): (bit_cnt == DATA_WIDTH + 2);

always @(posedge CLK or negedge RST) begin
    if (!RST) begin
        bit_cnt <= 1;
        edge_cnt <= 0;
    end
    else begin
        if(enable && !count_max) begin
            edge_cnt <= edge_cnt + 1;
        end
        else if(enable && count_max && !bit_cnt_max ) begin 
            bit_cnt <= bit_cnt + 1;
            edge_cnt <= 0;
        end  
        else begin
            bit_cnt <= 1;
            edge_cnt <= 0;
        end    
    end   
end   
endmodule