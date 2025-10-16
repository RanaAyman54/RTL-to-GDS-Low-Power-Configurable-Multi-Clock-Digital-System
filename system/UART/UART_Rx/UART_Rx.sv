module UART_Rx #(
    parameter DATA_WIDTH = 8 
) (
    input CLK ,RST,
    input RX_IN,
    input PAR_EN,
    input PAR_TYP,
    input [5:0] Prescale,
    output [DATA_WIDTH-1:0] P_DATA,
    output Parity_Error,
    output Stop_Error,
    output data_valid
);

wire strt_glitch;
wire [$clog2(DATA_WIDTH):0] bit_cnt;
wire [5:0] edge_cnt; 
wire deser_en;
wire par_chk_en;
wire strt_chk_en;
wire stp_chk_en;
wire enable;
wire dat_samp_en;
wire sampled_bit;

Rx_FSM #(.DATA_WIDTH(DATA_WIDTH)) rx_fsm (
    .CLK(CLK),
    .RST(RST),
    .RX_IN(RX_IN),
    .PAR_EN(PAR_EN),
    .Parity_Error(Parity_Error),
    .Stop_Error(Stop_Error),
    .strt_glitch(strt_glitch),
    .bit_cnt(bit_cnt),
    .edge_cnt(edge_cnt),
    .Prescale(Prescale),
    .deser_en(deser_en),
    .par_chk_en(par_chk_en),
    .strt_chk_en(strt_chk_en),
    .stp_chk_en(stp_chk_en),
    .data_valid(data_valid),
    .enable(enable),
    .dat_samp_en(dat_samp_en)
);

edge_bit_counter #(.DATA_WIDTH(DATA_WIDTH)) edge_count (
    .CLK(CLK),
    .RST(RST),
    .enable(enable),
    .PAR_EN(PAR_EN),
    .Prescale(Prescale),
    .bit_cnt(bit_cnt),
    .edge_cnt(edge_cnt)
);

data_sampling dat_samp (
    .CLK(CLK),
    .RST(RST),
    .RX_IN(RX_IN),
    .edge_cnt(edge_cnt),
    .Prescale(Prescale),
    .dat_samp_en(dat_samp_en),
    .sampled_bit(sampled_bit)
);

deserializer #(.DATA_WIDTH(DATA_WIDTH)) deser (
    .CLK(CLK),
    .RST(RST),
    .deser_en(deser_en),
    .edge_cnt(edge_cnt),
    .Prescale(Prescale),
    .sampled_bit(sampled_bit),
    .P_DATA(P_DATA)
);

stop_check stp_chk (
    .CLK(CLK),
    .RST(RST),
    .stp_chk_en(stp_chk_en),
    .sampled_bit(sampled_bit),
    .Stop_Error(Stop_Error)
);

start_check strt_chk (
    .strt_chk_en(strt_chk_en),
    .sampled_bit(sampled_bit),
    .strt_glitch(strt_glitch)
);

parity_check #(.DATA_WIDTH(DATA_WIDTH)) parity_chk (
    .CLK(CLK),
    .RST(RST),
    .par_chk_en(par_chk_en),
    .sampled_bit(sampled_bit),
    .PAR_TYP(PAR_TYP),
    .P_DATA(P_DATA),
    .Parity_Error(Parity_Error)
);
    
endmodule