module clk_div #(
    parameter DIV_RATIO = 8
) (
    input i_ref_clk,
    input i_rst_n,
    input i_clk_en,
    input [DIV_RATIO-1:0] i_div_ratio,
    output  o_div_clk 
);

wire ClK_DIV_EN;
reg [DIV_RATIO-1:0] counter;
wire odd ;
wire [DIV_RATIO-1:0] half_toggle ,half_toggle_p1;
reg flag;
reg clk_div;
reg [DIV_RATIO-1:0] div_ratio;


assign half_toggle = (i_div_ratio >> 1 ) - 1;
assign half_toggle_p1 = half_toggle + 1;
assign odd = i_div_ratio[0];
assign ClK_DIV_EN = i_clk_en && ( i_div_ratio != 0) && ( i_div_ratio != 1);
assign o_div_clk = (ClK_DIV_EN)? clk_div : i_ref_clk;


always @(posedge i_ref_clk or negedge i_rst_n) begin
    if(!i_rst_n)
        div_ratio <= 0;
    else
        div_ratio <= i_div_ratio;
end


always @(posedge i_ref_clk or negedge i_rst_n) begin
    if(!i_rst_n) begin
        clk_div <= 0;
        counter <= 0;
        flag <= 0;
    end
    else if (ClK_DIV_EN) begin
        //to handle when div ratio go from big value to small value
        if (div_ratio != i_div_ratio) begin
            counter <= 0;
            clk_div <= 0;
            flag <= 0;
        end
        else if (!odd && counter == half_toggle ) begin
        clk_div <= !clk_div;
        counter <= 0;
        end
        else if (odd && (counter == half_toggle && flag) || (counter == half_toggle_p1 && !flag) ) begin
            clk_div <= !clk_div;
            counter <= 0;
            flag <= !flag;
        end  
        else begin
            counter <= counter + 1; 
        end   
    end 
end    
endmodule