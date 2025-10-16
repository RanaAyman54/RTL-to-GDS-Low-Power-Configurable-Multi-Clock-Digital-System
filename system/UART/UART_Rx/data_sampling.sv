module data_sampling (
    input CLK ,RST,
    input RX_IN,
    input [5:0] edge_cnt,
    input [5:0] Prescale,
    input dat_samp_en,
    output sampled_bit
);

wire [5:0] half_edges ,half_edges_n1,half_edges_p1;

assign 	half_edges    = (Prescale >> 1) - 'b1 ;
assign 	half_edges_p1 =  half_edges + 'b1 ;
assign 	half_edges_n1 =  half_edges - 'b1 ; //ahsn mn l divide

reg [2:0] register;

always @(posedge CLK or negedge RST) begin
    if(!RST)
        register <= 0;
    else begin
        if(edge_cnt == half_edges_n1) 
            register[0] <= RX_IN;
        else if(edge_cnt == half_edges)
            register[1] <= RX_IN;
        else if(edge_cnt == half_edges_p1)
            register[2] <= RX_IN;        
    end    
end

assign sampled_bit = (dat_samp_en)? register[0]&register[1] | register[1]&register[2] | register[0]&register[2] : 0;
    
endmodule