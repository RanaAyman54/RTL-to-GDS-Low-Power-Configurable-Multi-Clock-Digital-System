module UART_TOP #(
    parameter DATA_WIDTH = 8
) (
    input RST,

    input TX_CLK,
    input [DATA_WIDTH-1:0] TX_IN_P,
    input TX_IN_V,

    input RX_CLK,
    input  RX_IN_S,
    input [DATA_WIDTH-1:0] UART_CONFIG,

    output TX_OUT_S,
    output TX_OUT_V,

    output [DATA_WIDTH-1:0] RX_OUT_P,
    output RX_OUT_V,
    output Parity_Error,
    output Stop_Error
);




UART_Tx #(.DATA_WIDTH(DATA_WIDTH)) TX (
    . CLK(TX_CLK),
    .RST(RST),
    .Data_Valid(TX_IN_V),
    .P_DATA(TX_IN_P),
    .PAR_EN(UART_CONFIG[0]),
    .PAR_TYP(UART_CONFIG[1]),
    .TX_OUT(TX_OUT_S),
    .busy(TX_OUT_V)
);

UART_Rx #(.DATA_WIDTH(DATA_WIDTH)) RX (
    .CLK(RX_CLK),
    .RST(RST),
    .RX_IN(RX_IN_S),
    .PAR_EN(UART_CONFIG[0]),
    .PAR_TYP(UART_CONFIG[1]),
    .Prescale(UART_CONFIG[7:2]),
    .P_DATA(RX_OUT_P),
    .Parity_Error(Parity_Error),
    .Stop_Error(Stop_Error),
    .data_valid(RX_OUT_V)
);
    
endmodule