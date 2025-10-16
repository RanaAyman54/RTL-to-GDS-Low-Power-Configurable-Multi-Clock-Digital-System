module UART_Tx #(
    parameter DATA_WIDTH = 8
) (
    input CLK , RST,
    input Data_Valid,
    input [DATA_WIDTH-1:0] P_DATA,
    input PAR_EN,
    input PAR_TYP,
    output TX_OUT,
    output busy
);

wire ser_done , ser_en , ser_data;
wire par_bit;
wire [3:0] mux_in;
wire start_bit;
wire stop_bit;
wire [1:0] mux_sel;

assign start_bit = 1'b0;
assign stop_bit = 1'b1;

serializer #(.DATA_WIDTH(DATA_WIDTH)) tx_serializer (
    .CLK(CLK),
    .RST(RST),
    .P_DATA(P_DATA),
    .ser_en(ser_en),
    .Data_Valid(Data_Valid),
    .busy(busy),
    .ser_done(ser_done),
    .ser_data(ser_data)
    );

Tx_FSM tx_fsm (
    .CLK(CLK),
    .RST(RST),
    .Data_Valid(Data_Valid),
    .PAR_EN(PAR_EN),
    .ser_done(ser_done),
    .ser_en(ser_en),
    .mux_sel(mux_sel),
    .busy(busy)
);

parity_calc #(.DATA_WIDTH(DATA_WIDTH)) parity (
    .CLK(CLK),
    .RST(RST),
    .P_DATA(P_DATA),
    .Data_Valid(Data_Valid),
    .PAR_TYP(PAR_TYP),
    .busy(busy),
    .par_bit(par_bit)
);

assign mux_in[0] = start_bit;
assign mux_in[1] = stop_bit;
assign mux_in[2] = ser_data;
assign mux_in[3] = par_bit;

mux #(.SEL_WIDTH(2)) MUX (
    .CLK(CLK),
    .RST(RST),
    .mux_sel(mux_sel),
    .in(mux_in),
    .out(TX_OUT)
);
    
endmodule