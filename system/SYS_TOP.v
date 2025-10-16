module SYS_TOP #(
    parameter ALU_OUT_WIDTH = 16,
    parameter ALU_FUNC_WIDTH = 4,
    parameter ADDR_WIDTH = 4,
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 4,
    parameter FIFO_NUM_STAGES = 2,
    parameter RST_SYNC_NUM_STAGES = 2,
    parameter DATA_SYNC_NUM_STAGES = 2,
    parameter DIV_RATIO = 8
) (
    input RST_N,
    input REF_CLK,
    input UART_CLK,
    input UART_RX_IN,

    output UART_TX_O,
    output parity_error,
    output framing_error

);

wire [ALU_OUT_WIDTH-1:0] alu_out;
wire alu_out_valid ,alu_en;
wire [ALU_FUNC_WIDTH-1:0] alu_func;
wire [DATA_WIDTH-1:0] rd_data,wr_data;
wire rd_data_valid ,w_en ,r_en;
wire [ADDR_WIDTH-1:0] reg_addr;
wire [DATA_WIDTH-1:0] rx_p_data ,tx_p_data ,fifo_rd_data,unsync_rx_p_data;
wire rx_data_valid,tx_data_valid,before_sync_rx_data_valid;
wire fifo_full ,fifo_empty;
wire gate_en;
wire gated_clk;
wire clk_div_en;
wire [DATA_WIDTH-1:0] alu_op_A,alu_op_B,uart_config,div_ratio ;
wire rst_d1 ,rst_d2;
wire rd_inc;
wire busy;
wire tx_clk,rx_clk;
wire [DIV_RATIO-1:0] rx_div_ratio;

RST_SYNC #(.NUM_STAGES(RST_SYNC_NUM_STAGES)) rst_sync_d1 (
    .CLK(REF_CLK),
    .RST(RST_N),
    .SYNC_RST(rst_d1)
);

RST_SYNC #(.NUM_STAGES(RST_SYNC_NUM_STAGES)) rst_sync_d2 (
    .CLK(UART_CLK),
    .RST(RST_N),
    .SYNC_RST(rst_d2)
);



SYS_CTRL #(
    .ALU_OUT_WIDTH(ALU_OUT_WIDTH),
    .ALU_FUNC_WIDTH(ALU_FUNC_WIDTH),
    .ADDR_WIDTH(ADDR_WIDTH),
    .DATA_WIDTH(DATA_WIDTH)
) ctrl_sys (
    .CLK(REF_CLK),
    .RST(rst_d1),
    .ALU_OUT(alu_out),
    .OUT_Valid(alu_out_valid),
    .RdData(rd_data),
    .RdData_Valid(rd_data_valid), 
    .RX_P_DATA(rx_p_data),
    .RX_D_VLD(rx_data_valid),
    .FIFO_FULL(fifo_full),
    .CLK_EN(gate_en),
    .ALU_FUN(alu_func),
    .ALU_EN(alu_en),
    .Address(reg_addr),
    .WrEn(w_en),
    .RdEn(r_en),
    .WrData(wr_data),
    .TX_P_DATA(tx_p_data),
    .TX_D_VLD(tx_data_valid),
    .clk_div_en(clk_div_en)
);

RegisterFile #(.ADDR_WIDTH(ADDR_WIDTH),.DATA_WIDTH(DATA_WIDTH)) reg_file (
    .CLK(REF_CLK),
    .RST(rst_d1),
    .RdEn(r_en),
    .WrEn(w_en),
    .Address(reg_addr),
    .WrData(wr_data),
    .RdData(rd_data),
    .RdData_Valid(rd_data_valid),
    .REG0(alu_op_A),
    .REG1(alu_op_B),
    .REG2(uart_config),
    .REG3(div_ratio)
);

ALU #(
    .FUNC_WIDTH(ALU_FUNC_WIDTH),
    .DATA_WIDTH(DATA_WIDTH)
) alu (
    .CLK(gated_clk),
    .RST(rst_d1),
    .A(alu_op_A),
    .B(alu_op_B),
    .ALU_FUN(alu_func),
    .Enable(alu_en),
    .ALU_OUT(alu_out),
    .OUT_VALID(alu_out_valid)
);

CLK_GATE clk_gating (
    .CLK_EN(gate_en),
    .CLK(REF_CLK),
    .GATED_CLK(gated_clk)
);

ASYNC_FIFO #(
    .DATA_WIDTH(DATA_WIDTH),
    .FIFO_DEPTH(FIFO_DEPTH),
    .NUM_STAGES(FIFO_NUM_STAGES)
) async_fifo (
    .W_CLK(REF_CLK),
    .W_RST(rst_d1),
    .W_INC(tx_data_valid),
    .R_CLK(tx_clk),
    .R_RST(rst_d2),
    .R_INC(rd_inc),
    .WR_DATA(tx_p_data),
    .EMPTY(fifo_empty),
    .FULL(fifo_full),
    .RD_DATA(fifo_rd_data) 
);

PULSE_GEN pulse_gen (
    .CLK(tx_clk),
    .RST(rst_d2),
    .LVL_SIG(busy),
    .PULSE_SIG(rd_inc) 
);

DATA_SYNC #(
    .NUM_STAGES(DATA_SYNC_NUM_STAGES),
    .BUS_WIDTH(DATA_WIDTH)
) data_sync (
    .CLK(REF_CLK),
    .RST(rst_d1),
    .bus_enable(before_sync_rx_data_valid),
    .unsync_bus(unsync_rx_p_data),
    .enable_pulse(rx_data_valid),
    .sync_bus(rx_p_data)
);

UART_TOP #(.DATA_WIDTH(DATA_WIDTH)) uart (
    .RST(rst_d2),
    .TX_CLK(tx_clk),
    .TX_IN_P(fifo_rd_data),
    .TX_IN_V(!fifo_empty),
    .RX_CLK(rx_clk),
    .RX_IN_S(UART_RX_IN),
    .UART_CONFIG(uart_config),
    .TX_OUT_S(UART_TX_O),
    .TX_OUT_V(busy),
    .RX_OUT_P(unsync_rx_p_data),
    .RX_OUT_V(before_sync_rx_data_valid),
    .Parity_Error(parity_error),
    .Stop_Error(framing_error)
);

clk_div #(.DIV_RATIO(DIV_RATIO)) tx_clk_div (
    .i_ref_clk(UART_CLK),
    .i_rst_n(rst_d2),
    .i_clk_en(clk_div_en),
    .i_div_ratio(div_ratio),
    .o_div_clk(tx_clk)
);

clk_div #(.DIV_RATIO(DIV_RATIO)) rx_clk_div (
    .i_ref_clk(UART_CLK),
    .i_rst_n(rst_d2),
    .i_clk_en(clk_div_en),
    .i_div_ratio(rx_div_ratio),
    .o_div_clk(rx_clk)
);

Prescale_mux #(.DIV_RATIO(DIV_RATIO)) prescale_mux (
    .Prescale(uart_config[7:2]),
    .div_ratio(rx_div_ratio)
);

//ana msh b multiply l clk b divide f hdkhl l (115.2 kHZ * 32)UART_CLK akbr prescale 3ndy l rx w b3deen a3mlha divide 32 arg3ha 115.2
/*
1- prescale 32 >> UART_CLK / 1 
2- prescale 16 >> UART_CLK / 2
3- prescale 8 >> UART_CLK / 4
4- prescale 4 >> UART_CLK / 8  
*/
   
endmodule