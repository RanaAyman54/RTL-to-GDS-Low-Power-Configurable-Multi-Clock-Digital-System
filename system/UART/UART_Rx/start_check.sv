module start_check (
    input strt_chk_en,
    input sampled_bit,
    output strt_glitch
);

//assign strt_glitch = (strt_chk_en)? ((sampled_bit == 0)? 0 : 1) : 0;
assign strt_glitch = (strt_chk_en)? sampled_bit : 0; //more optimized
    
endmodule