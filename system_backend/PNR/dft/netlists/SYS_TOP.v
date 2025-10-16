/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Sun Oct  5 04:50:09 2025
/////////////////////////////////////////////////////////////


module mux2X1_1 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X6M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_4 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_3 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_2 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_0 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_6 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_5 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module RST_SYNC_NUM_STAGES2_test_0 ( CLK, RST, SYNC_RST, test_si, test_so, 
        test_se );
  input CLK, RST, test_si, test_se;
  output SYNC_RST, test_so;
  wire   \stages[1] ;
  assign test_so = \stages[1] ;

  SDFFRQX2M \stages_reg[1]  ( .D(1'b1), .SI(SYNC_RST), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(\stages[1] ) );
  SDFFRQX1M \stages_reg[0]  ( .D(\stages[1] ), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(SYNC_RST) );
endmodule


module RST_SYNC_NUM_STAGES2_test_1 ( CLK, RST, SYNC_RST, test_si, test_so, 
        test_se );
  input CLK, RST, test_si, test_se;
  output SYNC_RST, test_so;
  wire   \stages[1] ;
  assign test_so = \stages[1] ;

  SDFFRQX2M \stages_reg[1]  ( .D(1'b1), .SI(SYNC_RST), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(\stages[1] ) );
  SDFFRQX1M \stages_reg[0]  ( .D(\stages[1] ), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(SYNC_RST) );
endmodule



    module SYS_CTRL_ALU_OUT_WIDTH16_ALU_FUNC_WIDTH4_ADDR_WIDTH4_DATA_WIDTH8_test_1 ( 
        CLK, RST, ALU_OUT, OUT_Valid, RdData, RdData_Valid, RX_P_DATA, 
        RX_D_VLD, FIFO_FULL, CLK_EN, ALU_FUN, ALU_EN, Address, WrEn, RdEn, 
        WrData, TX_P_DATA, TX_D_VLD, clk_div_en, test_si2, test_si1, test_so2, 
        test_so1, test_se );
  input [15:0] ALU_OUT;
  input [7:0] RdData;
  input [7:0] RX_P_DATA;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  output [7:0] TX_P_DATA;
  input CLK, RST, OUT_Valid, RdData_Valid, RX_D_VLD, FIFO_FULL, test_si2,
         test_si1, test_se;
  output CLK_EN, ALU_EN, WrEn, RdEn, TX_D_VLD, clk_div_en, test_so2, test_so1;
  wire   n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n29, n30, n31, n32;
  wire   [3:0] cs;
  wire   [3:0] ns;
  wire   [3:0] w_addr;
  wire   [3:0] r_addr;
  wire   [3:0] func_alu;
  assign test_so2 = w_addr[3];
  assign test_so1 = func_alu[3];

  SDFFRQX2M \func_alu_reg[0]  ( .D(n97), .SI(cs[3]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(func_alu[0]) );
  SDFFRQX2M \func_alu_reg[3]  ( .D(n94), .SI(func_alu[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(func_alu[3]) );
  SDFFRQX2M \func_alu_reg[1]  ( .D(n96), .SI(func_alu[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(func_alu[1]) );
  SDFFRQX2M \w_addr_reg[3]  ( .D(n87), .SI(w_addr[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(w_addr[3]) );
  SDFFRQX2M \w_addr_reg[2]  ( .D(n89), .SI(w_addr[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(w_addr[2]) );
  SDFFRQX2M \w_addr_reg[1]  ( .D(n91), .SI(w_addr[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(w_addr[1]) );
  SDFFRQX2M \r_addr_reg[3]  ( .D(n86), .SI(r_addr[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(r_addr[3]) );
  SDFFRQX2M \r_addr_reg[2]  ( .D(n88), .SI(r_addr[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(r_addr[2]) );
  SDFFRQX2M \r_addr_reg[1]  ( .D(n90), .SI(r_addr[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(r_addr[1]) );
  SDFFRQX2M \func_alu_reg[2]  ( .D(n95), .SI(func_alu[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(func_alu[2]) );
  SDFFRQX2M \w_addr_reg[0]  ( .D(n93), .SI(r_addr[3]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(w_addr[0]) );
  SDFFRQX2M \r_addr_reg[0]  ( .D(n92), .SI(test_si2), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(r_addr[0]) );
  SDFFRQX2M \cs_reg[1]  ( .D(ns[1]), .SI(cs[0]), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(cs[1]) );
  SDFFRQX2M \cs_reg[2]  ( .D(ns[2]), .SI(n31), .SE(test_se), .CK(CLK), .RN(RST), .Q(cs[2]) );
  SDFFRQX2M \cs_reg[0]  ( .D(ns[0]), .SI(test_si1), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(cs[0]) );
  SDFFRQX2M \cs_reg[3]  ( .D(ns[3]), .SI(n32), .SE(test_se), .CK(CLK), .RN(RST), .Q(cs[3]) );
  OAI2BB2X1M U19 ( .B0(n24), .B1(n58), .A0N(n57), .A1N(func_alu[0]), .Y(
        ALU_FUN[0]) );
  OAI2BB2X1M U20 ( .B0(n23), .B1(n58), .A0N(n57), .A1N(func_alu[1]), .Y(
        ALU_FUN[1]) );
  NOR2X2M U21 ( .A(n57), .B(n55), .Y(n83) );
  INVX2M U22 ( .A(n70), .Y(n26) );
  NAND2X2M U23 ( .A(n83), .B(n58), .Y(CLK_EN) );
  INVX2M U24 ( .A(n58), .Y(ALU_EN) );
  OAI32X1M U25 ( .A0(n25), .A1(FIFO_FULL), .A2(n83), .B0(n35), .B1(n34), .Y(
        TX_D_VLD) );
  INVX2M U26 ( .A(n66), .Y(Address[3]) );
  INVX2M U27 ( .A(n67), .Y(Address[2]) );
  NAND2X2M U28 ( .A(n46), .B(n37), .Y(n71) );
  NAND2X2M U29 ( .A(n50), .B(n85), .Y(n74) );
  INVX2M U30 ( .A(n35), .Y(RdEn) );
  INVX2M U31 ( .A(n73), .Y(n30) );
  INVX2M U32 ( .A(n68), .Y(Address[1]) );
  NOR4BX1M U33 ( .AN(n65), .B(ALU_FUN[3]), .C(FIFO_FULL), .D(ALU_FUN[2]), .Y(
        n56) );
  NOR2X2M U34 ( .A(ALU_FUN[0]), .B(n25), .Y(n65) );
  NOR2BX2M U35 ( .AN(n50), .B(n49), .Y(n55) );
  NOR2BX2M U36 ( .AN(n72), .B(n49), .Y(n57) );
  NOR4X1M U37 ( .A(n19), .B(n22), .C(n18), .D(n63), .Y(n54) );
  NAND2X2M U38 ( .A(n85), .B(n72), .Y(n58) );
  NAND3X2M U39 ( .A(n73), .B(n53), .C(n74), .Y(n70) );
  NOR2X2M U40 ( .A(n26), .B(n24), .Y(WrData[0]) );
  NOR2X2M U41 ( .A(n26), .B(n23), .Y(WrData[1]) );
  NOR2X2M U42 ( .A(n26), .B(n22), .Y(WrData[3]) );
  NOR2X2M U43 ( .A(n26), .B(n21), .Y(WrData[4]) );
  NOR2X2M U44 ( .A(n26), .B(n20), .Y(WrData[5]) );
  NOR2X2M U45 ( .A(n26), .B(n19), .Y(WrData[7]) );
  NAND3X2M U46 ( .A(n27), .B(n32), .C(n72), .Y(n63) );
  NAND3X2M U47 ( .A(n27), .B(n32), .C(n50), .Y(n53) );
  NAND4BX1M U48 ( .AN(CLK_EN), .B(n63), .C(n35), .D(n69), .Y(clk_div_en) );
  NOR2X2M U49 ( .A(n70), .B(n71), .Y(n69) );
  OAI211X2M U50 ( .A0(n18), .A1(n73), .B0(n74), .C0(n53), .Y(WrEn) );
  AOI22X1M U51 ( .A0(n55), .A1(FIFO_FULL), .B0(n64), .B1(n57), .Y(n40) );
  OR3X2M U52 ( .A(n25), .B(FIFO_FULL), .C(n56), .Y(n64) );
  NAND3X2M U53 ( .A(n21), .B(n20), .C(n23), .Y(n52) );
  INVX2M U54 ( .A(n46), .Y(n29) );
  AOI222X1M U55 ( .A0(RdEn), .A1(r_addr[1]), .B0(n71), .B1(RX_P_DATA[1]), .C0(
        n30), .C1(w_addr[1]), .Y(n68) );
  AOI222X1M U56 ( .A0(RdEn), .A1(r_addr[3]), .B0(n71), .B1(RX_P_DATA[3]), .C0(
        n30), .C1(w_addr[3]), .Y(n66) );
  AOI222X1M U57 ( .A0(RdEn), .A1(r_addr[2]), .B0(n71), .B1(RX_P_DATA[2]), .C0(
        n30), .C1(w_addr[2]), .Y(n67) );
  INVX2M U58 ( .A(Address[0]), .Y(n17) );
  OAI2B11X2M U59 ( .A1N(n71), .A0(n24), .B0(n74), .C0(n84), .Y(Address[0]) );
  AOI22X1M U60 ( .A0(r_addr[0]), .A1(RdEn), .B0(w_addr[0]), .B1(n30), .Y(n84)
         );
  NAND4X2M U61 ( .A(cs[3]), .B(n27), .C(n31), .D(n32), .Y(n37) );
  NOR2X2M U62 ( .A(n31), .B(cs[3]), .Y(n50) );
  NAND3X2M U63 ( .A(n72), .B(n32), .C(cs[0]), .Y(n46) );
  NOR2X2M U64 ( .A(cs[3]), .B(cs[1]), .Y(n72) );
  NOR2X2M U65 ( .A(n32), .B(cs[0]), .Y(n85) );
  NAND3X2M U66 ( .A(cs[3]), .B(n31), .C(n85), .Y(n35) );
  NAND3X2M U67 ( .A(cs[0]), .B(n32), .C(n50), .Y(n73) );
  INVX2M U68 ( .A(cs[2]), .Y(n32) );
  INVX2M U69 ( .A(cs[0]), .Y(n27) );
  INVX2M U70 ( .A(cs[1]), .Y(n31) );
  OAI211X2M U71 ( .A0(n18), .A1(n46), .B0(n47), .C0(n48), .Y(ns[1]) );
  AOI31X2M U72 ( .A0(n49), .A1(n18), .A2(n50), .B0(n51), .Y(n48) );
  AOI22X1M U73 ( .A0(FIFO_FULL), .A1(n55), .B0(n56), .B1(n57), .Y(n47) );
  OAI31X1M U74 ( .A0(n52), .A1(RX_P_DATA[0]), .A2(n45), .B0(n53), .Y(n51) );
  OAI2BB2X1M U75 ( .B0(n22), .B1(n58), .A0N(n57), .A1N(func_alu[3]), .Y(
        ALU_FUN[3]) );
  OAI211X2M U76 ( .A0(n18), .A1(n37), .B0(n40), .C0(n41), .Y(ns[2]) );
  AOI21X2M U77 ( .A0(RdEn), .A1(n34), .B0(n42), .Y(n41) );
  OAI33X2M U78 ( .A0(n43), .A1(cs[3]), .A2(cs[0]), .B0(n44), .B1(n21), .B2(n45), .Y(n42) );
  AOI21X2M U79 ( .A0(cs[1]), .A1(RX_D_VLD), .B0(cs[2]), .Y(n43) );
  OAI2B11X2M U80 ( .A1N(n34), .A0(n35), .B0(n36), .C0(n37), .Y(ns[3]) );
  NAND3X2M U81 ( .A(RX_P_DATA[4]), .B(RX_P_DATA[0]), .C(n38), .Y(n36) );
  NOR3X2M U82 ( .A(n39), .B(RX_P_DATA[6]), .C(RX_P_DATA[2]), .Y(n38) );
  OAI211X2M U83 ( .A0(n18), .A1(n58), .B0(n40), .C0(n59), .Y(ns[0]) );
  AOI211X2M U84 ( .A0(n60), .A1(n61), .B0(n62), .C0(n29), .Y(n59) );
  NOR3X2M U85 ( .A(RX_P_DATA[2]), .B(RX_P_DATA[6]), .C(RX_P_DATA[4]), .Y(n61)
         );
  NOR4X1M U86 ( .A(cs[3]), .B(cs[2]), .C(RX_D_VLD), .D(n27), .Y(n62) );
  NAND2X2M U87 ( .A(cs[0]), .B(cs[2]), .Y(n49) );
  OAI2BB2X1M U88 ( .B0(n17), .B1(n37), .A0N(n37), .A1N(r_addr[0]), .Y(n92) );
  OAI2BB2X1M U89 ( .B0(n68), .B1(n37), .A0N(n37), .A1N(r_addr[1]), .Y(n90) );
  OAI2BB2X1M U90 ( .B0(n67), .B1(n37), .A0N(n37), .A1N(r_addr[2]), .Y(n88) );
  OAI2BB2X1M U91 ( .B0(n66), .B1(n37), .A0N(n37), .A1N(r_addr[3]), .Y(n86) );
  OAI2BB2X1M U92 ( .B0(n68), .B1(n46), .A0N(n46), .A1N(w_addr[1]), .Y(n91) );
  OAI2BB2X1M U93 ( .B0(n67), .B1(n46), .A0N(n46), .A1N(w_addr[2]), .Y(n89) );
  OAI2BB2X1M U94 ( .B0(n66), .B1(n46), .A0N(n46), .A1N(w_addr[3]), .Y(n87) );
  OAI2BB2X1M U95 ( .B0(n17), .B1(n46), .A0N(n46), .A1N(w_addr[0]), .Y(n93) );
  INVX2M U96 ( .A(RX_D_VLD), .Y(n18) );
  NAND3X2M U97 ( .A(RX_P_DATA[1]), .B(n54), .C(RX_P_DATA[5]), .Y(n39) );
  NAND3X2M U98 ( .A(RX_P_DATA[2]), .B(n54), .C(RX_P_DATA[6]), .Y(n45) );
  INVX2M U99 ( .A(RX_P_DATA[0]), .Y(n24) );
  NAND2BX2M U100 ( .AN(FIFO_FULL), .B(RdData_Valid), .Y(n34) );
  OAI2BB1X2M U101 ( .A0N(ALU_OUT[0]), .A1N(n57), .B0(n82), .Y(TX_P_DATA[0]) );
  AOI22X1M U102 ( .A0(ALU_OUT[8]), .A1(n55), .B0(RdData[0]), .B1(RdEn), .Y(n82) );
  OAI2BB1X2M U103 ( .A0N(ALU_OUT[1]), .A1N(n57), .B0(n81), .Y(TX_P_DATA[1]) );
  AOI22X1M U104 ( .A0(ALU_OUT[9]), .A1(n55), .B0(RdData[1]), .B1(RdEn), .Y(n81) );
  OAI2BB1X2M U105 ( .A0N(ALU_OUT[2]), .A1N(n57), .B0(n80), .Y(TX_P_DATA[2]) );
  AOI22X1M U106 ( .A0(ALU_OUT[10]), .A1(n55), .B0(RdData[2]), .B1(RdEn), .Y(
        n80) );
  OAI2BB1X2M U107 ( .A0N(ALU_OUT[3]), .A1N(n57), .B0(n79), .Y(TX_P_DATA[3]) );
  AOI22X1M U108 ( .A0(ALU_OUT[11]), .A1(n55), .B0(RdData[3]), .B1(RdEn), .Y(
        n79) );
  OAI2BB1X2M U109 ( .A0N(ALU_OUT[4]), .A1N(n57), .B0(n78), .Y(TX_P_DATA[4]) );
  AOI22X1M U110 ( .A0(ALU_OUT[12]), .A1(n55), .B0(RdData[4]), .B1(RdEn), .Y(
        n78) );
  OAI2BB1X2M U111 ( .A0N(ALU_OUT[5]), .A1N(n57), .B0(n77), .Y(TX_P_DATA[5]) );
  AOI22X1M U112 ( .A0(ALU_OUT[13]), .A1(n55), .B0(RdData[5]), .B1(RdEn), .Y(
        n77) );
  OAI2BB1X2M U113 ( .A0N(ALU_OUT[6]), .A1N(n57), .B0(n76), .Y(TX_P_DATA[6]) );
  AOI22X1M U114 ( .A0(ALU_OUT[14]), .A1(n55), .B0(RdData[6]), .B1(RdEn), .Y(
        n76) );
  OAI2BB1X2M U115 ( .A0N(ALU_OUT[7]), .A1N(n57), .B0(n75), .Y(TX_P_DATA[7]) );
  AOI22X1M U116 ( .A0(ALU_OUT[15]), .A1(n55), .B0(RdData[7]), .B1(RdEn), .Y(
        n75) );
  AO2B2X2M U117 ( .B0(n57), .B1(func_alu[2]), .A0(RX_P_DATA[2]), .A1N(n58), 
        .Y(ALU_FUN[2]) );
  AO21XLM U118 ( .A0(n58), .A1(func_alu[0]), .B0(ALU_FUN[0]), .Y(n97) );
  AO21XLM U119 ( .A0(n58), .A1(func_alu[1]), .B0(ALU_FUN[1]), .Y(n96) );
  AO21XLM U120 ( .A0(n58), .A1(func_alu[2]), .B0(ALU_FUN[2]), .Y(n95) );
  AND2X2M U121 ( .A(RX_P_DATA[2]), .B(n70), .Y(WrData[2]) );
  AND2X2M U122 ( .A(RX_P_DATA[6]), .B(n70), .Y(WrData[6]) );
  INVX2M U123 ( .A(RX_P_DATA[1]), .Y(n23) );
  NOR2X2M U124 ( .A(RX_P_DATA[0]), .B(n39), .Y(n60) );
  INVX2M U125 ( .A(RX_P_DATA[3]), .Y(n22) );
  INVX2M U126 ( .A(RX_P_DATA[4]), .Y(n21) );
  INVX2M U127 ( .A(RX_P_DATA[5]), .Y(n20) );
  NAND3X2M U128 ( .A(n23), .B(n20), .C(RX_P_DATA[0]), .Y(n44) );
  INVX2M U129 ( .A(RX_P_DATA[7]), .Y(n19) );
  AO21XLM U130 ( .A0(n58), .A1(func_alu[3]), .B0(ALU_FUN[3]), .Y(n94) );
  INVX2M U131 ( .A(OUT_Valid), .Y(n25) );
endmodule


module RegisterFile_ADDR_WIDTH4_DATA_WIDTH8_test_1 ( CLK, RST, RdEn, WrEn, 
        Address, WrData, RdData, RdData_Valid, REG0, REG1, REG2, REG3, 
        test_si2, test_si1, test_so2, test_so1, test_se );
  input [3:0] Address;
  input [7:0] WrData;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input CLK, RST, RdEn, WrEn, test_si2, test_si1, test_se;
  output RdData_Valid, test_so2, test_so1;
  wire   N11, N12, N13, N14, \register_file[15][7] , \register_file[15][6] ,
         \register_file[15][5] , \register_file[15][4] ,
         \register_file[15][3] , \register_file[15][2] ,
         \register_file[15][1] , \register_file[15][0] ,
         \register_file[14][7] , \register_file[14][6] ,
         \register_file[14][5] , \register_file[14][4] ,
         \register_file[14][3] , \register_file[14][2] ,
         \register_file[14][1] , \register_file[14][0] ,
         \register_file[13][7] , \register_file[13][6] ,
         \register_file[13][5] , \register_file[13][4] ,
         \register_file[13][3] , \register_file[13][2] ,
         \register_file[13][1] , \register_file[13][0] ,
         \register_file[12][7] , \register_file[12][6] ,
         \register_file[12][5] , \register_file[12][4] ,
         \register_file[12][3] , \register_file[12][2] ,
         \register_file[12][1] , \register_file[12][0] ,
         \register_file[11][7] , \register_file[11][6] ,
         \register_file[11][5] , \register_file[11][4] ,
         \register_file[11][3] , \register_file[11][2] ,
         \register_file[11][1] , \register_file[11][0] ,
         \register_file[10][7] , \register_file[10][6] ,
         \register_file[10][5] , \register_file[10][4] ,
         \register_file[10][3] , \register_file[10][2] ,
         \register_file[10][1] , \register_file[10][0] , \register_file[9][7] ,
         \register_file[9][6] , \register_file[9][5] , \register_file[9][4] ,
         \register_file[9][3] , \register_file[9][2] , \register_file[9][1] ,
         \register_file[9][0] , \register_file[8][7] , \register_file[8][6] ,
         \register_file[8][5] , \register_file[8][4] , \register_file[8][3] ,
         \register_file[8][2] , \register_file[8][1] , \register_file[8][0] ,
         \register_file[7][7] , \register_file[7][6] , \register_file[7][5] ,
         \register_file[7][4] , \register_file[7][3] , \register_file[7][2] ,
         \register_file[7][1] , \register_file[7][0] , \register_file[6][7] ,
         \register_file[6][6] , \register_file[6][5] , \register_file[6][4] ,
         \register_file[6][3] , \register_file[6][2] , \register_file[6][1] ,
         \register_file[6][0] , \register_file[5][7] , \register_file[5][6] ,
         \register_file[5][5] , \register_file[5][4] , \register_file[5][3] ,
         \register_file[5][2] , \register_file[5][1] , \register_file[5][0] ,
         \register_file[4][7] , \register_file[4][6] , \register_file[4][5] ,
         \register_file[4][4] , \register_file[4][3] , \register_file[4][2] ,
         \register_file[4][1] , \register_file[4][0] , N36, N37, N38, N39, N40,
         N41, N42, N43, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193, n194, n195, n196, n197, n198, n199, n200, n201, n202,
         n203, n204, n205, n206, n207, n208, n209, n210, n211, n212, n213,
         n214, n215, n216, n217, n218, n219, n220, n221, n222, n223, n224,
         n225, n226, n227, n228, n229, n230, n231, n232, n233, n234, n235,
         n236, n237, n238, n239, n240, n241, n242, n243, n244, n245, n246,
         n247, n248, n249, n250, n251, n252, n253, n254, n255, n256, n257,
         n258, n259, n260, n261, n262, n263, n264, n265, n266, n267, n268,
         n269, n270, n271, n272, n273, n274, n275, n276, n277, n278, n279,
         n280, n281, n282, n283, n284, n285, n286, n287, n288, n289, n290,
         n291, n292, n293, n294, n295, n296, n297, n298, n299, n300, n301,
         n302, n303, n304, n305, n306, n307, n308, n309, n310, n311, n312,
         n313, n314, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n315, n316, n317, n318, n319, n320, n321, n322, n323,
         n324, n325, n326, n327, n328, n329, n330, n331, n332, n333, n334,
         n335, n336, n337, n338, n339, n340, n341, n342, n343, n344, n345,
         n346, n347, n348, n349, n350, n351, n352, n353, n354, n355, n356,
         n357, n358, n359, n360, n361, n362, n363, n364, n365, n366, n367,
         n371, n372, n373;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign N14 = Address[3];
  assign test_so2 = \register_file[15][7] ;
  assign test_so1 = \register_file[6][2] ;

  SDFFRQX2M \register_file_reg[13][7]  ( .D(n298), .SI(\register_file[13][6] ), 
        .SE(test_se), .CK(CLK), .RN(n351), .Q(\register_file[13][7] ) );
  SDFFRQX2M \register_file_reg[13][6]  ( .D(n297), .SI(\register_file[13][5] ), 
        .SE(n371), .CK(CLK), .RN(n351), .Q(\register_file[13][6] ) );
  SDFFRQX2M \register_file_reg[13][5]  ( .D(n296), .SI(\register_file[13][4] ), 
        .SE(n373), .CK(CLK), .RN(n351), .Q(\register_file[13][5] ) );
  SDFFRQX2M \register_file_reg[13][4]  ( .D(n295), .SI(\register_file[13][3] ), 
        .SE(n372), .CK(CLK), .RN(n351), .Q(\register_file[13][4] ) );
  SDFFRQX2M \register_file_reg[13][3]  ( .D(n294), .SI(\register_file[13][2] ), 
        .SE(n371), .CK(CLK), .RN(n351), .Q(\register_file[13][3] ) );
  SDFFRQX2M \register_file_reg[13][2]  ( .D(n293), .SI(\register_file[13][1] ), 
        .SE(n373), .CK(CLK), .RN(n351), .Q(\register_file[13][2] ) );
  SDFFRQX2M \register_file_reg[13][1]  ( .D(n292), .SI(\register_file[13][0] ), 
        .SE(n372), .CK(CLK), .RN(n351), .Q(\register_file[13][1] ) );
  SDFFRQX2M \register_file_reg[13][0]  ( .D(n291), .SI(\register_file[12][7] ), 
        .SE(test_se), .CK(CLK), .RN(n351), .Q(\register_file[13][0] ) );
  SDFFRQX2M \register_file_reg[9][7]  ( .D(n266), .SI(\register_file[9][6] ), 
        .SE(n371), .CK(CLK), .RN(n349), .Q(\register_file[9][7] ) );
  SDFFRQX2M \register_file_reg[9][6]  ( .D(n265), .SI(\register_file[9][5] ), 
        .SE(n373), .CK(CLK), .RN(n349), .Q(\register_file[9][6] ) );
  SDFFRQX2M \register_file_reg[9][5]  ( .D(n264), .SI(\register_file[9][4] ), 
        .SE(n372), .CK(CLK), .RN(n349), .Q(\register_file[9][5] ) );
  SDFFRQX2M \register_file_reg[9][4]  ( .D(n263), .SI(\register_file[9][3] ), 
        .SE(test_se), .CK(CLK), .RN(n349), .Q(\register_file[9][4] ) );
  SDFFRQX2M \register_file_reg[9][3]  ( .D(n262), .SI(\register_file[9][2] ), 
        .SE(n371), .CK(CLK), .RN(n349), .Q(\register_file[9][3] ) );
  SDFFRQX2M \register_file_reg[9][2]  ( .D(n261), .SI(\register_file[9][1] ), 
        .SE(n373), .CK(CLK), .RN(n349), .Q(\register_file[9][2] ) );
  SDFFRQX2M \register_file_reg[9][1]  ( .D(n260), .SI(\register_file[9][0] ), 
        .SE(n372), .CK(CLK), .RN(n349), .Q(\register_file[9][1] ) );
  SDFFRQX2M \register_file_reg[9][0]  ( .D(n259), .SI(\register_file[8][7] ), 
        .SE(test_se), .CK(CLK), .RN(n348), .Q(\register_file[9][0] ) );
  SDFFRQX2M \register_file_reg[5][7]  ( .D(n234), .SI(\register_file[5][6] ), 
        .SE(n371), .CK(CLK), .RN(n347), .Q(\register_file[5][7] ) );
  SDFFRQX2M \register_file_reg[5][6]  ( .D(n233), .SI(\register_file[5][5] ), 
        .SE(n373), .CK(CLK), .RN(n347), .Q(\register_file[5][6] ) );
  SDFFRQX2M \register_file_reg[5][5]  ( .D(n232), .SI(\register_file[5][4] ), 
        .SE(n372), .CK(CLK), .RN(n346), .Q(\register_file[5][5] ) );
  SDFFRQX2M \register_file_reg[5][4]  ( .D(n231), .SI(\register_file[5][3] ), 
        .SE(test_se), .CK(CLK), .RN(n346), .Q(\register_file[5][4] ) );
  SDFFRQX2M \register_file_reg[5][3]  ( .D(n230), .SI(\register_file[5][2] ), 
        .SE(n371), .CK(CLK), .RN(n346), .Q(\register_file[5][3] ) );
  SDFFRQX2M \register_file_reg[5][2]  ( .D(n229), .SI(\register_file[5][1] ), 
        .SE(n373), .CK(CLK), .RN(n346), .Q(\register_file[5][2] ) );
  SDFFRQX2M \register_file_reg[5][1]  ( .D(n228), .SI(\register_file[5][0] ), 
        .SE(n372), .CK(CLK), .RN(n346), .Q(\register_file[5][1] ) );
  SDFFRQX2M \register_file_reg[5][0]  ( .D(n227), .SI(\register_file[4][7] ), 
        .SE(test_se), .CK(CLK), .RN(n346), .Q(\register_file[5][0] ) );
  SDFFRQX2M \register_file_reg[15][7]  ( .D(n314), .SI(\register_file[15][6] ), 
        .SE(n371), .CK(CLK), .RN(n343), .Q(\register_file[15][7] ) );
  SDFFRQX2M \register_file_reg[15][6]  ( .D(n313), .SI(\register_file[15][5] ), 
        .SE(n373), .CK(CLK), .RN(n352), .Q(\register_file[15][6] ) );
  SDFFRQX2M \register_file_reg[15][5]  ( .D(n312), .SI(\register_file[15][4] ), 
        .SE(n372), .CK(CLK), .RN(n352), .Q(\register_file[15][5] ) );
  SDFFRQX2M \register_file_reg[15][4]  ( .D(n311), .SI(\register_file[15][3] ), 
        .SE(test_se), .CK(CLK), .RN(n352), .Q(\register_file[15][4] ) );
  SDFFRQX2M \register_file_reg[15][3]  ( .D(n310), .SI(\register_file[15][2] ), 
        .SE(n371), .CK(CLK), .RN(n352), .Q(\register_file[15][3] ) );
  SDFFRQX2M \register_file_reg[15][2]  ( .D(n309), .SI(\register_file[15][1] ), 
        .SE(n373), .CK(CLK), .RN(n352), .Q(\register_file[15][2] ) );
  SDFFRQX2M \register_file_reg[15][1]  ( .D(n308), .SI(\register_file[15][0] ), 
        .SE(n372), .CK(CLK), .RN(n352), .Q(\register_file[15][1] ) );
  SDFFRQX2M \register_file_reg[15][0]  ( .D(n307), .SI(\register_file[14][7] ), 
        .SE(test_se), .CK(CLK), .RN(n352), .Q(\register_file[15][0] ) );
  SDFFRQX2M \register_file_reg[11][7]  ( .D(n282), .SI(\register_file[11][6] ), 
        .SE(n371), .CK(CLK), .RN(n350), .Q(\register_file[11][7] ) );
  SDFFRQX2M \register_file_reg[11][6]  ( .D(n281), .SI(\register_file[11][5] ), 
        .SE(n373), .CK(CLK), .RN(n350), .Q(\register_file[11][6] ) );
  SDFFRQX2M \register_file_reg[11][5]  ( .D(n280), .SI(\register_file[11][4] ), 
        .SE(n372), .CK(CLK), .RN(n350), .Q(\register_file[11][5] ) );
  SDFFRQX2M \register_file_reg[11][4]  ( .D(n279), .SI(\register_file[11][3] ), 
        .SE(test_se), .CK(CLK), .RN(n350), .Q(\register_file[11][4] ) );
  SDFFRQX2M \register_file_reg[11][3]  ( .D(n278), .SI(\register_file[11][2] ), 
        .SE(n371), .CK(CLK), .RN(n350), .Q(\register_file[11][3] ) );
  SDFFRQX2M \register_file_reg[11][2]  ( .D(n277), .SI(\register_file[11][1] ), 
        .SE(n373), .CK(CLK), .RN(n350), .Q(\register_file[11][2] ) );
  SDFFRQX2M \register_file_reg[11][1]  ( .D(n276), .SI(\register_file[11][0] ), 
        .SE(n372), .CK(CLK), .RN(n350), .Q(\register_file[11][1] ) );
  SDFFRQX2M \register_file_reg[11][0]  ( .D(n275), .SI(\register_file[10][7] ), 
        .SE(test_se), .CK(CLK), .RN(n350), .Q(\register_file[11][0] ) );
  SDFFRQX2M \register_file_reg[7][7]  ( .D(n250), .SI(\register_file[7][6] ), 
        .SE(n371), .CK(CLK), .RN(n348), .Q(\register_file[7][7] ) );
  SDFFRQX2M \register_file_reg[7][6]  ( .D(n249), .SI(\register_file[7][5] ), 
        .SE(n373), .CK(CLK), .RN(n348), .Q(\register_file[7][6] ) );
  SDFFRQX2M \register_file_reg[7][5]  ( .D(n248), .SI(\register_file[7][4] ), 
        .SE(n372), .CK(CLK), .RN(n348), .Q(\register_file[7][5] ) );
  SDFFRQX2M \register_file_reg[7][4]  ( .D(n247), .SI(\register_file[7][3] ), 
        .SE(test_se), .CK(CLK), .RN(n348), .Q(\register_file[7][4] ) );
  SDFFRQX2M \register_file_reg[7][3]  ( .D(n246), .SI(\register_file[7][2] ), 
        .SE(n371), .CK(CLK), .RN(n348), .Q(\register_file[7][3] ) );
  SDFFRQX2M \register_file_reg[7][2]  ( .D(n245), .SI(\register_file[7][1] ), 
        .SE(n373), .CK(CLK), .RN(n347), .Q(\register_file[7][2] ) );
  SDFFRQX2M \register_file_reg[7][1]  ( .D(n244), .SI(\register_file[7][0] ), 
        .SE(n372), .CK(CLK), .RN(n347), .Q(\register_file[7][1] ) );
  SDFFRQX2M \register_file_reg[7][0]  ( .D(n243), .SI(\register_file[6][7] ), 
        .SE(test_se), .CK(CLK), .RN(n347), .Q(\register_file[7][0] ) );
  SDFFRQX2M \register_file_reg[14][7]  ( .D(n306), .SI(\register_file[14][6] ), 
        .SE(n371), .CK(CLK), .RN(n352), .Q(\register_file[14][7] ) );
  SDFFRQX2M \register_file_reg[14][6]  ( .D(n305), .SI(\register_file[14][5] ), 
        .SE(n373), .CK(CLK), .RN(n352), .Q(\register_file[14][6] ) );
  SDFFRQX2M \register_file_reg[14][5]  ( .D(n304), .SI(\register_file[14][4] ), 
        .SE(n372), .CK(CLK), .RN(n352), .Q(\register_file[14][5] ) );
  SDFFRQX2M \register_file_reg[14][4]  ( .D(n303), .SI(\register_file[14][3] ), 
        .SE(test_se), .CK(CLK), .RN(n352), .Q(\register_file[14][4] ) );
  SDFFRQX2M \register_file_reg[14][3]  ( .D(n302), .SI(\register_file[14][2] ), 
        .SE(n371), .CK(CLK), .RN(n352), .Q(\register_file[14][3] ) );
  SDFFRQX2M \register_file_reg[14][2]  ( .D(n301), .SI(\register_file[14][1] ), 
        .SE(n373), .CK(CLK), .RN(n351), .Q(\register_file[14][2] ) );
  SDFFRQX2M \register_file_reg[14][1]  ( .D(n300), .SI(\register_file[14][0] ), 
        .SE(n372), .CK(CLK), .RN(n351), .Q(\register_file[14][1] ) );
  SDFFRQX2M \register_file_reg[14][0]  ( .D(n299), .SI(\register_file[13][7] ), 
        .SE(test_se), .CK(CLK), .RN(n351), .Q(\register_file[14][0] ) );
  SDFFRQX2M \register_file_reg[10][7]  ( .D(n274), .SI(\register_file[10][6] ), 
        .SE(n371), .CK(CLK), .RN(n350), .Q(\register_file[10][7] ) );
  SDFFRQX2M \register_file_reg[10][6]  ( .D(n273), .SI(\register_file[10][5] ), 
        .SE(n373), .CK(CLK), .RN(n349), .Q(\register_file[10][6] ) );
  SDFFRQX2M \register_file_reg[10][5]  ( .D(n272), .SI(\register_file[10][4] ), 
        .SE(n372), .CK(CLK), .RN(n349), .Q(\register_file[10][5] ) );
  SDFFRQX2M \register_file_reg[10][4]  ( .D(n271), .SI(\register_file[10][3] ), 
        .SE(test_se), .CK(CLK), .RN(n349), .Q(\register_file[10][4] ) );
  SDFFRQX2M \register_file_reg[10][3]  ( .D(n270), .SI(\register_file[10][2] ), 
        .SE(n371), .CK(CLK), .RN(n349), .Q(\register_file[10][3] ) );
  SDFFRQX2M \register_file_reg[10][2]  ( .D(n269), .SI(\register_file[10][1] ), 
        .SE(n373), .CK(CLK), .RN(n349), .Q(\register_file[10][2] ) );
  SDFFRQX2M \register_file_reg[10][1]  ( .D(n268), .SI(\register_file[10][0] ), 
        .SE(n372), .CK(CLK), .RN(n349), .Q(\register_file[10][1] ) );
  SDFFRQX2M \register_file_reg[10][0]  ( .D(n267), .SI(\register_file[9][7] ), 
        .SE(test_se), .CK(CLK), .RN(n349), .Q(\register_file[10][0] ) );
  SDFFRQX2M \register_file_reg[6][7]  ( .D(n242), .SI(\register_file[6][6] ), 
        .SE(n371), .CK(CLK), .RN(n347), .Q(\register_file[6][7] ) );
  SDFFRQX2M \register_file_reg[6][6]  ( .D(n241), .SI(\register_file[6][5] ), 
        .SE(n373), .CK(CLK), .RN(n347), .Q(\register_file[6][6] ) );
  SDFFRQX2M \register_file_reg[6][5]  ( .D(n240), .SI(\register_file[6][4] ), 
        .SE(n372), .CK(CLK), .RN(n347), .Q(\register_file[6][5] ) );
  SDFFRQX2M \register_file_reg[6][4]  ( .D(n239), .SI(\register_file[6][3] ), 
        .SE(test_se), .CK(CLK), .RN(n347), .Q(\register_file[6][4] ) );
  SDFFRQX2M \register_file_reg[6][3]  ( .D(n238), .SI(test_si2), .SE(n371), 
        .CK(CLK), .RN(n347), .Q(\register_file[6][3] ) );
  SDFFRQX2M \register_file_reg[6][2]  ( .D(n237), .SI(\register_file[6][1] ), 
        .SE(n373), .CK(CLK), .RN(n347), .Q(\register_file[6][2] ) );
  SDFFRQX2M \register_file_reg[6][1]  ( .D(n236), .SI(\register_file[6][0] ), 
        .SE(n372), .CK(CLK), .RN(n347), .Q(\register_file[6][1] ) );
  SDFFRQX2M \register_file_reg[6][0]  ( .D(n235), .SI(\register_file[5][7] ), 
        .SE(test_se), .CK(CLK), .RN(n347), .Q(\register_file[6][0] ) );
  SDFFRQX2M \register_file_reg[12][7]  ( .D(n290), .SI(\register_file[12][6] ), 
        .SE(n371), .CK(CLK), .RN(n351), .Q(\register_file[12][7] ) );
  SDFFRQX2M \register_file_reg[12][6]  ( .D(n289), .SI(\register_file[12][5] ), 
        .SE(n373), .CK(CLK), .RN(n351), .Q(\register_file[12][6] ) );
  SDFFRQX2M \register_file_reg[12][5]  ( .D(n288), .SI(\register_file[12][4] ), 
        .SE(n372), .CK(CLK), .RN(n351), .Q(\register_file[12][5] ) );
  SDFFRQX2M \register_file_reg[12][4]  ( .D(n287), .SI(\register_file[12][3] ), 
        .SE(test_se), .CK(CLK), .RN(n350), .Q(\register_file[12][4] ) );
  SDFFRQX2M \register_file_reg[12][3]  ( .D(n286), .SI(\register_file[12][2] ), 
        .SE(test_se), .CK(CLK), .RN(n350), .Q(\register_file[12][3] ) );
  SDFFRQX2M \register_file_reg[12][2]  ( .D(n285), .SI(\register_file[12][1] ), 
        .SE(n371), .CK(CLK), .RN(n350), .Q(\register_file[12][2] ) );
  SDFFRQX2M \register_file_reg[12][1]  ( .D(n284), .SI(\register_file[12][0] ), 
        .SE(n373), .CK(CLK), .RN(n350), .Q(\register_file[12][1] ) );
  SDFFRQX2M \register_file_reg[12][0]  ( .D(n283), .SI(\register_file[11][7] ), 
        .SE(n372), .CK(CLK), .RN(n350), .Q(\register_file[12][0] ) );
  SDFFRQX2M \register_file_reg[8][7]  ( .D(n258), .SI(\register_file[8][6] ), 
        .SE(test_se), .CK(CLK), .RN(n348), .Q(\register_file[8][7] ) );
  SDFFRQX2M \register_file_reg[8][6]  ( .D(n257), .SI(\register_file[8][5] ), 
        .SE(n371), .CK(CLK), .RN(n348), .Q(\register_file[8][6] ) );
  SDFFRQX2M \register_file_reg[8][5]  ( .D(n256), .SI(\register_file[8][4] ), 
        .SE(n373), .CK(CLK), .RN(n348), .Q(\register_file[8][5] ) );
  SDFFRQX2M \register_file_reg[8][4]  ( .D(n255), .SI(\register_file[8][3] ), 
        .SE(n372), .CK(CLK), .RN(n348), .Q(\register_file[8][4] ) );
  SDFFRQX2M \register_file_reg[8][3]  ( .D(n254), .SI(\register_file[8][2] ), 
        .SE(test_se), .CK(CLK), .RN(n348), .Q(\register_file[8][3] ) );
  SDFFRQX2M \register_file_reg[8][2]  ( .D(n253), .SI(\register_file[8][1] ), 
        .SE(n371), .CK(CLK), .RN(n348), .Q(\register_file[8][2] ) );
  SDFFRQX2M \register_file_reg[8][1]  ( .D(n252), .SI(\register_file[8][0] ), 
        .SE(n373), .CK(CLK), .RN(n348), .Q(\register_file[8][1] ) );
  SDFFRQX2M \register_file_reg[8][0]  ( .D(n251), .SI(\register_file[7][7] ), 
        .SE(n372), .CK(CLK), .RN(n348), .Q(\register_file[8][0] ) );
  SDFFRQX2M \register_file_reg[4][7]  ( .D(n226), .SI(\register_file[4][6] ), 
        .SE(test_se), .CK(CLK), .RN(n346), .Q(\register_file[4][7] ) );
  SDFFRQX2M \register_file_reg[4][6]  ( .D(n225), .SI(\register_file[4][5] ), 
        .SE(n371), .CK(CLK), .RN(n346), .Q(\register_file[4][6] ) );
  SDFFRQX2M \register_file_reg[4][5]  ( .D(n224), .SI(\register_file[4][4] ), 
        .SE(n373), .CK(CLK), .RN(n346), .Q(\register_file[4][5] ) );
  SDFFRQX2M \register_file_reg[4][4]  ( .D(n223), .SI(\register_file[4][3] ), 
        .SE(n372), .CK(CLK), .RN(n346), .Q(\register_file[4][4] ) );
  SDFFRQX2M \register_file_reg[4][3]  ( .D(n222), .SI(\register_file[4][2] ), 
        .SE(test_se), .CK(CLK), .RN(n346), .Q(\register_file[4][3] ) );
  SDFFRQX2M \register_file_reg[4][2]  ( .D(n221), .SI(\register_file[4][1] ), 
        .SE(n371), .CK(CLK), .RN(n346), .Q(\register_file[4][2] ) );
  SDFFRQX2M \register_file_reg[4][1]  ( .D(n220), .SI(\register_file[4][0] ), 
        .SE(n373), .CK(CLK), .RN(n346), .Q(\register_file[4][1] ) );
  SDFFRQX2M \register_file_reg[4][0]  ( .D(n219), .SI(REG3[7]), .SE(n372), 
        .CK(CLK), .RN(n346), .Q(\register_file[4][0] ) );
  SDFFRQX2M \RdData_reg[7]  ( .D(n186), .SI(RdData[6]), .SE(test_se), .CK(CLK), 
        .RN(n343), .Q(RdData[7]) );
  SDFFRQX2M \RdData_reg[6]  ( .D(n185), .SI(RdData[5]), .SE(n371), .CK(CLK), 
        .RN(n344), .Q(RdData[6]) );
  SDFFRQX2M \RdData_reg[5]  ( .D(n184), .SI(RdData[4]), .SE(n373), .CK(CLK), 
        .RN(n343), .Q(RdData[5]) );
  SDFFRQX2M \RdData_reg[4]  ( .D(n183), .SI(RdData[3]), .SE(n372), .CK(CLK), 
        .RN(n343), .Q(RdData[4]) );
  SDFFRQX2M \RdData_reg[3]  ( .D(n182), .SI(RdData[2]), .SE(test_se), .CK(CLK), 
        .RN(n343), .Q(RdData[3]) );
  SDFFRQX2M \RdData_reg[2]  ( .D(n181), .SI(RdData[1]), .SE(n371), .CK(CLK), 
        .RN(n343), .Q(RdData[2]) );
  SDFFRQX2M \RdData_reg[1]  ( .D(n180), .SI(RdData[0]), .SE(n373), .CK(CLK), 
        .RN(n343), .Q(RdData[1]) );
  SDFFRQX2M \RdData_reg[0]  ( .D(n179), .SI(RdData_Valid), .SE(n372), .CK(CLK), 
        .RN(n343), .Q(RdData[0]) );
  SDFFRQX2M \register_file_reg[1][6]  ( .D(n201), .SI(REG1[5]), .SE(test_se), 
        .CK(CLK), .RN(n344), .Q(REG1[6]) );
  SDFFRQX2M \register_file_reg[0][7]  ( .D(n194), .SI(REG0[6]), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(REG0[7]) );
  SDFFRQX2M \register_file_reg[0][6]  ( .D(n193), .SI(REG0[5]), .SE(n373), 
        .CK(CLK), .RN(n344), .Q(REG0[6]) );
  SDFFRQX2M \register_file_reg[0][5]  ( .D(n192), .SI(REG0[4]), .SE(n372), 
        .CK(CLK), .RN(n344), .Q(REG0[5]) );
  SDFFRQX2M \register_file_reg[0][4]  ( .D(n191), .SI(REG0[3]), .SE(test_se), 
        .CK(CLK), .RN(n344), .Q(REG0[4]) );
  SDFFRQX2M \register_file_reg[0][3]  ( .D(n190), .SI(REG0[2]), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(REG0[3]) );
  SDFFRQX2M \register_file_reg[0][2]  ( .D(n189), .SI(REG0[1]), .SE(n373), 
        .CK(CLK), .RN(n344), .Q(REG0[2]) );
  SDFFRQX2M \register_file_reg[0][1]  ( .D(n188), .SI(REG0[0]), .SE(n372), 
        .CK(CLK), .RN(n343), .Q(REG0[1]) );
  SDFFRQX2M \register_file_reg[0][0]  ( .D(n187), .SI(RdData[7]), .SE(test_se), 
        .CK(CLK), .RN(n343), .Q(REG0[0]) );
  SDFFRQX2M \register_file_reg[2][1]  ( .D(n204), .SI(REG2[0]), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(REG2[1]) );
  SDFFSQX2M \register_file_reg[2][0]  ( .D(n203), .SI(REG1[7]), .SE(n373), 
        .CK(CLK), .SN(n343), .Q(REG2[0]) );
  SDFFRQX2M \register_file_reg[1][7]  ( .D(n202), .SI(REG1[6]), .SE(n373), 
        .CK(CLK), .RN(n344), .Q(REG1[7]) );
  SDFFRQX2M \register_file_reg[1][1]  ( .D(n196), .SI(REG1[0]), .SE(n372), 
        .CK(CLK), .RN(n344), .Q(REG1[1]) );
  SDFFRQX2M \register_file_reg[1][5]  ( .D(n200), .SI(REG1[4]), .SE(test_se), 
        .CK(CLK), .RN(n345), .Q(REG1[5]) );
  SDFFRQX2M \register_file_reg[1][4]  ( .D(n199), .SI(REG1[3]), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(REG1[4]) );
  SDFFRQX2M \register_file_reg[1][3]  ( .D(n198), .SI(REG1[2]), .SE(n373), 
        .CK(CLK), .RN(n344), .Q(REG1[3]) );
  SDFFRQX2M \register_file_reg[1][2]  ( .D(n197), .SI(REG1[1]), .SE(n372), 
        .CK(CLK), .RN(n344), .Q(REG1[2]) );
  SDFFRQX2M \register_file_reg[1][0]  ( .D(n195), .SI(REG0[7]), .SE(test_se), 
        .CK(CLK), .RN(n344), .Q(REG1[0]) );
  SDFFRQX2M \register_file_reg[3][0]  ( .D(n211), .SI(REG2[7]), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(REG3[0]) );
  SDFFRQX2M RdData_Valid_reg ( .D(n178), .SI(test_si1), .SE(n373), .CK(CLK), 
        .RN(n347), .Q(RdData_Valid) );
  SDFFSQX2M \register_file_reg[3][5]  ( .D(n216), .SI(REG3[4]), .SE(n372), 
        .CK(CLK), .SN(n343), .Q(REG3[5]) );
  SDFFRQX2M \register_file_reg[3][3]  ( .D(n214), .SI(REG3[2]), .SE(n372), 
        .CK(CLK), .RN(n345), .Q(REG3[3]) );
  SDFFRQX2M \register_file_reg[3][4]  ( .D(n215), .SI(REG3[3]), .SE(test_se), 
        .CK(CLK), .RN(n345), .Q(REG3[4]) );
  SDFFRQX2M \register_file_reg[3][7]  ( .D(n218), .SI(REG3[6]), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(REG3[7]) );
  SDFFRQX2M \register_file_reg[3][6]  ( .D(n217), .SI(REG3[5]), .SE(n373), 
        .CK(CLK), .RN(n345), .Q(REG3[6]) );
  SDFFRQX2M \register_file_reg[3][2]  ( .D(n213), .SI(REG3[1]), .SE(n372), 
        .CK(CLK), .RN(n345), .Q(REG3[2]) );
  SDFFRQX2M \register_file_reg[3][1]  ( .D(n212), .SI(REG3[0]), .SE(test_se), 
        .CK(CLK), .RN(n345), .Q(REG3[1]) );
  SDFFRQX2M \register_file_reg[2][4]  ( .D(n207), .SI(REG2[3]), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(REG2[4]) );
  SDFFRQX2M \register_file_reg[2][5]  ( .D(n208), .SI(REG2[4]), .SE(n373), 
        .CK(CLK), .RN(n345), .Q(REG2[5]) );
  SDFFRQX2M \register_file_reg[2][6]  ( .D(n209), .SI(REG2[5]), .SE(n372), 
        .CK(CLK), .RN(n345), .Q(REG2[6]) );
  SDFFRQX2M \register_file_reg[2][2]  ( .D(n205), .SI(REG2[1]), .SE(test_se), 
        .CK(CLK), .RN(n345), .Q(REG2[2]) );
  SDFFRQX2M \register_file_reg[2][3]  ( .D(n206), .SI(REG2[2]), .SE(test_se), 
        .CK(CLK), .RN(n345), .Q(REG2[3]) );
  SDFFSQX1M \register_file_reg[2][7]  ( .D(n210), .SI(REG2[6]), .SE(n371), 
        .CK(CLK), .SN(RST), .Q(REG2[7]) );
  NOR2X2M U141 ( .A(n342), .B(N13), .Y(n158) );
  NOR2X2M U142 ( .A(N12), .B(N13), .Y(n153) );
  INVX2M U143 ( .A(WrData[2]), .Y(n365) );
  INVX2M U144 ( .A(WrData[6]), .Y(n361) );
  INVX2M U145 ( .A(n338), .Y(n339) );
  INVX2M U146 ( .A(n336), .Y(n337) );
  INVX2M U147 ( .A(n338), .Y(n340) );
  BUFX2M U148 ( .A(n341), .Y(n338) );
  BUFX2M U149 ( .A(n342), .Y(n336) );
  NAND2X2M U150 ( .A(n158), .B(n154), .Y(n157) );
  NAND2X2M U151 ( .A(n158), .B(n156), .Y(n159) );
  NAND2X2M U152 ( .A(n161), .B(n154), .Y(n160) );
  NAND2X2M U153 ( .A(n161), .B(n156), .Y(n162) );
  NAND2X2M U154 ( .A(n164), .B(n154), .Y(n163) );
  NAND2X2M U155 ( .A(n164), .B(n156), .Y(n166) );
  NAND2X2M U156 ( .A(n168), .B(n161), .Y(n173) );
  NAND2X2M U157 ( .A(n170), .B(n161), .Y(n174) );
  NAND2X2M U158 ( .A(n168), .B(n164), .Y(n175) );
  NAND2X2M U159 ( .A(n170), .B(n164), .Y(n177) );
  NAND2X2M U160 ( .A(n156), .B(n153), .Y(n155) );
  NAND2X2M U161 ( .A(n168), .B(n153), .Y(n167) );
  NAND2X2M U162 ( .A(n170), .B(n153), .Y(n169) );
  NAND2X2M U163 ( .A(n168), .B(n158), .Y(n171) );
  NAND2X2M U164 ( .A(n170), .B(n158), .Y(n172) );
  NAND2X2M U165 ( .A(n153), .B(n154), .Y(n152) );
  AND2X2M U166 ( .A(n165), .B(n339), .Y(n156) );
  AND2X2M U167 ( .A(n176), .B(n339), .Y(n170) );
  INVX2M U168 ( .A(n151), .Y(n358) );
  NOR2BX2M U169 ( .AN(n150), .B(N14), .Y(n165) );
  AND2X2M U170 ( .A(n165), .B(n341), .Y(n154) );
  AND2X2M U171 ( .A(N13), .B(n342), .Y(n161) );
  AND2X2M U172 ( .A(N13), .B(N12), .Y(n164) );
  AND2X2M U173 ( .A(n176), .B(n341), .Y(n168) );
  AND2X2M U174 ( .A(N14), .B(n150), .Y(n176) );
  NAND2X2M U175 ( .A(RdEn), .B(n359), .Y(n151) );
  NOR2X2M U176 ( .A(n359), .B(RdEn), .Y(n150) );
  BUFX2M U177 ( .A(n357), .Y(n344) );
  BUFX2M U178 ( .A(n356), .Y(n345) );
  BUFX2M U179 ( .A(n356), .Y(n346) );
  BUFX2M U180 ( .A(n355), .Y(n347) );
  BUFX2M U181 ( .A(n355), .Y(n348) );
  BUFX2M U182 ( .A(n354), .Y(n349) );
  BUFX2M U183 ( .A(n354), .Y(n350) );
  BUFX2M U184 ( .A(n353), .Y(n351) );
  BUFX2M U185 ( .A(n357), .Y(n343) );
  BUFX2M U186 ( .A(n353), .Y(n352) );
  INVX2M U187 ( .A(N12), .Y(n342) );
  INVX2M U188 ( .A(N11), .Y(n341) );
  INVX2M U189 ( .A(WrData[0]), .Y(n367) );
  INVX2M U190 ( .A(WrData[1]), .Y(n366) );
  INVX2M U191 ( .A(WrData[3]), .Y(n364) );
  INVX2M U192 ( .A(WrData[4]), .Y(n363) );
  INVX2M U193 ( .A(WrData[5]), .Y(n362) );
  INVX2M U194 ( .A(WrData[7]), .Y(n360) );
  INVX2M U195 ( .A(WrEn), .Y(n359) );
  BUFX2M U196 ( .A(RST), .Y(n356) );
  BUFX2M U197 ( .A(RST), .Y(n355) );
  BUFX2M U198 ( .A(RST), .Y(n354) );
  BUFX2M U199 ( .A(RST), .Y(n353) );
  BUFX2M U200 ( .A(RST), .Y(n357) );
  OAI2BB2X1M U201 ( .B0(n152), .B1(n367), .A0N(REG0[0]), .A1N(n152), .Y(n187)
         );
  OAI2BB2X1M U202 ( .B0(n152), .B1(n366), .A0N(REG0[1]), .A1N(n152), .Y(n188)
         );
  OAI2BB2X1M U203 ( .B0(n152), .B1(n365), .A0N(REG0[2]), .A1N(n152), .Y(n189)
         );
  OAI2BB2X1M U204 ( .B0(n152), .B1(n364), .A0N(REG0[3]), .A1N(n152), .Y(n190)
         );
  OAI2BB2X1M U205 ( .B0(n152), .B1(n363), .A0N(REG0[4]), .A1N(n152), .Y(n191)
         );
  OAI2BB2X1M U206 ( .B0(n152), .B1(n362), .A0N(REG0[5]), .A1N(n152), .Y(n192)
         );
  OAI2BB2X1M U207 ( .B0(n152), .B1(n361), .A0N(REG0[6]), .A1N(n152), .Y(n193)
         );
  OAI2BB2X1M U208 ( .B0(n152), .B1(n360), .A0N(REG0[7]), .A1N(n152), .Y(n194)
         );
  OAI2BB2X1M U209 ( .B0(n366), .B1(n157), .A0N(REG2[1]), .A1N(n157), .Y(n204)
         );
  OAI2BB2X1M U210 ( .B0(n365), .B1(n157), .A0N(REG2[2]), .A1N(n157), .Y(n205)
         );
  OAI2BB2X1M U211 ( .B0(n364), .B1(n157), .A0N(REG2[3]), .A1N(n157), .Y(n206)
         );
  OAI2BB2X1M U212 ( .B0(n363), .B1(n157), .A0N(REG2[4]), .A1N(n157), .Y(n207)
         );
  OAI2BB2X1M U213 ( .B0(n362), .B1(n157), .A0N(REG2[5]), .A1N(n157), .Y(n208)
         );
  OAI2BB2X1M U214 ( .B0(n361), .B1(n157), .A0N(REG2[6]), .A1N(n157), .Y(n209)
         );
  OAI2BB2X1M U215 ( .B0(n367), .B1(n159), .A0N(REG3[0]), .A1N(n159), .Y(n211)
         );
  OAI2BB2X1M U216 ( .B0(n366), .B1(n159), .A0N(REG3[1]), .A1N(n159), .Y(n212)
         );
  OAI2BB2X1M U217 ( .B0(n365), .B1(n159), .A0N(REG3[2]), .A1N(n159), .Y(n213)
         );
  OAI2BB2X1M U218 ( .B0(n364), .B1(n159), .A0N(REG3[3]), .A1N(n159), .Y(n214)
         );
  OAI2BB2X1M U219 ( .B0(n363), .B1(n159), .A0N(REG3[4]), .A1N(n159), .Y(n215)
         );
  OAI2BB2X1M U220 ( .B0(n361), .B1(n159), .A0N(REG3[6]), .A1N(n159), .Y(n217)
         );
  OAI2BB2X1M U221 ( .B0(n360), .B1(n159), .A0N(REG3[7]), .A1N(n159), .Y(n218)
         );
  OAI2BB2X1M U222 ( .B0(n367), .B1(n155), .A0N(REG1[0]), .A1N(n155), .Y(n195)
         );
  OAI2BB2X1M U223 ( .B0(n366), .B1(n155), .A0N(REG1[1]), .A1N(n155), .Y(n196)
         );
  OAI2BB2X1M U224 ( .B0(n365), .B1(n155), .A0N(REG1[2]), .A1N(n155), .Y(n197)
         );
  OAI2BB2X1M U225 ( .B0(n364), .B1(n155), .A0N(REG1[3]), .A1N(n155), .Y(n198)
         );
  OAI2BB2X1M U226 ( .B0(n363), .B1(n155), .A0N(REG1[4]), .A1N(n155), .Y(n199)
         );
  OAI2BB2X1M U227 ( .B0(n362), .B1(n155), .A0N(REG1[5]), .A1N(n155), .Y(n200)
         );
  OAI2BB2X1M U228 ( .B0(n361), .B1(n155), .A0N(REG1[6]), .A1N(n155), .Y(n201)
         );
  OAI2BB2X1M U229 ( .B0(n360), .B1(n155), .A0N(REG1[7]), .A1N(n155), .Y(n202)
         );
  OAI2BB2X1M U230 ( .B0(n367), .B1(n167), .A0N(\register_file[8][0] ), .A1N(
        n167), .Y(n251) );
  OAI2BB2X1M U231 ( .B0(n366), .B1(n167), .A0N(\register_file[8][1] ), .A1N(
        n167), .Y(n252) );
  OAI2BB2X1M U232 ( .B0(n365), .B1(n167), .A0N(\register_file[8][2] ), .A1N(
        n167), .Y(n253) );
  OAI2BB2X1M U233 ( .B0(n364), .B1(n167), .A0N(\register_file[8][3] ), .A1N(
        n167), .Y(n254) );
  OAI2BB2X1M U234 ( .B0(n363), .B1(n167), .A0N(\register_file[8][4] ), .A1N(
        n167), .Y(n255) );
  OAI2BB2X1M U235 ( .B0(n362), .B1(n167), .A0N(\register_file[8][5] ), .A1N(
        n167), .Y(n256) );
  OAI2BB2X1M U236 ( .B0(n361), .B1(n167), .A0N(\register_file[8][6] ), .A1N(
        n167), .Y(n257) );
  OAI2BB2X1M U237 ( .B0(n360), .B1(n167), .A0N(\register_file[8][7] ), .A1N(
        n167), .Y(n258) );
  OAI2BB2X1M U238 ( .B0(n367), .B1(n169), .A0N(\register_file[9][0] ), .A1N(
        n169), .Y(n259) );
  OAI2BB2X1M U239 ( .B0(n366), .B1(n169), .A0N(\register_file[9][1] ), .A1N(
        n169), .Y(n260) );
  OAI2BB2X1M U240 ( .B0(n365), .B1(n169), .A0N(\register_file[9][2] ), .A1N(
        n169), .Y(n261) );
  OAI2BB2X1M U241 ( .B0(n364), .B1(n169), .A0N(\register_file[9][3] ), .A1N(
        n169), .Y(n262) );
  OAI2BB2X1M U242 ( .B0(n363), .B1(n169), .A0N(\register_file[9][4] ), .A1N(
        n169), .Y(n263) );
  OAI2BB2X1M U243 ( .B0(n362), .B1(n169), .A0N(\register_file[9][5] ), .A1N(
        n169), .Y(n264) );
  OAI2BB2X1M U244 ( .B0(n361), .B1(n169), .A0N(\register_file[9][6] ), .A1N(
        n169), .Y(n265) );
  OAI2BB2X1M U245 ( .B0(n360), .B1(n169), .A0N(\register_file[9][7] ), .A1N(
        n169), .Y(n266) );
  OAI2BB2X1M U246 ( .B0(n367), .B1(n171), .A0N(\register_file[10][0] ), .A1N(
        n171), .Y(n267) );
  OAI2BB2X1M U247 ( .B0(n366), .B1(n171), .A0N(\register_file[10][1] ), .A1N(
        n171), .Y(n268) );
  OAI2BB2X1M U248 ( .B0(n365), .B1(n171), .A0N(\register_file[10][2] ), .A1N(
        n171), .Y(n269) );
  OAI2BB2X1M U249 ( .B0(n364), .B1(n171), .A0N(\register_file[10][3] ), .A1N(
        n171), .Y(n270) );
  OAI2BB2X1M U250 ( .B0(n363), .B1(n171), .A0N(\register_file[10][4] ), .A1N(
        n171), .Y(n271) );
  OAI2BB2X1M U251 ( .B0(n362), .B1(n171), .A0N(\register_file[10][5] ), .A1N(
        n171), .Y(n272) );
  OAI2BB2X1M U252 ( .B0(n361), .B1(n171), .A0N(\register_file[10][6] ), .A1N(
        n171), .Y(n273) );
  OAI2BB2X1M U253 ( .B0(n360), .B1(n171), .A0N(\register_file[10][7] ), .A1N(
        n171), .Y(n274) );
  OAI2BB2X1M U254 ( .B0(n367), .B1(n172), .A0N(\register_file[11][0] ), .A1N(
        n172), .Y(n275) );
  OAI2BB2X1M U255 ( .B0(n366), .B1(n172), .A0N(\register_file[11][1] ), .A1N(
        n172), .Y(n276) );
  OAI2BB2X1M U256 ( .B0(n365), .B1(n172), .A0N(\register_file[11][2] ), .A1N(
        n172), .Y(n277) );
  OAI2BB2X1M U257 ( .B0(n364), .B1(n172), .A0N(\register_file[11][3] ), .A1N(
        n172), .Y(n278) );
  OAI2BB2X1M U258 ( .B0(n363), .B1(n172), .A0N(\register_file[11][4] ), .A1N(
        n172), .Y(n279) );
  OAI2BB2X1M U259 ( .B0(n362), .B1(n172), .A0N(\register_file[11][5] ), .A1N(
        n172), .Y(n280) );
  OAI2BB2X1M U260 ( .B0(n361), .B1(n172), .A0N(\register_file[11][6] ), .A1N(
        n172), .Y(n281) );
  OAI2BB2X1M U261 ( .B0(n360), .B1(n172), .A0N(\register_file[11][7] ), .A1N(
        n172), .Y(n282) );
  OAI2BB2X1M U262 ( .B0(n367), .B1(n157), .A0N(REG2[0]), .A1N(n157), .Y(n203)
         );
  OAI2BB2X1M U263 ( .B0(n360), .B1(n157), .A0N(REG2[7]), .A1N(n157), .Y(n210)
         );
  OAI2BB2X1M U264 ( .B0(n362), .B1(n159), .A0N(REG3[5]), .A1N(n159), .Y(n216)
         );
  OAI2BB2X1M U265 ( .B0(n367), .B1(n160), .A0N(\register_file[4][0] ), .A1N(
        n160), .Y(n219) );
  OAI2BB2X1M U266 ( .B0(n366), .B1(n160), .A0N(\register_file[4][1] ), .A1N(
        n160), .Y(n220) );
  OAI2BB2X1M U267 ( .B0(n365), .B1(n160), .A0N(\register_file[4][2] ), .A1N(
        n160), .Y(n221) );
  OAI2BB2X1M U268 ( .B0(n364), .B1(n160), .A0N(\register_file[4][3] ), .A1N(
        n160), .Y(n222) );
  OAI2BB2X1M U269 ( .B0(n363), .B1(n160), .A0N(\register_file[4][4] ), .A1N(
        n160), .Y(n223) );
  OAI2BB2X1M U270 ( .B0(n362), .B1(n160), .A0N(\register_file[4][5] ), .A1N(
        n160), .Y(n224) );
  OAI2BB2X1M U271 ( .B0(n361), .B1(n160), .A0N(\register_file[4][6] ), .A1N(
        n160), .Y(n225) );
  OAI2BB2X1M U272 ( .B0(n360), .B1(n160), .A0N(\register_file[4][7] ), .A1N(
        n160), .Y(n226) );
  OAI2BB2X1M U273 ( .B0(n367), .B1(n162), .A0N(\register_file[5][0] ), .A1N(
        n162), .Y(n227) );
  OAI2BB2X1M U274 ( .B0(n366), .B1(n162), .A0N(\register_file[5][1] ), .A1N(
        n162), .Y(n228) );
  OAI2BB2X1M U275 ( .B0(n365), .B1(n162), .A0N(\register_file[5][2] ), .A1N(
        n162), .Y(n229) );
  OAI2BB2X1M U276 ( .B0(n364), .B1(n162), .A0N(\register_file[5][3] ), .A1N(
        n162), .Y(n230) );
  OAI2BB2X1M U277 ( .B0(n363), .B1(n162), .A0N(\register_file[5][4] ), .A1N(
        n162), .Y(n231) );
  OAI2BB2X1M U278 ( .B0(n362), .B1(n162), .A0N(\register_file[5][5] ), .A1N(
        n162), .Y(n232) );
  OAI2BB2X1M U279 ( .B0(n361), .B1(n162), .A0N(\register_file[5][6] ), .A1N(
        n162), .Y(n233) );
  OAI2BB2X1M U280 ( .B0(n360), .B1(n162), .A0N(\register_file[5][7] ), .A1N(
        n162), .Y(n234) );
  OAI2BB2X1M U281 ( .B0(n367), .B1(n163), .A0N(\register_file[6][0] ), .A1N(
        n163), .Y(n235) );
  OAI2BB2X1M U282 ( .B0(n366), .B1(n163), .A0N(\register_file[6][1] ), .A1N(
        n163), .Y(n236) );
  OAI2BB2X1M U283 ( .B0(n365), .B1(n163), .A0N(\register_file[6][2] ), .A1N(
        n163), .Y(n237) );
  OAI2BB2X1M U284 ( .B0(n364), .B1(n163), .A0N(\register_file[6][3] ), .A1N(
        n163), .Y(n238) );
  OAI2BB2X1M U285 ( .B0(n363), .B1(n163), .A0N(\register_file[6][4] ), .A1N(
        n163), .Y(n239) );
  OAI2BB2X1M U286 ( .B0(n362), .B1(n163), .A0N(\register_file[6][5] ), .A1N(
        n163), .Y(n240) );
  OAI2BB2X1M U287 ( .B0(n361), .B1(n163), .A0N(\register_file[6][6] ), .A1N(
        n163), .Y(n241) );
  OAI2BB2X1M U288 ( .B0(n360), .B1(n163), .A0N(\register_file[6][7] ), .A1N(
        n163), .Y(n242) );
  OAI2BB2X1M U289 ( .B0(n367), .B1(n166), .A0N(\register_file[7][0] ), .A1N(
        n166), .Y(n243) );
  OAI2BB2X1M U290 ( .B0(n366), .B1(n166), .A0N(\register_file[7][1] ), .A1N(
        n166), .Y(n244) );
  OAI2BB2X1M U291 ( .B0(n365), .B1(n166), .A0N(\register_file[7][2] ), .A1N(
        n166), .Y(n245) );
  OAI2BB2X1M U292 ( .B0(n364), .B1(n166), .A0N(\register_file[7][3] ), .A1N(
        n166), .Y(n246) );
  OAI2BB2X1M U293 ( .B0(n363), .B1(n166), .A0N(\register_file[7][4] ), .A1N(
        n166), .Y(n247) );
  OAI2BB2X1M U294 ( .B0(n362), .B1(n166), .A0N(\register_file[7][5] ), .A1N(
        n166), .Y(n248) );
  OAI2BB2X1M U295 ( .B0(n361), .B1(n166), .A0N(\register_file[7][6] ), .A1N(
        n166), .Y(n249) );
  OAI2BB2X1M U296 ( .B0(n360), .B1(n166), .A0N(\register_file[7][7] ), .A1N(
        n166), .Y(n250) );
  OAI2BB2X1M U297 ( .B0(n367), .B1(n173), .A0N(\register_file[12][0] ), .A1N(
        n173), .Y(n283) );
  OAI2BB2X1M U298 ( .B0(n366), .B1(n173), .A0N(\register_file[12][1] ), .A1N(
        n173), .Y(n284) );
  OAI2BB2X1M U299 ( .B0(n365), .B1(n173), .A0N(\register_file[12][2] ), .A1N(
        n173), .Y(n285) );
  OAI2BB2X1M U300 ( .B0(n364), .B1(n173), .A0N(\register_file[12][3] ), .A1N(
        n173), .Y(n286) );
  OAI2BB2X1M U301 ( .B0(n363), .B1(n173), .A0N(\register_file[12][4] ), .A1N(
        n173), .Y(n287) );
  OAI2BB2X1M U302 ( .B0(n362), .B1(n173), .A0N(\register_file[12][5] ), .A1N(
        n173), .Y(n288) );
  OAI2BB2X1M U303 ( .B0(n361), .B1(n173), .A0N(\register_file[12][6] ), .A1N(
        n173), .Y(n289) );
  OAI2BB2X1M U304 ( .B0(n360), .B1(n173), .A0N(\register_file[12][7] ), .A1N(
        n173), .Y(n290) );
  OAI2BB2X1M U305 ( .B0(n367), .B1(n174), .A0N(\register_file[13][0] ), .A1N(
        n174), .Y(n291) );
  OAI2BB2X1M U306 ( .B0(n366), .B1(n174), .A0N(\register_file[13][1] ), .A1N(
        n174), .Y(n292) );
  OAI2BB2X1M U307 ( .B0(n365), .B1(n174), .A0N(\register_file[13][2] ), .A1N(
        n174), .Y(n293) );
  OAI2BB2X1M U308 ( .B0(n364), .B1(n174), .A0N(\register_file[13][3] ), .A1N(
        n174), .Y(n294) );
  OAI2BB2X1M U309 ( .B0(n363), .B1(n174), .A0N(\register_file[13][4] ), .A1N(
        n174), .Y(n295) );
  OAI2BB2X1M U310 ( .B0(n362), .B1(n174), .A0N(\register_file[13][5] ), .A1N(
        n174), .Y(n296) );
  OAI2BB2X1M U311 ( .B0(n361), .B1(n174), .A0N(\register_file[13][6] ), .A1N(
        n174), .Y(n297) );
  OAI2BB2X1M U312 ( .B0(n360), .B1(n174), .A0N(\register_file[13][7] ), .A1N(
        n174), .Y(n298) );
  OAI2BB2X1M U313 ( .B0(n367), .B1(n175), .A0N(\register_file[14][0] ), .A1N(
        n175), .Y(n299) );
  OAI2BB2X1M U314 ( .B0(n366), .B1(n175), .A0N(\register_file[14][1] ), .A1N(
        n175), .Y(n300) );
  OAI2BB2X1M U315 ( .B0(n365), .B1(n175), .A0N(\register_file[14][2] ), .A1N(
        n175), .Y(n301) );
  OAI2BB2X1M U316 ( .B0(n364), .B1(n175), .A0N(\register_file[14][3] ), .A1N(
        n175), .Y(n302) );
  OAI2BB2X1M U317 ( .B0(n363), .B1(n175), .A0N(\register_file[14][4] ), .A1N(
        n175), .Y(n303) );
  OAI2BB2X1M U318 ( .B0(n362), .B1(n175), .A0N(\register_file[14][5] ), .A1N(
        n175), .Y(n304) );
  OAI2BB2X1M U319 ( .B0(n361), .B1(n175), .A0N(\register_file[14][6] ), .A1N(
        n175), .Y(n305) );
  OAI2BB2X1M U320 ( .B0(n360), .B1(n175), .A0N(\register_file[14][7] ), .A1N(
        n175), .Y(n306) );
  OAI2BB2X1M U321 ( .B0(n367), .B1(n177), .A0N(\register_file[15][0] ), .A1N(
        n177), .Y(n307) );
  OAI2BB2X1M U322 ( .B0(n366), .B1(n177), .A0N(\register_file[15][1] ), .A1N(
        n177), .Y(n308) );
  OAI2BB2X1M U323 ( .B0(n365), .B1(n177), .A0N(\register_file[15][2] ), .A1N(
        n177), .Y(n309) );
  OAI2BB2X1M U324 ( .B0(n364), .B1(n177), .A0N(\register_file[15][3] ), .A1N(
        n177), .Y(n310) );
  OAI2BB2X1M U325 ( .B0(n363), .B1(n177), .A0N(\register_file[15][4] ), .A1N(
        n177), .Y(n311) );
  OAI2BB2X1M U326 ( .B0(n362), .B1(n177), .A0N(\register_file[15][5] ), .A1N(
        n177), .Y(n312) );
  OAI2BB2X1M U327 ( .B0(n361), .B1(n177), .A0N(\register_file[15][6] ), .A1N(
        n177), .Y(n313) );
  OAI2BB2X1M U328 ( .B0(n360), .B1(n177), .A0N(\register_file[15][7] ), .A1N(
        n177), .Y(n314) );
  AO22X1M U329 ( .A0(N43), .A1(n358), .B0(RdData[0]), .B1(n151), .Y(n179) );
  MX4X1M U330 ( .A(n142), .B(n140), .C(n141), .D(n139), .S0(N14), .S1(N13), 
        .Y(N43) );
  MX4X1M U331 ( .A(REG0[0]), .B(REG1[0]), .C(REG2[0]), .D(REG3[0]), .S0(n339), 
        .S1(N12), .Y(n142) );
  MX4X1M U332 ( .A(\register_file[8][0] ), .B(\register_file[9][0] ), .C(
        \register_file[10][0] ), .D(\register_file[11][0] ), .S0(n339), .S1(
        N12), .Y(n140) );
  AO22X1M U333 ( .A0(N42), .A1(n358), .B0(RdData[1]), .B1(n151), .Y(n180) );
  MX4X1M U334 ( .A(n146), .B(n144), .C(n145), .D(n143), .S0(N14), .S1(N13), 
        .Y(N42) );
  MX4X1M U335 ( .A(REG0[1]), .B(REG1[1]), .C(REG2[1]), .D(REG3[1]), .S0(N11), 
        .S1(N12), .Y(n146) );
  MX4X1M U336 ( .A(\register_file[8][1] ), .B(\register_file[9][1] ), .C(
        \register_file[10][1] ), .D(\register_file[11][1] ), .S0(n339), .S1(
        N12), .Y(n144) );
  AO22X1M U337 ( .A0(N41), .A1(n358), .B0(RdData[2]), .B1(n151), .Y(n181) );
  MX4X1M U338 ( .A(n315), .B(n148), .C(n149), .D(n147), .S0(N14), .S1(N13), 
        .Y(N41) );
  MX4X1M U339 ( .A(REG0[2]), .B(REG1[2]), .C(REG2[2]), .D(REG3[2]), .S0(N11), 
        .S1(n337), .Y(n315) );
  MX4X1M U340 ( .A(\register_file[8][2] ), .B(\register_file[9][2] ), .C(
        \register_file[10][2] ), .D(\register_file[11][2] ), .S0(n340), .S1(
        n337), .Y(n148) );
  AO22X1M U341 ( .A0(N40), .A1(n358), .B0(RdData[3]), .B1(n151), .Y(n182) );
  MX4X1M U342 ( .A(n319), .B(n317), .C(n318), .D(n316), .S0(N14), .S1(N13), 
        .Y(N40) );
  MX4X1M U343 ( .A(REG0[3]), .B(REG1[3]), .C(REG2[3]), .D(REG3[3]), .S0(N11), 
        .S1(n337), .Y(n319) );
  MX4X1M U344 ( .A(\register_file[8][3] ), .B(\register_file[9][3] ), .C(
        \register_file[10][3] ), .D(\register_file[11][3] ), .S0(n339), .S1(
        n337), .Y(n317) );
  AO22X1M U345 ( .A0(N39), .A1(n358), .B0(RdData[4]), .B1(n151), .Y(n183) );
  MX4X1M U346 ( .A(n323), .B(n321), .C(n322), .D(n320), .S0(N14), .S1(N13), 
        .Y(N39) );
  MX4X1M U347 ( .A(REG0[4]), .B(REG1[4]), .C(REG2[4]), .D(REG3[4]), .S0(n340), 
        .S1(n337), .Y(n323) );
  MX4X1M U348 ( .A(\register_file[8][4] ), .B(\register_file[9][4] ), .C(
        \register_file[10][4] ), .D(\register_file[11][4] ), .S0(N11), .S1(
        n337), .Y(n321) );
  AO22X1M U349 ( .A0(N38), .A1(n358), .B0(RdData[5]), .B1(n151), .Y(n184) );
  MX4X1M U350 ( .A(n327), .B(n325), .C(n326), .D(n324), .S0(N14), .S1(N13), 
        .Y(N38) );
  MX4X1M U351 ( .A(REG0[5]), .B(REG1[5]), .C(REG2[5]), .D(REG3[5]), .S0(n340), 
        .S1(N12), .Y(n327) );
  MX4X1M U352 ( .A(\register_file[8][5] ), .B(\register_file[9][5] ), .C(
        \register_file[10][5] ), .D(\register_file[11][5] ), .S0(n340), .S1(
        N12), .Y(n325) );
  AO22X1M U353 ( .A0(N37), .A1(n358), .B0(RdData[6]), .B1(n151), .Y(n185) );
  MX4X1M U354 ( .A(n331), .B(n329), .C(n330), .D(n328), .S0(N14), .S1(N13), 
        .Y(N37) );
  MX4X1M U355 ( .A(REG0[6]), .B(REG1[6]), .C(REG2[6]), .D(REG3[6]), .S0(n340), 
        .S1(N12), .Y(n331) );
  MX4X1M U356 ( .A(\register_file[8][6] ), .B(\register_file[9][6] ), .C(
        \register_file[10][6] ), .D(\register_file[11][6] ), .S0(n340), .S1(
        N12), .Y(n329) );
  AO22X1M U357 ( .A0(N36), .A1(n358), .B0(RdData[7]), .B1(n151), .Y(n186) );
  MX4X1M U358 ( .A(n335), .B(n333), .C(n334), .D(n332), .S0(N14), .S1(N13), 
        .Y(N36) );
  MX4X1M U359 ( .A(REG0[7]), .B(REG1[7]), .C(REG2[7]), .D(REG3[7]), .S0(n340), 
        .S1(N12), .Y(n335) );
  MX4X1M U360 ( .A(\register_file[8][7] ), .B(\register_file[9][7] ), .C(
        \register_file[10][7] ), .D(\register_file[11][7] ), .S0(n340), .S1(
        N12), .Y(n333) );
  MX4X1M U361 ( .A(\register_file[4][0] ), .B(\register_file[5][0] ), .C(
        \register_file[6][0] ), .D(\register_file[7][0] ), .S0(n339), .S1(N12), 
        .Y(n141) );
  MX4X1M U362 ( .A(\register_file[4][1] ), .B(\register_file[5][1] ), .C(
        \register_file[6][1] ), .D(\register_file[7][1] ), .S0(n339), .S1(N12), 
        .Y(n145) );
  MX4X1M U363 ( .A(\register_file[4][2] ), .B(\register_file[5][2] ), .C(
        \register_file[6][2] ), .D(\register_file[7][2] ), .S0(n339), .S1(n337), .Y(n149) );
  MX4X1M U364 ( .A(\register_file[4][3] ), .B(\register_file[5][3] ), .C(
        \register_file[6][3] ), .D(\register_file[7][3] ), .S0(n339), .S1(n337), .Y(n318) );
  MX4X1M U365 ( .A(\register_file[4][4] ), .B(\register_file[5][4] ), .C(
        \register_file[6][4] ), .D(\register_file[7][4] ), .S0(n339), .S1(n337), .Y(n322) );
  MX4X1M U366 ( .A(\register_file[4][5] ), .B(\register_file[5][5] ), .C(
        \register_file[6][5] ), .D(\register_file[7][5] ), .S0(n340), .S1(N12), 
        .Y(n326) );
  MX4X1M U367 ( .A(\register_file[4][6] ), .B(\register_file[5][6] ), .C(
        \register_file[6][6] ), .D(\register_file[7][6] ), .S0(n340), .S1(N12), 
        .Y(n330) );
  MX4X1M U368 ( .A(\register_file[4][7] ), .B(\register_file[5][7] ), .C(
        \register_file[6][7] ), .D(\register_file[7][7] ), .S0(n340), .S1(N12), 
        .Y(n334) );
  MX4X1M U369 ( .A(\register_file[12][0] ), .B(\register_file[13][0] ), .C(
        \register_file[14][0] ), .D(\register_file[15][0] ), .S0(n339), .S1(
        n337), .Y(n139) );
  MX4X1M U370 ( .A(\register_file[12][1] ), .B(\register_file[13][1] ), .C(
        \register_file[14][1] ), .D(\register_file[15][1] ), .S0(n339), .S1(
        N12), .Y(n143) );
  MX4X1M U371 ( .A(\register_file[12][2] ), .B(\register_file[13][2] ), .C(
        \register_file[14][2] ), .D(\register_file[15][2] ), .S0(n339), .S1(
        n337), .Y(n147) );
  MX4X1M U372 ( .A(\register_file[12][3] ), .B(\register_file[13][3] ), .C(
        \register_file[14][3] ), .D(\register_file[15][3] ), .S0(n339), .S1(
        n337), .Y(n316) );
  MX4X1M U373 ( .A(\register_file[12][4] ), .B(\register_file[13][4] ), .C(
        \register_file[14][4] ), .D(\register_file[15][4] ), .S0(n339), .S1(
        n337), .Y(n320) );
  MX4X1M U374 ( .A(\register_file[12][5] ), .B(\register_file[13][5] ), .C(
        \register_file[14][5] ), .D(\register_file[15][5] ), .S0(n340), .S1(
        n337), .Y(n324) );
  MX4X1M U375 ( .A(\register_file[12][6] ), .B(\register_file[13][6] ), .C(
        \register_file[14][6] ), .D(\register_file[15][6] ), .S0(n340), .S1(
        N12), .Y(n328) );
  MX4X1M U376 ( .A(\register_file[12][7] ), .B(\register_file[13][7] ), .C(
        \register_file[14][7] ), .D(\register_file[15][7] ), .S0(n340), .S1(
        N12), .Y(n332) );
  AO21XLM U377 ( .A0(RdData_Valid), .A1(n150), .B0(n358), .Y(n178) );
  DLY1X1M U378 ( .A(test_se), .Y(n371) );
  DLY1X1M U379 ( .A(test_se), .Y(n372) );
  DLY1X1M U380 ( .A(test_se), .Y(n373) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW_div_uns_0 ( a, b, quotient, remainder, 
        divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
         \u_div/SumTmp[1][3] , \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] ,
         \u_div/SumTmp[1][6] , \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] ,
         \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] ,
         \u_div/SumTmp[2][5] , \u_div/SumTmp[3][0] , \u_div/SumTmp[3][1] ,
         \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] , \u_div/SumTmp[3][4] ,
         \u_div/SumTmp[4][0] , \u_div/SumTmp[4][1] , \u_div/SumTmp[4][2] ,
         \u_div/SumTmp[4][3] , \u_div/SumTmp[5][0] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[6][0] , \u_div/SumTmp[6][1] ,
         \u_div/SumTmp[7][0] , \u_div/CryTmp[0][1] , \u_div/CryTmp[0][2] ,
         \u_div/CryTmp[0][3] , \u_div/CryTmp[0][4] , \u_div/CryTmp[0][5] ,
         \u_div/CryTmp[0][6] , \u_div/CryTmp[0][7] , \u_div/CryTmp[1][1] ,
         \u_div/CryTmp[1][2] , \u_div/CryTmp[1][3] , \u_div/CryTmp[1][4] ,
         \u_div/CryTmp[1][5] , \u_div/CryTmp[1][6] , \u_div/CryTmp[1][7] ,
         \u_div/CryTmp[2][1] , \u_div/CryTmp[2][2] , \u_div/CryTmp[2][3] ,
         \u_div/CryTmp[2][4] , \u_div/CryTmp[2][5] , \u_div/CryTmp[2][6] ,
         \u_div/CryTmp[3][1] , \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] ,
         \u_div/CryTmp[3][4] , \u_div/CryTmp[3][5] , \u_div/CryTmp[4][1] ,
         \u_div/CryTmp[4][2] , \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] ,
         \u_div/CryTmp[5][1] , \u_div/CryTmp[5][2] , \u_div/CryTmp[5][3] ,
         \u_div/CryTmp[6][1] , \u_div/CryTmp[6][2] , \u_div/CryTmp[7][1] ,
         \u_div/PartRem[1][1] , \u_div/PartRem[1][2] , \u_div/PartRem[1][3] ,
         \u_div/PartRem[1][4] , \u_div/PartRem[1][5] , \u_div/PartRem[1][6] ,
         \u_div/PartRem[1][7] , \u_div/PartRem[2][1] , \u_div/PartRem[2][2] ,
         \u_div/PartRem[2][3] , \u_div/PartRem[2][4] , \u_div/PartRem[2][5] ,
         \u_div/PartRem[2][6] , \u_div/PartRem[3][1] , \u_div/PartRem[3][2] ,
         \u_div/PartRem[3][3] , \u_div/PartRem[3][4] , \u_div/PartRem[3][5] ,
         \u_div/PartRem[4][1] , \u_div/PartRem[4][2] , \u_div/PartRem[4][3] ,
         \u_div/PartRem[4][4] , \u_div/PartRem[5][1] , \u_div/PartRem[5][2] ,
         \u_div/PartRem[5][3] , \u_div/PartRem[6][1] , \u_div/PartRem[6][2] ,
         \u_div/PartRem[7][1] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22;

  ADDFX2M \u_div/u_fa_PartRem_0_2_5  ( .A(\u_div/PartRem[3][5] ), .B(n14), 
        .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_3  ( .A(\u_div/PartRem[5][3] ), .B(n16), 
        .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_2  ( .A(\u_div/PartRem[6][2] ), .B(n17), 
        .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n18), 
        .CI(\u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_4  ( .A(\u_div/PartRem[4][4] ), .B(n15), 
        .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(n14), 
        .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(n13), 
        .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n12), 
        .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n18), 
        .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n18), 
        .CI(\u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n18), 
        .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n18), 
        .CI(\u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n18), 
        .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n18), 
        .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(n17), 
        .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(n16), 
        .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(n15), 
        .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(n14), 
        .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), .S(
        \u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(n15), 
        .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), .S(
        \u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(n16), 
        .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), .S(
        \u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_4  ( .A(\u_div/PartRem[3][4] ), .B(n15), 
        .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(n17), 
        .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_3  ( .A(\u_div/PartRem[3][3] ), .B(n16), 
        .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_2  ( .A(\u_div/PartRem[3][2] ), .B(n17), 
        .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_3  ( .A(\u_div/PartRem[4][3] ), .B(n16), 
        .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_2  ( .A(\u_div/PartRem[4][2] ), .B(n17), 
        .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), .S(
        \u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_2  ( .A(\u_div/PartRem[5][2] ), .B(n17), 
        .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(n13), 
        .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), .S(
        \u_div/SumTmp[1][6] ) );
  INVX2M U1 ( .A(b[0]), .Y(n19) );
  XNOR2X2M U2 ( .A(n19), .B(a[7]), .Y(\u_div/SumTmp[7][0] ) );
  XNOR2X2M U3 ( .A(n19), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  XNOR2X2M U4 ( .A(n19), .B(a[5]), .Y(\u_div/SumTmp[5][0] ) );
  XNOR2X2M U5 ( .A(n19), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  XNOR2X2M U6 ( .A(n19), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  XNOR2X2M U7 ( .A(n19), .B(a[2]), .Y(\u_div/SumTmp[2][0] ) );
  OR2X2M U8 ( .A(n19), .B(a[7]), .Y(\u_div/CryTmp[7][1] ) );
  XNOR2X2M U9 ( .A(n19), .B(a[1]), .Y(\u_div/SumTmp[1][0] ) );
  NAND2X2M U10 ( .A(n2), .B(n3), .Y(\u_div/CryTmp[5][1] ) );
  INVX2M U11 ( .A(a[5]), .Y(n3) );
  INVX2M U12 ( .A(n19), .Y(n2) );
  NAND2X2M U13 ( .A(n4), .B(n5), .Y(\u_div/CryTmp[4][1] ) );
  INVX2M U14 ( .A(a[4]), .Y(n5) );
  INVX2M U15 ( .A(n19), .Y(n4) );
  NAND2X2M U16 ( .A(n6), .B(n7), .Y(\u_div/CryTmp[3][1] ) );
  INVX2M U17 ( .A(a[3]), .Y(n7) );
  INVX2M U18 ( .A(n19), .Y(n6) );
  NAND2X2M U19 ( .A(n8), .B(n9), .Y(\u_div/CryTmp[2][1] ) );
  INVX2M U20 ( .A(a[2]), .Y(n9) );
  INVX2M U21 ( .A(n19), .Y(n8) );
  NAND2X2M U22 ( .A(n6), .B(n10), .Y(\u_div/CryTmp[1][1] ) );
  INVX2M U23 ( .A(a[1]), .Y(n10) );
  NAND2X2M U24 ( .A(n4), .B(n11), .Y(\u_div/CryTmp[0][1] ) );
  INVX2M U25 ( .A(a[0]), .Y(n11) );
  NAND2X2M U26 ( .A(n2), .B(n1), .Y(\u_div/CryTmp[6][1] ) );
  INVX2M U27 ( .A(a[6]), .Y(n1) );
  INVX2M U28 ( .A(b[6]), .Y(n13) );
  INVX2M U29 ( .A(b[1]), .Y(n18) );
  INVX2M U30 ( .A(b[2]), .Y(n17) );
  INVX2M U31 ( .A(b[3]), .Y(n16) );
  INVX2M U32 ( .A(b[4]), .Y(n15) );
  INVX2M U33 ( .A(b[5]), .Y(n14) );
  INVX2M U34 ( .A(b[7]), .Y(n12) );
  CLKMX2X2M U35 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][7] ) );
  CLKMX2X2M U36 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][6] ) );
  CLKMX2X2M U37 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][5] ) );
  CLKMX2X2M U38 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][4] ) );
  CLKMX2X2M U39 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][3] ) );
  CLKMX2X2M U40 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(
        quotient[6]), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U41 ( .A(a[7]), .B(\u_div/SumTmp[7][0] ), .S0(quotient[7]), .Y(
        \u_div/PartRem[7][1] ) );
  CLKMX2X2M U42 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U43 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][5] ) );
  CLKMX2X2M U44 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U45 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][3] ) );
  CLKMX2X2M U46 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][2] ) );
  CLKMX2X2M U47 ( .A(a[6]), .B(\u_div/SumTmp[6][0] ), .S0(quotient[6]), .Y(
        \u_div/PartRem[6][1] ) );
  CLKMX2X2M U48 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U49 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][4] ) );
  CLKMX2X2M U50 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][3] ) );
  CLKMX2X2M U51 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][2] ) );
  CLKMX2X2M U52 ( .A(a[5]), .B(\u_div/SumTmp[5][0] ), .S0(quotient[5]), .Y(
        \u_div/PartRem[5][1] ) );
  CLKMX2X2M U53 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U54 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][3] ) );
  CLKMX2X2M U55 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][2] ) );
  CLKMX2X2M U56 ( .A(a[4]), .B(\u_div/SumTmp[4][0] ), .S0(quotient[4]), .Y(
        \u_div/PartRem[4][1] ) );
  CLKMX2X2M U57 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U58 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][2] ) );
  CLKMX2X2M U59 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(quotient[3]), .Y(
        \u_div/PartRem[3][1] ) );
  CLKMX2X2M U60 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][2] ) );
  CLKMX2X2M U61 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(quotient[2]), .Y(
        \u_div/PartRem[2][1] ) );
  CLKMX2X2M U62 ( .A(a[1]), .B(\u_div/SumTmp[1][0] ), .S0(quotient[1]), .Y(
        \u_div/PartRem[1][1] ) );
  AND4X1M U63 ( .A(\u_div/CryTmp[7][1] ), .B(n20), .C(n18), .D(n17), .Y(
        quotient[7]) );
  AND3X1M U64 ( .A(n20), .B(n17), .C(\u_div/CryTmp[6][2] ), .Y(quotient[6]) );
  AND2X1M U65 ( .A(\u_div/CryTmp[5][3] ), .B(n20), .Y(quotient[5]) );
  AND2X1M U66 ( .A(n21), .B(n16), .Y(n20) );
  AND2X1M U67 ( .A(\u_div/CryTmp[4][4] ), .B(n21), .Y(quotient[4]) );
  AND3X1M U68 ( .A(n22), .B(n15), .C(n14), .Y(n21) );
  AND3X1M U69 ( .A(n22), .B(n14), .C(\u_div/CryTmp[3][5] ), .Y(quotient[3]) );
  AND2X1M U70 ( .A(\u_div/CryTmp[2][6] ), .B(n22), .Y(quotient[2]) );
  NOR2X1M U71 ( .A(b[6]), .B(b[7]), .Y(n22) );
  AND2X1M U72 ( .A(\u_div/CryTmp[1][7] ), .B(n12), .Y(quotient[1]) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_sub_0 ( A, B, CI, DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9;
  wire   [9:0] carry;

  ADDFX2M U2_7 ( .A(A[7]), .B(n2), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  ADDFX2M U2_1 ( .A(A[1]), .B(n8), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
  ADDFX2M U2_5 ( .A(A[5]), .B(n4), .CI(carry[5]), .CO(carry[6]), .S(DIFF[5])
         );
  ADDFX2M U2_4 ( .A(A[4]), .B(n5), .CI(carry[4]), .CO(carry[5]), .S(DIFF[4])
         );
  ADDFX2M U2_3 ( .A(A[3]), .B(n6), .CI(carry[3]), .CO(carry[4]), .S(DIFF[3])
         );
  ADDFX2M U2_2 ( .A(A[2]), .B(n7), .CI(carry[2]), .CO(carry[3]), .S(DIFF[2])
         );
  ADDFX2M U2_6 ( .A(A[6]), .B(n3), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  INVX2M U1 ( .A(B[6]), .Y(n3) );
  XNOR2X2M U2 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U3 ( .A(B[0]), .Y(n9) );
  INVX2M U4 ( .A(B[2]), .Y(n7) );
  INVX2M U5 ( .A(B[3]), .Y(n6) );
  INVX2M U6 ( .A(B[4]), .Y(n5) );
  INVX2M U7 ( .A(B[5]), .Y(n4) );
  NAND2X2M U8 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U9 ( .A(B[1]), .Y(n8) );
  INVX2M U10 ( .A(A[0]), .Y(n1) );
  INVX2M U11 ( .A(B[7]), .Y(n2) );
  CLKINVX1M U12 ( .A(carry[8]), .Y(DIFF[8]) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_add_0 ( A, B, CI, SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [8:1] carry;

  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  AND2X2M U1 ( .A(B[0]), .B(A[0]), .Y(n1) );
  CLKXOR2X2M U2 ( .A(B[0]), .B(A[0]), .Y(SUM[0]) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_add_1 ( A, B, CI, SUM, CO );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI;
  output CO;
  wire   n1, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27;

  NAND2X2M U2 ( .A(A[7]), .B(B[7]), .Y(n15) );
  AOI21BX2M U3 ( .A0(n18), .A1(A[12]), .B0N(n19), .Y(n1) );
  INVX2M U4 ( .A(A[6]), .Y(n9) );
  XNOR2X2M U5 ( .A(A[7]), .B(n8), .Y(SUM[7]) );
  INVX2M U6 ( .A(B[7]), .Y(n8) );
  XNOR2X2M U7 ( .A(B[13]), .B(n1), .Y(SUM[13]) );
  INVX2M U8 ( .A(n9), .Y(SUM[6]) );
  BUFX2M U9 ( .A(A[0]), .Y(SUM[0]) );
  BUFX2M U10 ( .A(A[1]), .Y(SUM[1]) );
  BUFX2M U11 ( .A(A[2]), .Y(SUM[2]) );
  BUFX2M U12 ( .A(A[3]), .Y(SUM[3]) );
  BUFX2M U13 ( .A(A[4]), .Y(SUM[4]) );
  BUFX2M U14 ( .A(A[5]), .Y(SUM[5]) );
  XNOR2X1M U15 ( .A(n10), .B(n11), .Y(SUM[9]) );
  NOR2X1M U16 ( .A(n12), .B(n13), .Y(n11) );
  CLKXOR2X2M U17 ( .A(n14), .B(n15), .Y(SUM[8]) );
  NAND2BX1M U18 ( .AN(n16), .B(n17), .Y(n14) );
  OAI21X1M U19 ( .A0(A[12]), .A1(n18), .B0(B[12]), .Y(n19) );
  XOR3XLM U20 ( .A(B[12]), .B(A[12]), .C(n18), .Y(SUM[12]) );
  OAI21BX1M U21 ( .A0(n20), .A1(n21), .B0N(n22), .Y(n18) );
  XNOR2X1M U22 ( .A(n21), .B(n23), .Y(SUM[11]) );
  NOR2X1M U23 ( .A(n22), .B(n20), .Y(n23) );
  NOR2X1M U24 ( .A(B[11]), .B(A[11]), .Y(n20) );
  AND2X1M U25 ( .A(B[11]), .B(A[11]), .Y(n22) );
  OA21X1M U26 ( .A0(n24), .A1(n25), .B0(n26), .Y(n21) );
  CLKXOR2X2M U27 ( .A(n27), .B(n25), .Y(SUM[10]) );
  AOI2BB1X1M U28 ( .A0N(n10), .A1N(n13), .B0(n12), .Y(n25) );
  AND2X1M U29 ( .A(B[9]), .B(A[9]), .Y(n12) );
  NOR2X1M U30 ( .A(B[9]), .B(A[9]), .Y(n13) );
  OA21X1M U31 ( .A0(n15), .A1(n16), .B0(n17), .Y(n10) );
  CLKNAND2X2M U32 ( .A(B[8]), .B(A[8]), .Y(n17) );
  NOR2X1M U33 ( .A(B[8]), .B(A[8]), .Y(n16) );
  NAND2BX1M U34 ( .AN(n24), .B(n26), .Y(n27) );
  CLKNAND2X2M U35 ( .A(B[10]), .B(A[10]), .Y(n26) );
  NOR2X1M U36 ( .A(B[10]), .B(A[10]), .Y(n24) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW02_mult_0 ( A, B, TC, PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   \ab[7][7] , \ab[7][6] , \ab[7][5] , \ab[7][4] , \ab[7][3] ,
         \ab[7][2] , \ab[7][1] , \ab[7][0] , \ab[6][7] , \ab[6][6] ,
         \ab[6][5] , \ab[6][4] , \ab[6][3] , \ab[6][2] , \ab[6][1] ,
         \ab[6][0] , \ab[5][7] , \ab[5][6] , \ab[5][5] , \ab[5][4] ,
         \ab[5][3] , \ab[5][2] , \ab[5][1] , \ab[5][0] , \ab[4][7] ,
         \ab[4][6] , \ab[4][5] , \ab[4][4] , \ab[4][3] , \ab[4][2] ,
         \ab[4][1] , \ab[4][0] , \ab[3][7] , \ab[3][6] , \ab[3][5] ,
         \ab[3][4] , \ab[3][3] , \ab[3][2] , \ab[3][1] , \ab[3][0] ,
         \ab[2][7] , \ab[2][6] , \ab[2][5] , \ab[2][4] , \ab[2][3] ,
         \ab[2][2] , \ab[2][1] , \ab[2][0] , \ab[1][7] , \ab[1][6] ,
         \ab[1][5] , \ab[1][4] , \ab[1][3] , \ab[1][2] , \ab[1][1] ,
         \ab[1][0] , \ab[0][7] , \ab[0][6] , \ab[0][5] , \ab[0][4] ,
         \ab[0][3] , \ab[0][2] , \ab[0][1] , \CARRYB[7][6] , \CARRYB[7][5] ,
         \CARRYB[7][4] , \CARRYB[7][3] , \CARRYB[7][2] , \CARRYB[7][1] ,
         \CARRYB[7][0] , \CARRYB[6][6] , \CARRYB[6][5] , \CARRYB[6][4] ,
         \CARRYB[6][3] , \CARRYB[6][2] , \CARRYB[6][1] , \CARRYB[6][0] ,
         \CARRYB[5][6] , \CARRYB[5][5] , \CARRYB[5][4] , \CARRYB[5][3] ,
         \CARRYB[5][2] , \CARRYB[5][1] , \CARRYB[5][0] , \CARRYB[4][6] ,
         \CARRYB[4][5] , \CARRYB[4][4] , \CARRYB[4][3] , \CARRYB[4][2] ,
         \CARRYB[4][1] , \CARRYB[4][0] , \CARRYB[3][6] , \CARRYB[3][5] ,
         \CARRYB[3][4] , \CARRYB[3][3] , \CARRYB[3][2] , \CARRYB[3][1] ,
         \CARRYB[3][0] , \CARRYB[2][6] , \CARRYB[2][5] , \CARRYB[2][4] ,
         \CARRYB[2][3] , \CARRYB[2][2] , \CARRYB[2][1] , \CARRYB[2][0] ,
         \SUMB[7][6] , \SUMB[7][5] , \SUMB[7][4] , \SUMB[7][3] , \SUMB[7][2] ,
         \SUMB[7][1] , \SUMB[7][0] , \SUMB[6][6] , \SUMB[6][5] , \SUMB[6][4] ,
         \SUMB[6][3] , \SUMB[6][2] , \SUMB[6][1] , \SUMB[5][6] , \SUMB[5][5] ,
         \SUMB[5][4] , \SUMB[5][3] , \SUMB[5][2] , \SUMB[5][1] , \SUMB[4][6] ,
         \SUMB[4][5] , \SUMB[4][4] , \SUMB[4][3] , \SUMB[4][2] , \SUMB[4][1] ,
         \SUMB[3][6] , \SUMB[3][5] , \SUMB[3][4] , \SUMB[3][3] , \SUMB[3][2] ,
         \SUMB[3][1] , \SUMB[2][6] , \SUMB[2][5] , \SUMB[2][4] , \SUMB[2][3] ,
         \SUMB[2][2] , \SUMB[2][1] , \SUMB[1][6] , \SUMB[1][5] , \SUMB[1][4] ,
         \SUMB[1][3] , \SUMB[1][2] , \SUMB[1][1] , \A1[12] , \A1[11] ,
         \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \A1[4] , \A1[3] ,
         \A1[2] , \A1[1] , \A1[0] , n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40;

  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .CI(\SUMB[5][2] ), .CO(
        \CARRYB[6][1] ), .S(\SUMB[6][1] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_5_3 ( .A(\ab[5][3] ), .B(\CARRYB[4][3] ), .CI(\SUMB[4][4] ), .CO(
        \CARRYB[5][3] ), .S(\SUMB[5][3] ) );
  ADDFX2M S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .CI(\SUMB[4][3] ), .CO(
        \CARRYB[5][2] ), .S(\SUMB[5][2] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_4_4 ( .A(\ab[4][4] ), .B(\CARRYB[3][4] ), .CI(\SUMB[3][5] ), .CO(
        \CARRYB[4][4] ), .S(\SUMB[4][4] ) );
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_3_5 ( .A(\ab[3][5] ), .B(\CARRYB[2][5] ), .CI(\SUMB[2][6] ), .CO(
        \CARRYB[3][5] ), .S(\SUMB[3][5] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n9), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n8), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n7), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n6), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n5), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n4), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n3), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  AND2X2M U2 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(n10) );
  INVX2M U10 ( .A(\ab[0][6] ), .Y(n23) );
  CLKXOR2X2M U11 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U12 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  CLKXOR2X2M U13 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  CLKXOR2X2M U14 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U15 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  CLKXOR2X2M U16 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  INVX2M U17 ( .A(\ab[0][7] ), .Y(n24) );
  INVX2M U18 ( .A(\ab[0][4] ), .Y(n21) );
  INVX2M U19 ( .A(\ab[0][5] ), .Y(n22) );
  INVX2M U20 ( .A(\ab[0][3] ), .Y(n20) );
  INVX2M U21 ( .A(\ab[0][2] ), .Y(n19) );
  XNOR2X2M U22 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U23 ( .A(\SUMB[7][1] ), .Y(n17) );
  AND2X2M U24 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n11) );
  AND2X2M U25 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n12) );
  AND2X2M U26 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n13) );
  AND2X2M U27 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n14) );
  AND2X2M U28 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n15) );
  AND2X2M U29 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n16) );
  XNOR2X2M U30 ( .A(\ab[1][0] ), .B(n18), .Y(PRODUCT[1]) );
  INVX2M U31 ( .A(\ab[0][1] ), .Y(n18) );
  XNOR2X2M U32 ( .A(\ab[1][6] ), .B(n24), .Y(\SUMB[1][6] ) );
  XNOR2X2M U33 ( .A(\ab[1][3] ), .B(n21), .Y(\SUMB[1][3] ) );
  XNOR2X2M U34 ( .A(\ab[1][4] ), .B(n22), .Y(\SUMB[1][4] ) );
  XNOR2X2M U35 ( .A(\ab[1][5] ), .B(n23), .Y(\SUMB[1][5] ) );
  XNOR2X2M U36 ( .A(\ab[1][2] ), .B(n20), .Y(\SUMB[1][2] ) );
  XNOR2X2M U37 ( .A(\ab[1][1] ), .B(n19), .Y(\SUMB[1][1] ) );
  INVX2M U38 ( .A(A[7]), .Y(n33) );
  INVX2M U39 ( .A(A[6]), .Y(n34) );
  INVX2M U40 ( .A(A[1]), .Y(n39) );
  INVX2M U41 ( .A(A[0]), .Y(n40) );
  INVX2M U42 ( .A(A[3]), .Y(n37) );
  INVX2M U43 ( .A(A[2]), .Y(n38) );
  INVX2M U44 ( .A(A[4]), .Y(n36) );
  INVX2M U45 ( .A(A[5]), .Y(n35) );
  INVX2M U46 ( .A(B[6]), .Y(n26) );
  INVX2M U47 ( .A(B[0]), .Y(n32) );
  INVX2M U48 ( .A(B[2]), .Y(n30) );
  INVX2M U49 ( .A(B[3]), .Y(n29) );
  INVX2M U50 ( .A(B[5]), .Y(n27) );
  INVX2M U51 ( .A(B[4]), .Y(n28) );
  INVX2M U52 ( .A(B[1]), .Y(n31) );
  INVX2M U53 ( .A(B[7]), .Y(n25) );
  NOR2X1M U55 ( .A(n33), .B(n25), .Y(\ab[7][7] ) );
  NOR2X1M U56 ( .A(n33), .B(n26), .Y(\ab[7][6] ) );
  NOR2X1M U57 ( .A(n33), .B(n27), .Y(\ab[7][5] ) );
  NOR2X1M U58 ( .A(n33), .B(n28), .Y(\ab[7][4] ) );
  NOR2X1M U59 ( .A(n33), .B(n29), .Y(\ab[7][3] ) );
  NOR2X1M U60 ( .A(n33), .B(n30), .Y(\ab[7][2] ) );
  NOR2X1M U61 ( .A(n33), .B(n31), .Y(\ab[7][1] ) );
  NOR2X1M U62 ( .A(n33), .B(n32), .Y(\ab[7][0] ) );
  NOR2X1M U63 ( .A(n25), .B(n34), .Y(\ab[6][7] ) );
  NOR2X1M U64 ( .A(n26), .B(n34), .Y(\ab[6][6] ) );
  NOR2X1M U65 ( .A(n27), .B(n34), .Y(\ab[6][5] ) );
  NOR2X1M U66 ( .A(n28), .B(n34), .Y(\ab[6][4] ) );
  NOR2X1M U67 ( .A(n29), .B(n34), .Y(\ab[6][3] ) );
  NOR2X1M U68 ( .A(n30), .B(n34), .Y(\ab[6][2] ) );
  NOR2X1M U69 ( .A(n31), .B(n34), .Y(\ab[6][1] ) );
  NOR2X1M U70 ( .A(n32), .B(n34), .Y(\ab[6][0] ) );
  NOR2X1M U71 ( .A(n25), .B(n35), .Y(\ab[5][7] ) );
  NOR2X1M U72 ( .A(n26), .B(n35), .Y(\ab[5][6] ) );
  NOR2X1M U73 ( .A(n27), .B(n35), .Y(\ab[5][5] ) );
  NOR2X1M U74 ( .A(n28), .B(n35), .Y(\ab[5][4] ) );
  NOR2X1M U75 ( .A(n29), .B(n35), .Y(\ab[5][3] ) );
  NOR2X1M U76 ( .A(n30), .B(n35), .Y(\ab[5][2] ) );
  NOR2X1M U77 ( .A(n31), .B(n35), .Y(\ab[5][1] ) );
  NOR2X1M U78 ( .A(n32), .B(n35), .Y(\ab[5][0] ) );
  NOR2X1M U79 ( .A(n25), .B(n36), .Y(\ab[4][7] ) );
  NOR2X1M U80 ( .A(n26), .B(n36), .Y(\ab[4][6] ) );
  NOR2X1M U81 ( .A(n27), .B(n36), .Y(\ab[4][5] ) );
  NOR2X1M U82 ( .A(n28), .B(n36), .Y(\ab[4][4] ) );
  NOR2X1M U83 ( .A(n29), .B(n36), .Y(\ab[4][3] ) );
  NOR2X1M U84 ( .A(n30), .B(n36), .Y(\ab[4][2] ) );
  NOR2X1M U85 ( .A(n31), .B(n36), .Y(\ab[4][1] ) );
  NOR2X1M U86 ( .A(n32), .B(n36), .Y(\ab[4][0] ) );
  NOR2X1M U87 ( .A(n25), .B(n37), .Y(\ab[3][7] ) );
  NOR2X1M U88 ( .A(n26), .B(n37), .Y(\ab[3][6] ) );
  NOR2X1M U89 ( .A(n27), .B(n37), .Y(\ab[3][5] ) );
  NOR2X1M U90 ( .A(n28), .B(n37), .Y(\ab[3][4] ) );
  NOR2X1M U91 ( .A(n29), .B(n37), .Y(\ab[3][3] ) );
  NOR2X1M U92 ( .A(n30), .B(n37), .Y(\ab[3][2] ) );
  NOR2X1M U93 ( .A(n31), .B(n37), .Y(\ab[3][1] ) );
  NOR2X1M U94 ( .A(n32), .B(n37), .Y(\ab[3][0] ) );
  NOR2X1M U95 ( .A(n25), .B(n38), .Y(\ab[2][7] ) );
  NOR2X1M U96 ( .A(n26), .B(n38), .Y(\ab[2][6] ) );
  NOR2X1M U97 ( .A(n27), .B(n38), .Y(\ab[2][5] ) );
  NOR2X1M U98 ( .A(n28), .B(n38), .Y(\ab[2][4] ) );
  NOR2X1M U99 ( .A(n29), .B(n38), .Y(\ab[2][3] ) );
  NOR2X1M U100 ( .A(n30), .B(n38), .Y(\ab[2][2] ) );
  NOR2X1M U101 ( .A(n31), .B(n38), .Y(\ab[2][1] ) );
  NOR2X1M U102 ( .A(n32), .B(n38), .Y(\ab[2][0] ) );
  NOR2X1M U103 ( .A(n25), .B(n39), .Y(\ab[1][7] ) );
  NOR2X1M U104 ( .A(n26), .B(n39), .Y(\ab[1][6] ) );
  NOR2X1M U105 ( .A(n27), .B(n39), .Y(\ab[1][5] ) );
  NOR2X1M U106 ( .A(n28), .B(n39), .Y(\ab[1][4] ) );
  NOR2X1M U107 ( .A(n29), .B(n39), .Y(\ab[1][3] ) );
  NOR2X1M U108 ( .A(n30), .B(n39), .Y(\ab[1][2] ) );
  NOR2X1M U109 ( .A(n31), .B(n39), .Y(\ab[1][1] ) );
  NOR2X1M U110 ( .A(n32), .B(n39), .Y(\ab[1][0] ) );
  NOR2X1M U111 ( .A(n25), .B(n40), .Y(\ab[0][7] ) );
  NOR2X1M U112 ( .A(n26), .B(n40), .Y(\ab[0][6] ) );
  NOR2X1M U113 ( .A(n27), .B(n40), .Y(\ab[0][5] ) );
  NOR2X1M U114 ( .A(n28), .B(n40), .Y(\ab[0][4] ) );
  NOR2X1M U115 ( .A(n29), .B(n40), .Y(\ab[0][3] ) );
  NOR2X1M U116 ( .A(n30), .B(n40), .Y(\ab[0][2] ) );
  NOR2X1M U117 ( .A(n31), .B(n40), .Y(\ab[0][1] ) );
  NOR2X1M U118 ( .A(n32), .B(n40), .Y(PRODUCT[0]) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_add_1 FS_1 ( .A({1'b0, \A1[12] , \A1[11] , 
        \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \SUMB[7][0] , \A1[4] , 
        \A1[3] , \A1[2] , \A1[1] , \A1[0] }), .B({n10, n14, n16, n13, n15, n12, 
        n11, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(
        PRODUCT[15:2]) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_test_1 ( CLK, RST, A, B, ALU_FUN, Enable, 
        ALU_OUT, OUT_VALID, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input CLK, RST, Enable, test_si, test_se;
  output OUT_VALID;
  wire   N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101,
         N102, N103, N104, N105, N106, N107, N108, N109, N110, N111, N112,
         N113, N114, N115, N116, N117, N118, N119, N120, N121, N122, N123,
         N124, N125, N126, N127, N128, N129, N130, N155, N156, N157, n10, n12,
         n13, n15, n16, n17, n18, n19, n20, n21, n22, n23, n25, n26, n28, n29,
         n30, n31, n34, n35, n36, n37, n39, n40, n41, n42, n43, n45, n47, n48,
         n49, n53, n55, n57, n58, n59, n60, n61, n62, n63, n64, n67, n68, n69,
         n70, n71, n72, n75, n76, n77, n78, n79, n80, n83, n84, n85, n86, n87,
         n88, n91, n92, n93, n94, n95, n96, n97, n100, n101, n102, n103, n105,
         n106, n107, n108, n109, n110, n111, n112, n113, n114, n115, n116,
         n117, n118, n119, n120, n122, n124, n126, n128, n130, n132, n134,
         n136, n138, n140, n142, n144, n146, n148, n150, n152, n154, n4, n5,
         n6, n7, n8, n9, n11, n14, n24, n27, n32, n33, n38, n44, n46, n50, n51,
         n52, n54, n56, n65, n66, n73, n74, n81, n82, n89, n90, n98, n99, n104,
         n155, n156, n157, n158, n159, n160, n161, n162, n163, n164, n165,
         n166, n167, n168, n169, n170, n171, n172, n173, n174, n175, n176,
         n177, n178, n179, n180, n181, n182, n183, n184, n185, n186;

  SDFFRQX2M \ALU_OUT_reg[7]  ( .D(n138), .SI(ALU_OUT[6]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[7]) );
  SDFFRQX2M \ALU_OUT_reg[6]  ( .D(n136), .SI(ALU_OUT[5]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[6]) );
  SDFFRQX2M \ALU_OUT_reg[5]  ( .D(n134), .SI(ALU_OUT[4]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[5]) );
  SDFFRQX2M \ALU_OUT_reg[4]  ( .D(n132), .SI(ALU_OUT[3]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[4]) );
  SDFFRQX2M \ALU_OUT_reg[3]  ( .D(n130), .SI(ALU_OUT[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[3]) );
  SDFFRQX2M \ALU_OUT_reg[2]  ( .D(n128), .SI(ALU_OUT[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[2]) );
  SDFFRQX2M \ALU_OUT_reg[1]  ( .D(n126), .SI(ALU_OUT[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[1]) );
  SDFFRQX2M \ALU_OUT_reg[0]  ( .D(n124), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(ALU_OUT[0]) );
  SDFFRQX2M \ALU_OUT_reg[8]  ( .D(n140), .SI(ALU_OUT[7]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[8]) );
  SDFFRQX2M \ALU_OUT_reg[15]  ( .D(n154), .SI(ALU_OUT[14]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[15]) );
  SDFFRQX2M \ALU_OUT_reg[14]  ( .D(n152), .SI(ALU_OUT[13]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[14]) );
  SDFFRQX2M \ALU_OUT_reg[13]  ( .D(n150), .SI(ALU_OUT[12]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[13]) );
  SDFFRQX2M \ALU_OUT_reg[12]  ( .D(n148), .SI(ALU_OUT[11]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[12]) );
  SDFFRQX2M \ALU_OUT_reg[11]  ( .D(n146), .SI(ALU_OUT[10]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[11]) );
  SDFFRQX2M \ALU_OUT_reg[10]  ( .D(n144), .SI(ALU_OUT[9]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[10]) );
  SDFFRQX2M \ALU_OUT_reg[9]  ( .D(n142), .SI(ALU_OUT[8]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_OUT[9]) );
  SDFFRQX1M OUT_VALID_reg ( .D(n122), .SI(ALU_OUT[15]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(OUT_VALID) );
  BUFX2M U4 ( .A(A[6]), .Y(n24) );
  INVX2M U7 ( .A(Enable), .Y(n186) );
  INVX2M U8 ( .A(n105), .Y(n168) );
  INVX2M U9 ( .A(n26), .Y(n170) );
  INVX2M U10 ( .A(n25), .Y(n172) );
  NOR3BX2M U11 ( .AN(n31), .B(n169), .C(n174), .Y(n43) );
  NOR3BX2M U12 ( .AN(n95), .B(n175), .C(n4), .Y(n29) );
  NOR3BX2M U13 ( .AN(n95), .B(n169), .C(n174), .Y(n45) );
  NOR2BX2M U14 ( .AN(n109), .B(n4), .Y(n19) );
  NOR2BX2M U15 ( .AN(n45), .B(n175), .Y(n20) );
  NAND2X2M U16 ( .A(n109), .B(n4), .Y(n26) );
  NAND2X2M U17 ( .A(n13), .B(Enable), .Y(n25) );
  NAND2X2M U18 ( .A(n31), .B(n169), .Y(n105) );
  INVX2M U19 ( .A(n28), .Y(n171) );
  INVX2M U20 ( .A(n37), .Y(n173) );
  AND2X2M U21 ( .A(n29), .B(n174), .Y(n61) );
  AND3X2M U22 ( .A(n45), .B(n175), .C(N157), .Y(n21) );
  INVX2M U23 ( .A(n4), .Y(n169) );
  INVX2M U24 ( .A(n36), .Y(n167) );
  NAND4X2M U25 ( .A(n91), .B(n92), .C(n93), .D(n94), .Y(n136) );
  AOI222X1M U26 ( .A0(n5), .A1(n96), .B0(N95), .B1(n19), .C0(n97), .C1(n166), 
        .Y(n93) );
  AOI222X1M U27 ( .A0(N104), .A1(n61), .B0(N113), .B1(n62), .C0(n27), .C1(n20), 
        .Y(n94) );
  AOI222X1M U28 ( .A0(n24), .A1(n173), .B0(n14), .B1(n43), .C0(N129), .C1(n35), 
        .Y(n92) );
  AOI211X2M U29 ( .A0(N106), .A1(n61), .B0(n172), .C0(n171), .Y(n112) );
  INVX2M U30 ( .A(n5), .Y(n166) );
  NOR3BX2M U31 ( .AN(n95), .B(ALU_FUN[0]), .C(ALU_FUN[2]), .Y(n109) );
  OAI221X1M U32 ( .A0(ALU_FUN[1]), .A1(n174), .B0(n4), .B1(ALU_FUN[2]), .C0(
        ALU_FUN[0]), .Y(n12) );
  AOI221XLM U33 ( .A0(n27), .A1(n170), .B0(n172), .B1(n179), .C0(n171), .Y(
        n107) );
  AOI221XLM U34 ( .A0(n170), .A1(n179), .B0(n27), .B1(n167), .C0(n173), .Y(
        n106) );
  NOR4X1M U35 ( .A(n55), .B(n175), .C(ALU_FUN[2]), .D(n4), .Y(n35) );
  AOI221XLM U36 ( .A0(n170), .A1(n160), .B0(n167), .B1(n7), .C0(n173), .Y(n49)
         );
  AOI221XLM U37 ( .A0(N99), .A1(n29), .B0(N108), .B1(n168), .C0(n53), .Y(n48)
         );
  NOR4BX1M U38 ( .AN(N156), .B(n175), .C(n169), .D(n55), .Y(n53) );
  AOI221XLM U39 ( .A0(n170), .A1(n7), .B0(n172), .B1(n160), .C0(n171), .Y(n47)
         );
  OAI221X1M U40 ( .A0(n6), .A1(n25), .B0(n26), .B1(n185), .C0(n28), .Y(n23) );
  OAI221X1M U41 ( .A0(n8), .A1(n25), .B0(n26), .B1(n184), .C0(n28), .Y(n64) );
  OAI221X1M U42 ( .A0(n9), .A1(n25), .B0(n26), .B1(n183), .C0(n28), .Y(n72) );
  OAI221X1M U43 ( .A0(n11), .A1(n25), .B0(n26), .B1(n182), .C0(n28), .Y(n80)
         );
  OAI221X1M U44 ( .A0(n14), .A1(n25), .B0(n26), .B1(n181), .C0(n28), .Y(n88)
         );
  OAI221X1M U45 ( .A0(n24), .A1(n25), .B0(n26), .B1(n180), .C0(n28), .Y(n97)
         );
  OAI221X1M U46 ( .A0(n36), .A1(n184), .B0(n8), .B1(n26), .C0(n37), .Y(n63) );
  OAI221X1M U47 ( .A0(n36), .A1(n183), .B0(n9), .B1(n26), .C0(n37), .Y(n71) );
  OAI221X1M U48 ( .A0(n36), .A1(n182), .B0(n11), .B1(n26), .C0(n37), .Y(n79)
         );
  OAI221X1M U49 ( .A0(n36), .A1(n181), .B0(n14), .B1(n26), .C0(n37), .Y(n87)
         );
  OAI221X1M U50 ( .A0(n36), .A1(n180), .B0(n24), .B1(n26), .C0(n37), .Y(n96)
         );
  OAI221X1M U51 ( .A0(n185), .A1(n36), .B0(n6), .B1(n26), .C0(n37), .Y(n34) );
  AOI21X2M U52 ( .A0(ALU_FUN[1]), .A1(n4), .B0(n12), .Y(n13) );
  NAND4X2M U53 ( .A(Enable), .B(ALU_FUN[1]), .C(n120), .D(ALU_FUN[2]), .Y(n28)
         );
  NOR2X2M U54 ( .A(n4), .B(ALU_FUN[0]), .Y(n120) );
  NAND2X2M U55 ( .A(n29), .B(ALU_FUN[2]), .Y(n37) );
  NAND2X2M U56 ( .A(n95), .B(n108), .Y(n36) );
  OAI32X1M U57 ( .A0(n169), .A1(ALU_FUN[2]), .A2(n175), .B0(n4), .B1(n174), 
        .Y(n108) );
  INVX2M U58 ( .A(ALU_FUN[0]), .Y(n175) );
  NOR2X2M U59 ( .A(n55), .B(ALU_FUN[0]), .Y(n31) );
  NAND2X2M U60 ( .A(Enable), .B(ALU_FUN[1]), .Y(n55) );
  NOR2X2M U61 ( .A(n105), .B(ALU_FUN[2]), .Y(n62) );
  NOR2X2M U62 ( .A(n186), .B(ALU_FUN[1]), .Y(n95) );
  INVX2M U63 ( .A(ALU_FUN[2]), .Y(n174) );
  BUFX2M U64 ( .A(ALU_FUN[3]), .Y(n4) );
  OAI2BB1X2M U65 ( .A0N(N98), .A1N(n29), .B0(n30), .Y(n22) );
  AOI32X1M U66 ( .A0(n31), .A1(n4), .A2(N155), .B0(N107), .B1(n168), .Y(n30)
         );
  INVX2M U67 ( .A(n27), .Y(n179) );
  INVX2M U68 ( .A(n24), .Y(n180) );
  INVX2M U69 ( .A(n6), .Y(n185) );
  INVX2M U70 ( .A(n9), .Y(n183) );
  INVX2M U71 ( .A(n8), .Y(n184) );
  INVX2M U72 ( .A(n11), .Y(n182) );
  INVX2M U73 ( .A(n14), .Y(n181) );
  INVX2M U74 ( .A(n7), .Y(n160) );
  AOI22X1M U75 ( .A0(n171), .A1(n185), .B0(ALU_OUT[0]), .B1(n186), .Y(n15) );
  AOI22X1M U76 ( .A0(n171), .A1(n184), .B0(ALU_OUT[2]), .B1(n186), .Y(n57) );
  AOI22X1M U77 ( .A0(n171), .A1(n183), .B0(ALU_OUT[3]), .B1(n186), .Y(n67) );
  AOI22X1M U78 ( .A0(n171), .A1(n182), .B0(ALU_OUT[4]), .B1(n186), .Y(n75) );
  AOI22X1M U79 ( .A0(n171), .A1(n181), .B0(ALU_OUT[5]), .B1(n186), .Y(n83) );
  AOI22X1M U80 ( .A0(n171), .A1(n180), .B0(ALU_OUT[6]), .B1(n186), .Y(n91) );
  NAND2X2M U81 ( .A(n113), .B(n112), .Y(n142) );
  AOI22X1M U82 ( .A0(N116), .A1(n168), .B0(ALU_OUT[9]), .B1(n186), .Y(n113) );
  NAND2X2M U83 ( .A(n114), .B(n112), .Y(n144) );
  AOI22X1M U84 ( .A0(N117), .A1(n168), .B0(ALU_OUT[10]), .B1(n186), .Y(n114)
         );
  NAND2X2M U85 ( .A(n115), .B(n112), .Y(n146) );
  AOI22X1M U86 ( .A0(N118), .A1(n168), .B0(ALU_OUT[11]), .B1(n186), .Y(n115)
         );
  NAND2X2M U87 ( .A(n116), .B(n112), .Y(n148) );
  AOI22X1M U88 ( .A0(N119), .A1(n168), .B0(ALU_OUT[12]), .B1(n186), .Y(n116)
         );
  NAND2XLM U89 ( .A(n117), .B(n112), .Y(n150) );
  AOI22X1M U90 ( .A0(N120), .A1(n168), .B0(ALU_OUT[13]), .B1(n186), .Y(n117)
         );
  NAND2XLM U91 ( .A(n118), .B(n112), .Y(n152) );
  AOI22X1M U92 ( .A0(N121), .A1(n168), .B0(ALU_OUT[14]), .B1(n186), .Y(n118)
         );
  NAND2XLM U93 ( .A(n119), .B(n112), .Y(n154) );
  AOI22X1M U94 ( .A0(N122), .A1(n168), .B0(ALU_OUT[15]), .B1(n186), .Y(n119)
         );
  AOI22X1M U95 ( .A0(n171), .A1(n160), .B0(ALU_OUT[1]), .B1(n186), .Y(n41) );
  AOI22X1M U96 ( .A0(n171), .A1(n179), .B0(ALU_OUT[7]), .B1(n186), .Y(n102) );
  OAI2B11X2M U97 ( .A1N(N115), .A0(n105), .B0(n110), .C0(n111), .Y(n140) );
  AOI32X1M U98 ( .A0(n31), .A1(ALU_FUN[2]), .A2(n27), .B0(N97), .B1(n19), .Y(
        n110) );
  AOI21BX1M U99 ( .A0(ALU_OUT[8]), .A1(n186), .B0N(n112), .Y(n111) );
  NAND4X2M U100 ( .A(n15), .B(n16), .C(n17), .D(n18), .Y(n124) );
  AOI22X1M U101 ( .A0(n22), .A1(n174), .B0(n23), .B1(n161), .Y(n17) );
  AOI221XLM U102 ( .A0(N89), .A1(n19), .B0(n7), .B1(n20), .C0(n21), .Y(n18) );
  AOI222X1M U103 ( .A0(n173), .A1(n6), .B0(B[0]), .B1(n34), .C0(N123), .C1(n35), .Y(n16) );
  NAND4X2M U104 ( .A(n57), .B(n58), .C(n59), .D(n60), .Y(n128) );
  AOI222X1M U105 ( .A0(B[2]), .A1(n63), .B0(N91), .B1(n19), .C0(n64), .C1(n163), .Y(n59) );
  AOI222X1M U106 ( .A0(N100), .A1(n61), .B0(N109), .B1(n62), .C0(n9), .C1(n20), 
        .Y(n60) );
  AOI222X1M U107 ( .A0(n8), .A1(n173), .B0(n43), .B1(n7), .C0(N125), .C1(n35), 
        .Y(n58) );
  NAND4X2M U108 ( .A(n67), .B(n68), .C(n69), .D(n70), .Y(n130) );
  AOI222X1M U109 ( .A0(B[3]), .A1(n71), .B0(N92), .B1(n19), .C0(n72), .C1(n165), .Y(n69) );
  AOI222X1M U110 ( .A0(N101), .A1(n61), .B0(N110), .B1(n62), .C0(n11), .C1(n20), .Y(n70) );
  AOI222X1M U111 ( .A0(n9), .A1(n173), .B0(n43), .B1(n8), .C0(N126), .C1(n35), 
        .Y(n68) );
  NAND4X2M U112 ( .A(n75), .B(n76), .C(n77), .D(n78), .Y(n132) );
  AOI222X1M U113 ( .A0(B[4]), .A1(n79), .B0(N93), .B1(n19), .C0(n80), .C1(n177), .Y(n77) );
  AOI222X1M U114 ( .A0(N102), .A1(n61), .B0(N111), .B1(n62), .C0(n14), .C1(n20), .Y(n78) );
  AOI222X1M U115 ( .A0(n11), .A1(n173), .B0(n9), .B1(n43), .C0(N127), .C1(n35), 
        .Y(n76) );
  NAND4X2M U116 ( .A(n83), .B(n84), .C(n85), .D(n86), .Y(n134) );
  AOI222X1M U117 ( .A0(B[5]), .A1(n87), .B0(N94), .B1(n19), .C0(n88), .C1(n176), .Y(n85) );
  AOI222X1M U118 ( .A0(N103), .A1(n61), .B0(N112), .B1(n62), .C0(n24), .C1(n20), .Y(n86) );
  AOI222X1M U119 ( .A0(n14), .A1(n173), .B0(n11), .B1(n43), .C0(N128), .C1(n35), .Y(n84) );
  NAND4BX1M U120 ( .AN(n100), .B(n101), .C(n102), .D(n103), .Y(n138) );
  OAI2B2X1M U121 ( .A1N(B[7]), .A0(n106), .B0(B[7]), .B1(n107), .Y(n100) );
  AOI222X1M U122 ( .A0(n27), .A1(n173), .B0(n24), .B1(n43), .C0(N130), .C1(n35), .Y(n103) );
  AOI222X1M U123 ( .A0(N96), .A1(n19), .B0(N114), .B1(n62), .C0(N105), .C1(n61), .Y(n101) );
  NAND4BX1M U124 ( .AN(n39), .B(n40), .C(n41), .D(n42), .Y(n126) );
  AOI221XLM U125 ( .A0(N90), .A1(n19), .B0(n8), .B1(n20), .C0(n21), .Y(n40) );
  OAI222X1M U126 ( .A0(B[1]), .A1(n47), .B0(ALU_FUN[2]), .B1(n48), .C0(n49), 
        .C1(n178), .Y(n39) );
  AOI222X1M U127 ( .A0(n173), .A1(n7), .B0(n43), .B1(n6), .C0(N124), .C1(n35), 
        .Y(n42) );
  OAI2BB2X1M U128 ( .B0(n10), .B1(n186), .A0N(OUT_VALID), .A1N(n186), .Y(n122)
         );
  NOR3X2M U129 ( .A(n12), .B(n13), .C(n174), .Y(n10) );
  INVX2M U130 ( .A(n32), .Y(n162) );
  INVX2M U131 ( .A(n66), .Y(n164) );
  BUFX2M U132 ( .A(A[1]), .Y(n7) );
  BUFX2M U133 ( .A(A[7]), .Y(n27) );
  BUFX2M U151 ( .A(A[0]), .Y(n6) );
  BUFX2M U152 ( .A(A[3]), .Y(n9) );
  BUFX2M U153 ( .A(A[2]), .Y(n8) );
  BUFX2M U154 ( .A(A[4]), .Y(n11) );
  BUFX2M U155 ( .A(A[5]), .Y(n14) );
  BUFX2M U156 ( .A(B[6]), .Y(n5) );
  INVX2M U157 ( .A(B[0]), .Y(n161) );
  INVX2M U158 ( .A(B[2]), .Y(n163) );
  INVX2M U159 ( .A(B[3]), .Y(n165) );
  INVX2M U160 ( .A(B[1]), .Y(n178) );
  INVX2M U161 ( .A(B[4]), .Y(n177) );
  INVX2M U162 ( .A(B[5]), .Y(n176) );
  NOR2X1M U163 ( .A(n179), .B(B[7]), .Y(n156) );
  NAND2BX1M U164 ( .AN(B[4]), .B(n11), .Y(n82) );
  NAND2BX1M U165 ( .AN(n11), .B(B[4]), .Y(n46) );
  CLKNAND2X2M U166 ( .A(n82), .B(n46), .Y(n90) );
  NOR2X1M U167 ( .A(n165), .B(n9), .Y(n73) );
  NOR2X1M U168 ( .A(n163), .B(n8), .Y(n44) );
  NOR2X1M U169 ( .A(n161), .B(n6), .Y(n32) );
  CLKNAND2X2M U170 ( .A(n8), .B(n163), .Y(n81) );
  NAND2BX1M U171 ( .AN(n44), .B(n81), .Y(n56) );
  AOI21X1M U172 ( .A0(n32), .A1(n160), .B0(B[1]), .Y(n33) );
  AOI211X1M U173 ( .A0(n7), .A1(n162), .B0(n56), .C0(n33), .Y(n38) );
  CLKNAND2X2M U174 ( .A(n9), .B(n165), .Y(n74) );
  OAI31X1M U175 ( .A0(n73), .A1(n44), .A2(n38), .B0(n74), .Y(n50) );
  NAND2BX1M U176 ( .AN(n14), .B(B[5]), .Y(n104) );
  OAI211X1M U177 ( .A0(n90), .A1(n50), .B0(n46), .C0(n104), .Y(n51) );
  NAND2BX1M U178 ( .AN(B[5]), .B(n14), .Y(n89) );
  XNOR2X1M U179 ( .A(n24), .B(n5), .Y(n99) );
  AOI32X1M U180 ( .A0(n51), .A1(n89), .A2(n99), .B0(n5), .B1(n180), .Y(n52) );
  CLKNAND2X2M U181 ( .A(B[7]), .B(n179), .Y(n157) );
  OAI21X1M U182 ( .A0(n156), .A1(n52), .B0(n157), .Y(N157) );
  CLKNAND2X2M U183 ( .A(n6), .B(n161), .Y(n65) );
  OA21X1M U184 ( .A0(n65), .A1(n160), .B0(B[1]), .Y(n54) );
  AOI211X1M U185 ( .A0(n65), .A1(n160), .B0(n56), .C0(n54), .Y(n66) );
  AOI31X1M U186 ( .A0(n164), .A1(n81), .A2(n74), .B0(n73), .Y(n98) );
  OAI2B11X1M U187 ( .A1N(n98), .A0(n90), .B0(n89), .C0(n82), .Y(n155) );
  AOI32X1M U188 ( .A0(n155), .A1(n104), .A2(n99), .B0(n24), .B1(n166), .Y(n158) );
  AOI2B1X1M U189 ( .A1N(n158), .A0(n157), .B0(n156), .Y(n159) );
  CLKINVX1M U190 ( .A(n159), .Y(N156) );
  NOR2X1M U191 ( .A(N157), .B(N156), .Y(N155) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW_div_uns_0 div_31 ( .a({n27, n24, n14, n11, n9, 
        n8, n7, n6}), .b({B[7], n5, B[5:0]}), .quotient({N130, N129, N128, 
        N127, N126, N125, N124, N123}) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_sub_0 sub_29 ( .A({1'b0, n27, n24, n14, n11, 
        n9, n8, n7, n6}), .B({1'b0, B[7], n5, B[5:0]}), .CI(1'b0), .DIFF({N106, 
        N105, N104, N103, N102, N101, N100, N99, N98}) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_add_0 add_28 ( .A({1'b0, n27, n24, n14, n11, 
        n9, n8, n7, n6}), .B({1'b0, B[7], n5, B[5:0]}), .CI(1'b0), .SUM({N97, 
        N96, N95, N94, N93, N92, N91, N90, N89}) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW02_mult_0 mult_30 ( .A({n27, n24, n14, n11, n9, 
        n8, n7, n6}), .B({B[7], n5, B[5:0]}), .TC(1'b0), .PRODUCT({N122, N121, 
        N120, N119, N118, N117, N116, N115, N114, N113, N112, N111, N110, N109, 
        N108, N107}) );
endmodule


module CLK_GATE ( test_en, CLK_EN, CLK, GATED_CLK );
  input test_en, CLK_EN, CLK;
  output GATED_CLK;
  wire   _0_net_;

  TLATNCAX4M U0 ( .E(_0_net_), .CK(CLK), .ECK(GATED_CLK) );
  OR2X2M U1 ( .A(CLK_EN), .B(test_en), .Y(_0_net_) );
endmodule


module FIFO_MEM_CNTRL_FIFO_DEPTH4_DATA_WIDTH8_test_1 ( W_CLK, W_RST, W_INC, 
        FULL, W_DATA, w_addr, r_addr, R_DATA, test_si, test_so, test_se );
  input [7:0] W_DATA;
  input [1:0] w_addr;
  input [1:0] r_addr;
  output [7:0] R_DATA;
  input W_CLK, W_RST, W_INC, FULL, test_si, test_se;
  output test_so;
  wire   N6, N7, \MEM[0][7] , \MEM[0][6] , \MEM[0][5] , \MEM[0][4] ,
         \MEM[0][3] , \MEM[0][2] , \MEM[0][1] , \MEM[0][0] , \MEM[1][7] ,
         \MEM[1][6] , \MEM[1][5] , \MEM[1][4] , \MEM[1][3] , \MEM[1][2] ,
         \MEM[1][1] , \MEM[1][0] , \MEM[2][7] , \MEM[2][6] , \MEM[2][5] ,
         \MEM[2][4] , \MEM[2][3] , \MEM[2][2] , \MEM[2][1] , \MEM[2][0] ,
         \MEM[3][7] , \MEM[3][6] , \MEM[3][5] , \MEM[3][4] , \MEM[3][3] ,
         \MEM[3][2] , \MEM[3][1] , \MEM[3][0] , n43, n44, n45, n46, n47, n48,
         n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62,
         n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76,
         n77, n78, n79, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n80,
         n81, n84;
  assign N6 = r_addr[0];
  assign N7 = r_addr[1];
  assign test_so = \MEM[3][7] ;

  SDFFRQX2M \MEM_reg[1][3]  ( .D(n67), .SI(\MEM[1][2] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[1][3] ) );
  SDFFRQX2M \MEM_reg[1][2]  ( .D(n66), .SI(\MEM[1][1] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[1][2] ) );
  SDFFRQX2M \MEM_reg[1][1]  ( .D(n65), .SI(\MEM[1][0] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[1][1] ) );
  SDFFRQX2M \MEM_reg[1][0]  ( .D(n64), .SI(\MEM[0][7] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[1][0] ) );
  SDFFRQX2M \MEM_reg[3][3]  ( .D(n51), .SI(\MEM[3][2] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[3][3] ) );
  SDFFRQX2M \MEM_reg[3][2]  ( .D(n50), .SI(\MEM[3][1] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[3][2] ) );
  SDFFRQX2M \MEM_reg[3][1]  ( .D(n49), .SI(\MEM[3][0] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[3][1] ) );
  SDFFRQX2M \MEM_reg[3][0]  ( .D(n48), .SI(\MEM[2][7] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[3][0] ) );
  SDFFRQX2M \MEM_reg[2][3]  ( .D(n59), .SI(\MEM[2][2] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[2][3] ) );
  SDFFRQX2M \MEM_reg[2][2]  ( .D(n58), .SI(\MEM[2][1] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[2][2] ) );
  SDFFRQX2M \MEM_reg[2][1]  ( .D(n57), .SI(\MEM[2][0] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[2][1] ) );
  SDFFRQX2M \MEM_reg[2][0]  ( .D(n56), .SI(\MEM[1][7] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[2][0] ) );
  SDFFRQX2M \MEM_reg[0][3]  ( .D(n75), .SI(\MEM[0][2] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][3] ) );
  SDFFRQX2M \MEM_reg[0][2]  ( .D(n74), .SI(\MEM[0][1] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][2] ) );
  SDFFRQX2M \MEM_reg[0][1]  ( .D(n73), .SI(\MEM[0][0] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][1] ) );
  SDFFRQX2M \MEM_reg[0][0]  ( .D(n72), .SI(test_si), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][0] ) );
  SDFFRQX2M \MEM_reg[1][7]  ( .D(n71), .SI(\MEM[1][6] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[1][7] ) );
  SDFFRQX2M \MEM_reg[1][6]  ( .D(n70), .SI(\MEM[1][5] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[1][6] ) );
  SDFFRQX2M \MEM_reg[1][5]  ( .D(n69), .SI(\MEM[1][4] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[1][5] ) );
  SDFFRQX2M \MEM_reg[1][4]  ( .D(n68), .SI(\MEM[1][3] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[1][4] ) );
  SDFFRQX2M \MEM_reg[3][7]  ( .D(n55), .SI(\MEM[3][6] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[3][7] ) );
  SDFFRQX2M \MEM_reg[3][6]  ( .D(n54), .SI(\MEM[3][5] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[3][6] ) );
  SDFFRQX2M \MEM_reg[3][5]  ( .D(n53), .SI(\MEM[3][4] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[3][5] ) );
  SDFFRQX2M \MEM_reg[3][4]  ( .D(n52), .SI(\MEM[3][3] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[3][4] ) );
  SDFFRQX2M \MEM_reg[2][7]  ( .D(n63), .SI(\MEM[2][6] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[2][7] ) );
  SDFFRQX2M \MEM_reg[2][6]  ( .D(n62), .SI(\MEM[2][5] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[2][6] ) );
  SDFFRQX2M \MEM_reg[2][5]  ( .D(n61), .SI(\MEM[2][4] ), .SE(n84), .CK(W_CLK), 
        .RN(W_RST), .Q(\MEM[2][5] ) );
  SDFFRQX2M \MEM_reg[2][4]  ( .D(n60), .SI(\MEM[2][3] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[2][4] ) );
  SDFFRQX2M \MEM_reg[0][7]  ( .D(n79), .SI(\MEM[0][6] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][7] ) );
  SDFFRQX2M \MEM_reg[0][6]  ( .D(n78), .SI(\MEM[0][5] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][6] ) );
  SDFFRQX2M \MEM_reg[0][5]  ( .D(n77), .SI(\MEM[0][4] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][5] ) );
  SDFFRQX2M \MEM_reg[0][4]  ( .D(n76), .SI(\MEM[0][3] ), .SE(n84), .CK(W_CLK), 
        .RN(n33), .Q(\MEM[0][4] ) );
  INVX2M U34 ( .A(n34), .Y(n33) );
  NOR2BX2M U35 ( .AN(W_INC), .B(FULL), .Y(n44) );
  INVX2M U36 ( .A(W_RST), .Y(n34) );
  NAND3X2M U37 ( .A(n35), .B(n36), .C(n44), .Y(n47) );
  NAND3X2M U38 ( .A(n44), .B(n35), .C(w_addr[1]), .Y(n45) );
  NAND3X2M U39 ( .A(n44), .B(n36), .C(w_addr[0]), .Y(n46) );
  NAND3X2M U40 ( .A(w_addr[0]), .B(n44), .C(w_addr[1]), .Y(n43) );
  OAI2BB2X1M U41 ( .B0(n43), .B1(n81), .A0N(\MEM[3][0] ), .A1N(n43), .Y(n48)
         );
  OAI2BB2X1M U42 ( .B0(n43), .B1(n80), .A0N(\MEM[3][1] ), .A1N(n43), .Y(n49)
         );
  OAI2BB2X1M U43 ( .B0(n43), .B1(n42), .A0N(\MEM[3][2] ), .A1N(n43), .Y(n50)
         );
  OAI2BB2X1M U44 ( .B0(n43), .B1(n41), .A0N(\MEM[3][3] ), .A1N(n43), .Y(n51)
         );
  OAI2BB2X1M U45 ( .B0(n43), .B1(n40), .A0N(\MEM[3][4] ), .A1N(n43), .Y(n52)
         );
  OAI2BB2X1M U46 ( .B0(n43), .B1(n39), .A0N(\MEM[3][5] ), .A1N(n43), .Y(n53)
         );
  OAI2BB2X1M U47 ( .B0(n43), .B1(n38), .A0N(\MEM[3][6] ), .A1N(n43), .Y(n54)
         );
  OAI2BB2X1M U48 ( .B0(n43), .B1(n37), .A0N(\MEM[3][7] ), .A1N(n43), .Y(n55)
         );
  OAI2BB2X1M U49 ( .B0(n81), .B1(n45), .A0N(\MEM[2][0] ), .A1N(n45), .Y(n56)
         );
  OAI2BB2X1M U50 ( .B0(n80), .B1(n45), .A0N(\MEM[2][1] ), .A1N(n45), .Y(n57)
         );
  OAI2BB2X1M U51 ( .B0(n42), .B1(n45), .A0N(\MEM[2][2] ), .A1N(n45), .Y(n58)
         );
  OAI2BB2X1M U52 ( .B0(n41), .B1(n45), .A0N(\MEM[2][3] ), .A1N(n45), .Y(n59)
         );
  OAI2BB2X1M U53 ( .B0(n40), .B1(n45), .A0N(\MEM[2][4] ), .A1N(n45), .Y(n60)
         );
  OAI2BB2X1M U54 ( .B0(n39), .B1(n45), .A0N(\MEM[2][5] ), .A1N(n45), .Y(n61)
         );
  OAI2BB2X1M U55 ( .B0(n38), .B1(n45), .A0N(\MEM[2][6] ), .A1N(n45), .Y(n62)
         );
  OAI2BB2X1M U56 ( .B0(n37), .B1(n45), .A0N(\MEM[2][7] ), .A1N(n45), .Y(n63)
         );
  OAI2BB2X1M U57 ( .B0(n81), .B1(n46), .A0N(\MEM[1][0] ), .A1N(n46), .Y(n64)
         );
  OAI2BB2X1M U58 ( .B0(n80), .B1(n46), .A0N(\MEM[1][1] ), .A1N(n46), .Y(n65)
         );
  OAI2BB2X1M U59 ( .B0(n42), .B1(n46), .A0N(\MEM[1][2] ), .A1N(n46), .Y(n66)
         );
  OAI2BB2X1M U60 ( .B0(n41), .B1(n46), .A0N(\MEM[1][3] ), .A1N(n46), .Y(n67)
         );
  OAI2BB2X1M U61 ( .B0(n40), .B1(n46), .A0N(\MEM[1][4] ), .A1N(n46), .Y(n68)
         );
  OAI2BB2X1M U62 ( .B0(n39), .B1(n46), .A0N(\MEM[1][5] ), .A1N(n46), .Y(n69)
         );
  OAI2BB2X1M U63 ( .B0(n38), .B1(n46), .A0N(\MEM[1][6] ), .A1N(n46), .Y(n70)
         );
  OAI2BB2X1M U64 ( .B0(n37), .B1(n46), .A0N(\MEM[1][7] ), .A1N(n46), .Y(n71)
         );
  OAI2BB2X1M U65 ( .B0(n81), .B1(n47), .A0N(\MEM[0][0] ), .A1N(n47), .Y(n72)
         );
  OAI2BB2X1M U66 ( .B0(n80), .B1(n47), .A0N(\MEM[0][1] ), .A1N(n47), .Y(n73)
         );
  OAI2BB2X1M U67 ( .B0(n42), .B1(n47), .A0N(\MEM[0][2] ), .A1N(n47), .Y(n74)
         );
  OAI2BB2X1M U68 ( .B0(n41), .B1(n47), .A0N(\MEM[0][3] ), .A1N(n47), .Y(n75)
         );
  OAI2BB2X1M U69 ( .B0(n40), .B1(n47), .A0N(\MEM[0][4] ), .A1N(n47), .Y(n76)
         );
  OAI2BB2X1M U70 ( .B0(n39), .B1(n47), .A0N(\MEM[0][5] ), .A1N(n47), .Y(n77)
         );
  OAI2BB2X1M U71 ( .B0(n38), .B1(n47), .A0N(\MEM[0][6] ), .A1N(n47), .Y(n78)
         );
  OAI2BB2X1M U72 ( .B0(n37), .B1(n47), .A0N(\MEM[0][7] ), .A1N(n47), .Y(n79)
         );
  MX4X1M U73 ( .A(\MEM[0][7] ), .B(\MEM[1][7] ), .C(\MEM[2][7] ), .D(
        \MEM[3][7] ), .S0(N6), .S1(N7), .Y(R_DATA[7]) );
  MX4X1M U74 ( .A(\MEM[0][6] ), .B(\MEM[1][6] ), .C(\MEM[2][6] ), .D(
        \MEM[3][6] ), .S0(N6), .S1(N7), .Y(R_DATA[6]) );
  MX4X1M U75 ( .A(\MEM[0][2] ), .B(\MEM[1][2] ), .C(\MEM[2][2] ), .D(
        \MEM[3][2] ), .S0(N6), .S1(N7), .Y(R_DATA[2]) );
  MX4X1M U76 ( .A(\MEM[0][3] ), .B(\MEM[1][3] ), .C(\MEM[2][3] ), .D(
        \MEM[3][3] ), .S0(N6), .S1(N7), .Y(R_DATA[3]) );
  MX4X1M U77 ( .A(\MEM[0][4] ), .B(\MEM[1][4] ), .C(\MEM[2][4] ), .D(
        \MEM[3][4] ), .S0(N6), .S1(N7), .Y(R_DATA[4]) );
  MX4X1M U78 ( .A(\MEM[0][0] ), .B(\MEM[1][0] ), .C(\MEM[2][0] ), .D(
        \MEM[3][0] ), .S0(N6), .S1(N7), .Y(R_DATA[0]) );
  MX4X1M U79 ( .A(\MEM[0][5] ), .B(\MEM[1][5] ), .C(\MEM[2][5] ), .D(
        \MEM[3][5] ), .S0(N6), .S1(N7), .Y(R_DATA[5]) );
  MX4X1M U80 ( .A(\MEM[0][1] ), .B(\MEM[1][1] ), .C(\MEM[2][1] ), .D(
        \MEM[3][1] ), .S0(N6), .S1(N7), .Y(R_DATA[1]) );
  INVX2M U81 ( .A(W_DATA[0]), .Y(n81) );
  INVX2M U82 ( .A(W_DATA[1]), .Y(n80) );
  INVX2M U83 ( .A(W_DATA[2]), .Y(n42) );
  INVX2M U84 ( .A(W_DATA[3]), .Y(n41) );
  INVX2M U85 ( .A(W_DATA[4]), .Y(n40) );
  INVX2M U86 ( .A(W_DATA[5]), .Y(n39) );
  INVX2M U87 ( .A(W_DATA[6]), .Y(n38) );
  INVX2M U88 ( .A(W_DATA[7]), .Y(n37) );
  INVX2M U89 ( .A(w_addr[1]), .Y(n36) );
  INVX2M U90 ( .A(w_addr[0]), .Y(n35) );
  DLY1X1M U91 ( .A(test_se), .Y(n84) );
endmodule


module binary_gray_conv_WIDTH3_0 ( binary, gray );
  input [2:0] binary;
  output [2:0] gray;


  CLKXOR2X2M U1 ( .A(binary[1]), .B(binary[0]), .Y(gray[0]) );
  CLKXOR2X2M U2 ( .A(binary[2]), .B(binary[1]), .Y(gray[1]) );
  BUFX2M U3 ( .A(binary[2]), .Y(gray[2]) );
endmodule


module FIFO_RD_ADDR_WIDTH2_test_1 ( R_CLK, R_RST, R_INC, rq2_wptr, EMPTY, 
        r_addr, gray_rptr, test_si, test_so, test_se );
  input [2:0] rq2_wptr;
  output [1:0] r_addr;
  output [2:0] gray_rptr;
  input R_CLK, R_RST, R_INC, test_si, test_se;
  output EMPTY, test_so;
  wire   \r_ptr[2] , n8, n9, n10, n11, n12, n13, n14, n15, n16, n7;
  wire   [2:0] comb_gray_rptr;
  assign test_so = \r_ptr[2] ;

  SDFFRQX2M \r_ptr_reg[2]  ( .D(n14), .SI(r_addr[1]), .SE(test_se), .CK(R_CLK), 
        .RN(R_RST), .Q(\r_ptr[2] ) );
  SDFFRQX2M \r_ptr_reg[1]  ( .D(n15), .SI(r_addr[0]), .SE(test_se), .CK(R_CLK), 
        .RN(R_RST), .Q(r_addr[1]) );
  SDFFRQX2M \r_ptr_reg[0]  ( .D(n16), .SI(gray_rptr[2]), .SE(test_se), .CK(
        R_CLK), .RN(R_RST), .Q(r_addr[0]) );
  SDFFRQX2M \gray_rptr_reg[2]  ( .D(comb_gray_rptr[2]), .SI(gray_rptr[1]), 
        .SE(test_se), .CK(R_CLK), .RN(R_RST), .Q(gray_rptr[2]) );
  SDFFRQX2M \gray_rptr_reg[1]  ( .D(comb_gray_rptr[1]), .SI(gray_rptr[0]), 
        .SE(test_se), .CK(R_CLK), .RN(R_RST), .Q(gray_rptr[1]) );
  SDFFRQX2M \gray_rptr_reg[0]  ( .D(comb_gray_rptr[0]), .SI(test_si), .SE(
        test_se), .CK(R_CLK), .RN(R_RST), .Q(gray_rptr[0]) );
  INVX2M U9 ( .A(n10), .Y(EMPTY) );
  NOR2BX2M U10 ( .AN(r_addr[0]), .B(n9), .Y(n8) );
  NAND3X2M U11 ( .A(n11), .B(n12), .C(n13), .Y(n10) );
  XNOR2X2M U12 ( .A(rq2_wptr[2]), .B(comb_gray_rptr[2]), .Y(n11) );
  XNOR2X2M U13 ( .A(rq2_wptr[1]), .B(comb_gray_rptr[1]), .Y(n13) );
  XNOR2X2M U14 ( .A(rq2_wptr[0]), .B(comb_gray_rptr[0]), .Y(n12) );
  NAND2X2M U15 ( .A(R_INC), .B(n10), .Y(n9) );
  XNOR2X2M U16 ( .A(\r_ptr[2] ), .B(n7), .Y(n14) );
  NAND2X2M U17 ( .A(n8), .B(r_addr[1]), .Y(n7) );
  CLKXOR2X2M U18 ( .A(r_addr[1]), .B(n8), .Y(n15) );
  XNOR2X2M U19 ( .A(r_addr[0]), .B(n9), .Y(n16) );
  binary_gray_conv_WIDTH3_0 wr_conv ( .binary({\r_ptr[2] , r_addr}), .gray(
        comb_gray_rptr) );
endmodule


module binary_gray_conv_WIDTH3_1 ( binary, gray );
  input [2:0] binary;
  output [2:0] gray;


  CLKXOR2X2M U1 ( .A(binary[2]), .B(binary[1]), .Y(gray[1]) );
  CLKXOR2X2M U2 ( .A(binary[1]), .B(binary[0]), .Y(gray[0]) );
  BUFX2M U3 ( .A(binary[2]), .Y(gray[2]) );
endmodule


module FIFO_WR_ADDR_WIDTH2_test_1 ( W_CLK, W_RST, W_INC, wq2_rptr, FULL, 
        w_addr, gray_wptr, test_si, test_so, test_se );
  input [2:0] wq2_rptr;
  output [1:0] w_addr;
  output [2:0] gray_wptr;
  input W_CLK, W_RST, W_INC, test_si, test_se;
  output FULL, test_so;
  wire   \w_ptr[2] , n8, n9, n10, n11, n12, n13, n14, n15, n16, n7;
  wire   [2:0] comb_gray_wptr;
  assign test_so = \w_ptr[2] ;

  SDFFRQX2M \w_ptr_reg[2]  ( .D(n14), .SI(w_addr[1]), .SE(test_se), .CK(W_CLK), 
        .RN(W_RST), .Q(\w_ptr[2] ) );
  SDFFRQX2M \w_ptr_reg[0]  ( .D(n16), .SI(gray_wptr[2]), .SE(test_se), .CK(
        W_CLK), .RN(W_RST), .Q(w_addr[0]) );
  SDFFRQX2M \w_ptr_reg[1]  ( .D(n15), .SI(w_addr[0]), .SE(test_se), .CK(W_CLK), 
        .RN(W_RST), .Q(w_addr[1]) );
  SDFFRQX2M \gray_wptr_reg[2]  ( .D(comb_gray_wptr[2]), .SI(gray_wptr[1]), 
        .SE(test_se), .CK(W_CLK), .RN(W_RST), .Q(gray_wptr[2]) );
  SDFFRQX2M \gray_wptr_reg[1]  ( .D(comb_gray_wptr[1]), .SI(gray_wptr[0]), 
        .SE(test_se), .CK(W_CLK), .RN(W_RST), .Q(gray_wptr[1]) );
  SDFFRQX2M \gray_wptr_reg[0]  ( .D(comb_gray_wptr[0]), .SI(test_si), .SE(
        test_se), .CK(W_CLK), .RN(W_RST), .Q(gray_wptr[0]) );
  INVX2M U9 ( .A(n10), .Y(FULL) );
  NAND2X2M U10 ( .A(W_INC), .B(n10), .Y(n9) );
  NAND3X2M U11 ( .A(n11), .B(n12), .C(n13), .Y(n10) );
  CLKXOR2X2M U12 ( .A(wq2_rptr[2]), .B(comb_gray_wptr[2]), .Y(n12) );
  XNOR2X2M U13 ( .A(wq2_rptr[0]), .B(comb_gray_wptr[0]), .Y(n13) );
  CLKXOR2X2M U14 ( .A(wq2_rptr[1]), .B(comb_gray_wptr[1]), .Y(n11) );
  XNOR2X2M U15 ( .A(w_addr[0]), .B(n9), .Y(n16) );
  NOR2BX2M U16 ( .AN(w_addr[0]), .B(n9), .Y(n8) );
  XNOR2X2M U17 ( .A(\w_ptr[2] ), .B(n7), .Y(n14) );
  NAND2X2M U18 ( .A(n8), .B(w_addr[1]), .Y(n7) );
  CLKXOR2X2M U19 ( .A(w_addr[1]), .B(n8), .Y(n15) );
  binary_gray_conv_WIDTH3_1 wr_conv ( .binary({\w_ptr[2] , w_addr}), .gray(
        comb_gray_wptr) );
endmodule


module FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_test_0 ( CLK, RST, unsync_bus, 
        sync_bus, test_si, test_so, test_se );
  input [2:0] unsync_bus;
  output [2:0] sync_bus;
  input CLK, RST, test_si, test_se;
  output test_so;
  wire   \sync[0][1] , \sync[1][1] , \sync[2][1] ;
  assign test_so = \sync[2][1] ;

  SDFFRQX2M \sync_reg[0][0]  ( .D(\sync[0][1] ), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  SDFFRQX2M \sync_reg[1][0]  ( .D(\sync[1][1] ), .SI(\sync[0][1] ), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(sync_bus[1]) );
  SDFFRQX2M \sync_reg[2][0]  ( .D(\sync[2][1] ), .SI(\sync[1][1] ), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(sync_bus[2]) );
  SDFFRQX2M \sync_reg[0][1]  ( .D(unsync_bus[0]), .SI(sync_bus[0]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(\sync[0][1] ) );
  SDFFRQX2M \sync_reg[1][1]  ( .D(unsync_bus[1]), .SI(sync_bus[1]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(\sync[1][1] ) );
  SDFFRQX2M \sync_reg[2][1]  ( .D(unsync_bus[2]), .SI(sync_bus[2]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(\sync[2][1] ) );
endmodule


module FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_test_1 ( CLK, RST, unsync_bus, 
        sync_bus, test_si, test_so, test_se );
  input [2:0] unsync_bus;
  output [2:0] sync_bus;
  input CLK, RST, test_si, test_se;
  output test_so;
  wire   \sync[0][1] , \sync[1][1] , \sync[2][1] ;
  assign test_so = \sync[2][1] ;

  SDFFRQX2M \sync_reg[0][0]  ( .D(\sync[0][1] ), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  SDFFRQX2M \sync_reg[1][0]  ( .D(\sync[1][1] ), .SI(\sync[0][1] ), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(sync_bus[1]) );
  SDFFRQX2M \sync_reg[2][0]  ( .D(\sync[2][1] ), .SI(\sync[1][1] ), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(sync_bus[2]) );
  SDFFRQX2M \sync_reg[0][1]  ( .D(unsync_bus[0]), .SI(sync_bus[0]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(\sync[0][1] ) );
  SDFFRQX2M \sync_reg[1][1]  ( .D(unsync_bus[1]), .SI(sync_bus[1]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(\sync[1][1] ) );
  SDFFRQX2M \sync_reg[2][1]  ( .D(unsync_bus[2]), .SI(sync_bus[2]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(\sync[2][1] ) );
endmodule


module ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH4_NUM_STAGES2_test_1 ( W_CLK, W_RST, 
        W_INC, R_CLK, R_RST, R_INC, WR_DATA, EMPTY, FULL, RD_DATA, test_si, 
        test_so, test_se );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, test_si, test_se;
  output EMPTY, FULL, test_so;
  wire   n1, n2, n4, n5, n6, n7;
  wire   [1:0] w_addr;
  wire   [1:0] r_addr;
  wire   [2:0] rq2_wptr;
  wire   [2:0] gray_rptr;
  wire   [2:0] wq2_rptr;
  wire   [2:0] gray_wptr;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(W_RST), .Y(n2) );
  FIFO_MEM_CNTRL_FIFO_DEPTH4_DATA_WIDTH8_test_1 mem ( .W_CLK(W_CLK), .W_RST(n1), .W_INC(W_INC), .FULL(FULL), .W_DATA(WR_DATA), .w_addr(w_addr), .r_addr(
        r_addr), .R_DATA(RD_DATA), .test_si(test_si), .test_so(n7), .test_se(
        test_se) );
  FIFO_RD_ADDR_WIDTH2_test_1 read ( .R_CLK(R_CLK), .R_RST(R_RST), .R_INC(R_INC), .rq2_wptr(rq2_wptr), .EMPTY(EMPTY), .r_addr(r_addr), .gray_rptr(gray_rptr), 
        .test_si(n7), .test_so(n6), .test_se(test_se) );
  FIFO_WR_ADDR_WIDTH2_test_1 write ( .W_CLK(W_CLK), .W_RST(n1), .W_INC(W_INC), 
        .wq2_rptr(wq2_rptr), .FULL(FULL), .w_addr(w_addr), .gray_wptr(
        gray_wptr), .test_si(n4), .test_so(test_so), .test_se(test_se) );
  FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_test_0 sync_read ( .CLK(R_CLK), .RST(
        R_RST), .unsync_bus(gray_wptr), .sync_bus(rq2_wptr), .test_si(n6), 
        .test_so(n5), .test_se(test_se) );
  FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_test_1 sync_write ( .CLK(W_CLK), .RST(
        n1), .unsync_bus(gray_rptr), .sync_bus(wq2_rptr), .test_si(n5), 
        .test_so(n4), .test_se(test_se) );
endmodule


module PULSE_GEN_test_1 ( CLK, RST, LVL_SIG, PULSE_SIG, test_si, test_so, 
        test_se );
  input CLK, RST, LVL_SIG, test_si, test_se;
  output PULSE_SIG, test_so;
  wire   out_flop_sig;
  assign test_so = out_flop_sig;

  SDFFRQX2M out_flop_sig_reg ( .D(LVL_SIG), .SI(test_si), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(out_flop_sig) );
  NOR2BX2M U4 ( .AN(LVL_SIG), .B(out_flop_sig), .Y(PULSE_SIG) );
endmodule


module DATA_SYNC_NUM_STAGES2_BUS_WIDTH8_test_1 ( CLK, RST, bus_enable, 
        unsync_bus, enable_pulse, sync_bus, test_si, test_so, test_se );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input CLK, RST, bus_enable, test_si, test_se;
  output enable_pulse, test_so;
  wire   enable, n1, n3, n5, n7, n9, n11, n13, n15, n17, n22;
  wire   [1:0] sync;
  assign test_so = sync[1];

  SDFFRQX2M enable_reg ( .D(sync[0]), .SI(enable_pulse), .SE(test_se), .CK(CLK), .RN(RST), .Q(enable) );
  SDFFRQX2M \sync_reg[0]  ( .D(sync[1]), .SI(sync_bus[7]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync[0]) );
  SDFFRQX2M \sync_bus_reg[7]  ( .D(n17), .SI(sync_bus[6]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[7]) );
  SDFFRQX2M \sync_bus_reg[5]  ( .D(n13), .SI(sync_bus[4]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[5]) );
  SDFFRQX2M \sync_bus_reg[4]  ( .D(n11), .SI(sync_bus[3]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[4]) );
  SDFFRQX2M \sync_bus_reg[6]  ( .D(n15), .SI(sync_bus[5]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[6]) );
  SDFFRQX2M \sync_bus_reg[3]  ( .D(n9), .SI(sync_bus[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[3]) );
  SDFFRQX2M \sync_bus_reg[1]  ( .D(n5), .SI(sync_bus[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[1]) );
  SDFFRQX2M enable_pulse_reg ( .D(n22), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(enable_pulse) );
  SDFFRQX2M \sync_bus_reg[2]  ( .D(n7), .SI(sync_bus[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[2]) );
  SDFFRQX2M \sync_bus_reg[0]  ( .D(n3), .SI(enable), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(sync_bus[0]) );
  SDFFRQX2M \sync_reg[1]  ( .D(bus_enable), .SI(sync[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync[1]) );
  INVX2M U3 ( .A(n1), .Y(n22) );
  NAND2BX2M U4 ( .AN(enable), .B(sync[0]), .Y(n1) );
  AO22X1M U5 ( .A0(unsync_bus[0]), .A1(n22), .B0(sync_bus[0]), .B1(n1), .Y(n3)
         );
  AO22X1M U6 ( .A0(unsync_bus[1]), .A1(n22), .B0(sync_bus[1]), .B1(n1), .Y(n5)
         );
  AO22X1M U7 ( .A0(unsync_bus[2]), .A1(n22), .B0(sync_bus[2]), .B1(n1), .Y(n7)
         );
  AO22X1M U8 ( .A0(unsync_bus[3]), .A1(n22), .B0(sync_bus[3]), .B1(n1), .Y(n9)
         );
  AO22X1M U9 ( .A0(unsync_bus[4]), .A1(n22), .B0(sync_bus[4]), .B1(n1), .Y(n11) );
  AO22X1M U10 ( .A0(unsync_bus[5]), .A1(n22), .B0(sync_bus[5]), .B1(n1), .Y(
        n13) );
  AO22X1M U11 ( .A0(unsync_bus[6]), .A1(n22), .B0(sync_bus[6]), .B1(n1), .Y(
        n15) );
  AO22X1M U12 ( .A0(unsync_bus[7]), .A1(n22), .B0(sync_bus[7]), .B1(n1), .Y(
        n17) );
endmodule


module serializer_DATA_WIDTH8_test_1 ( CLK, RST, P_DATA, ser_en, Data_Valid, 
        busy, ser_done, ser_data, test_si, test_so, test_se );
  input [7:0] P_DATA;
  input CLK, RST, ser_en, Data_Valid, busy, test_si, test_se;
  output ser_done, ser_data, test_so;
  wire   N1, N2, \counter[3] , N12, N14, N15, N17, n1, n2, n6, n7, n9, n10,
         n14, n16, n18, n20, n22, n24, n26, n28, n33, n4, n5, n8, n11, n12,
         n34, n35, n36, n37, n40, n41;
  wire   [7:0] Data;
  assign test_so = \counter[3] ;

  SDFFRQX2M \Data_reg[5]  ( .D(n24), .SI(Data[4]), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[5]) );
  SDFFRQX2M \Data_reg[1]  ( .D(n16), .SI(Data[0]), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[1]) );
  SDFFRQX2M \Data_reg[7]  ( .D(n28), .SI(Data[6]), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[7]) );
  SDFFRQX2M \Data_reg[3]  ( .D(n20), .SI(Data[2]), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[3]) );
  SDFFRQX2M \Data_reg[6]  ( .D(n26), .SI(Data[5]), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[6]) );
  SDFFRQX2M \Data_reg[2]  ( .D(n18), .SI(Data[1]), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[2]) );
  SDFFRQX2M \Data_reg[4]  ( .D(n22), .SI(Data[3]), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[4]) );
  SDFFRQX2M \Data_reg[0]  ( .D(n14), .SI(test_si), .SE(n41), .CK(CLK), .RN(RST), .Q(Data[0]) );
  SDFFRQX2M \counter_reg[3]  ( .D(N15), .SI(n36), .SE(n41), .CK(CLK), .RN(RST), 
        .Q(\counter[3] ) );
  SDFFRQX2M \counter_reg[1]  ( .D(n11), .SI(n35), .SE(n41), .CK(CLK), .RN(RST), 
        .Q(N2) );
  SDFFRQX2M \counter_reg[0]  ( .D(N12), .SI(Data[7]), .SE(n41), .CK(CLK), .RN(
        RST), .Q(N1) );
  SDFFRX1M \counter_reg[2]  ( .D(N14), .SI(N2), .SE(n41), .CK(CLK), .RN(RST), 
        .Q(n36), .QN(n33) );
  INVX2M U4 ( .A(n2), .Y(n34) );
  INVX2M U5 ( .A(n1), .Y(n12) );
  NAND2X2M U6 ( .A(n12), .B(n7), .Y(n6) );
  NAND2BX2M U7 ( .AN(busy), .B(Data_Valid), .Y(n2) );
  AO22X1M U8 ( .A0(Data[0]), .A1(n2), .B0(P_DATA[0]), .B1(n34), .Y(n14) );
  AO22X1M U9 ( .A0(Data[1]), .A1(n2), .B0(P_DATA[1]), .B1(n34), .Y(n16) );
  AO22X1M U10 ( .A0(Data[2]), .A1(n2), .B0(P_DATA[2]), .B1(n34), .Y(n18) );
  AO22X1M U11 ( .A0(Data[3]), .A1(n2), .B0(P_DATA[3]), .B1(n34), .Y(n20) );
  AO22X1M U12 ( .A0(Data[4]), .A1(n2), .B0(P_DATA[4]), .B1(n34), .Y(n22) );
  AO22X1M U13 ( .A0(Data[5]), .A1(n2), .B0(P_DATA[5]), .B1(n34), .Y(n24) );
  AO22X1M U14 ( .A0(Data[6]), .A1(n2), .B0(P_DATA[6]), .B1(n34), .Y(n26) );
  AO22X1M U15 ( .A0(Data[7]), .A1(n2), .B0(P_DATA[7]), .B1(n34), .Y(n28) );
  OAI32X1M U16 ( .A0(n1), .A1(n7), .A2(n36), .B0(n33), .B1(n6), .Y(N14) );
  NOR3X2M U17 ( .A(\counter[3] ), .B(n33), .C(n7), .Y(ser_done) );
  NAND2X2M U18 ( .A(N2), .B(N1), .Y(n7) );
  NAND2X2M U19 ( .A(ser_en), .B(n10), .Y(n1) );
  NAND4X2M U20 ( .A(n33), .B(\counter[3] ), .C(n35), .D(n37), .Y(n10) );
  INVX2M U21 ( .A(N2), .Y(n37) );
  MX4X1M U22 ( .A(Data[0]), .B(Data[1]), .C(Data[2]), .D(Data[3]), .S0(N1), 
        .S1(N2), .Y(n8) );
  MX4X1M U23 ( .A(Data[4]), .B(Data[5]), .C(Data[6]), .D(Data[7]), .S0(N1), 
        .S1(N2), .Y(n5) );
  NOR2X2M U24 ( .A(N1), .B(n1), .Y(N12) );
  NOR2BX2M U25 ( .AN(N17), .B(n1), .Y(ser_data) );
  MX2X2M U26 ( .A(n8), .B(n5), .S0(n36), .Y(N17) );
  INVX2M U27 ( .A(N1), .Y(n35) );
  AO22X1M U28 ( .A0(n12), .A1(ser_done), .B0(\counter[3] ), .B1(n4), .Y(N15)
         );
  OAI2BB1X2M U41 ( .A0N(n12), .A1N(n33), .B0(n6), .Y(n4) );
  INVX2M U42 ( .A(n9), .Y(n11) );
  OAI211X2M U43 ( .A0(N1), .A1(N2), .B0(n12), .C0(n7), .Y(n9) );
  INVXLM U44 ( .A(test_se), .Y(n40) );
  INVXLM U45 ( .A(n40), .Y(n41) );
endmodule


module Tx_FSM_test_1 ( CLK, RST, Data_Valid, PAR_EN, ser_done, ser_en, mux_sel, 
        busy, test_si, test_so, test_se );
  output [1:0] mux_sel;
  input CLK, RST, Data_Valid, PAR_EN, ser_done, test_si, test_se;
  output ser_en, busy, test_so;
  wire   busy_c, n8, n9, n10, n11, n12, n6, n7;
  wire   [2:0] cs;
  wire   [2:0] ns;
  assign test_so = cs[2];

  SDFFRQX2M busy_reg ( .D(busy_c), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(busy) );
  SDFFRQX2M \cs_reg[0]  ( .D(ns[0]), .SI(busy), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(cs[0]) );
  SDFFRQX2M \cs_reg[1]  ( .D(ns[1]), .SI(n6), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(cs[1]) );
  SDFFRQX2M \cs_reg[2]  ( .D(ns[2]), .SI(n7), .SE(test_se), .CK(CLK), .RN(RST), 
        .Q(cs[2]) );
  NAND2X2M U7 ( .A(mux_sel[1]), .B(n10), .Y(n8) );
  INVX2M U8 ( .A(n12), .Y(mux_sel[0]) );
  XNOR2X2M U9 ( .A(cs[0]), .B(cs[1]), .Y(n10) );
  NOR2X2M U10 ( .A(n6), .B(cs[2]), .Y(n12) );
  NOR2X2M U11 ( .A(n7), .B(cs[2]), .Y(mux_sel[1]) );
  OAI22X1M U12 ( .A0(ser_done), .A1(mux_sel[0]), .B0(cs[1]), .B1(n11), .Y(
        ns[0]) );
  AOI2B1X1M U13 ( .A1N(cs[2]), .A0(Data_Valid), .B0(n12), .Y(n11) );
  INVX2M U14 ( .A(n8), .Y(ser_en) );
  OAI21X2M U15 ( .A0(cs[2]), .A1(n10), .B0(n8), .Y(ns[1]) );
  OAI21X2M U16 ( .A0(cs[0]), .A1(n7), .B0(mux_sel[0]), .Y(busy_c) );
  NOR2BX2M U17 ( .AN(mux_sel[1]), .B(n9), .Y(ns[2]) );
  AOI2B1X1M U18 ( .A1N(PAR_EN), .A0(ser_done), .B0(n6), .Y(n9) );
  INVX2M U19 ( .A(cs[1]), .Y(n7) );
  INVX2M U20 ( .A(cs[0]), .Y(n6) );
endmodule


module parity_calc_DATA_WIDTH8_test_1 ( CLK, RST, P_DATA, Data_Valid, PAR_TYP, 
        busy, par_bit, test_si, test_se );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, PAR_TYP, busy, test_si, test_se;
  output par_bit;
  wire   n1, n2, n3, n4, n5, n6, n8;

  SDFFRQX2M par_bit_reg ( .D(n8), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(par_bit) );
  XNOR2X2M U2 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n5) );
  XOR3XLM U3 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n6), .Y(n3) );
  CLKXOR2X2M U4 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n6) );
  OAI2BB2X1M U5 ( .B0(n1), .B1(n2), .A0N(par_bit), .A1N(n2), .Y(n8) );
  NAND2BX2M U6 ( .AN(busy), .B(Data_Valid), .Y(n2) );
  XOR3XLM U7 ( .A(n3), .B(PAR_TYP), .C(n4), .Y(n1) );
  XOR3XLM U8 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n5), .Y(n4) );
endmodule


module mux_SEL_WIDTH2_test_1 ( CLK, RST, mux_sel, in, out, test_si, test_se );
  input [1:0] mux_sel;
  input [3:0] in;
  input CLK, RST, test_si, test_se;
  output out;
  wire   N0, N1, mux_out;
  assign N0 = mux_sel[0];
  assign N1 = mux_sel[1];

  SDFFRQX2M out_reg ( .D(mux_out), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(out) );
  MX4X1M U4 ( .A(in[0]), .B(in[2]), .C(in[1]), .D(in[3]), .S0(N1), .S1(N0), 
        .Y(mux_out) );
endmodule


module UART_Tx_DATA_WIDTH8_test_1 ( CLK, RST, Data_Valid, P_DATA, PAR_EN, 
        PAR_TYP, TX_OUT, busy, test_si, test_se );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, PAR_EN, PAR_TYP, test_si, test_se;
  output TX_OUT, busy;
  wire   ser_en, ser_done, n1, n2, n3, n4;
  wire   [1:0] mux_sel;
  wire   [3:2] mux_in;

  INVX2M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(RST), .Y(n2) );
  serializer_DATA_WIDTH8_test_1 tx_serializer ( .CLK(CLK), .RST(n1), .P_DATA(
        P_DATA), .ser_en(ser_en), .Data_Valid(Data_Valid), .busy(busy), 
        .ser_done(ser_done), .ser_data(mux_in[2]), .test_si(n4), .test_so(n3), 
        .test_se(test_se) );
  Tx_FSM_test_1 tx_fsm ( .CLK(CLK), .RST(n1), .Data_Valid(Data_Valid), 
        .PAR_EN(PAR_EN), .ser_done(ser_done), .ser_en(ser_en), .mux_sel(
        mux_sel), .busy(busy), .test_si(mux_in[3]), .test_so(n4), .test_se(
        test_se) );
  parity_calc_DATA_WIDTH8_test_1 parity ( .CLK(CLK), .RST(n1), .P_DATA(P_DATA), 
        .Data_Valid(Data_Valid), .PAR_TYP(PAR_TYP), .busy(busy), .par_bit(
        mux_in[3]), .test_si(test_si), .test_se(test_se) );
  mux_SEL_WIDTH2_test_1 MUX ( .CLK(CLK), .RST(n1), .mux_sel(mux_sel), .in({
        mux_in, 1'b1, 1'b0}), .out(TX_OUT), .test_si(n3), .test_se(test_se) );
endmodule


module Rx_FSM_DATA_WIDTH8_test_1 ( CLK, RST, RX_IN, PAR_EN, Parity_Error, 
        Stop_Error, strt_glitch, bit_cnt, edge_cnt, Prescale, deser_en, 
        par_chk_en, strt_chk_en, stp_chk_en, data_valid, enable, dat_samp_en, 
        test_se );
  input [3:0] bit_cnt;
  input [5:0] edge_cnt;
  input [5:0] Prescale;
  input CLK, RST, RX_IN, PAR_EN, Parity_Error, Stop_Error, strt_glitch,
         test_se;
  output deser_en, par_chk_en, strt_chk_en, stp_chk_en, data_valid, enable,
         dat_samp_en;
  wire   N40, N41, N42, N43, N44, N45, N46, N47, data_valid_c, N115, N116,
         N117, N118, N119, N120, N122, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44, n45, \r99/carry[5] , \r99/carry[4] , \r99/carry[3] ,
         n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n27, n28, n29, n30, n31, n32, n33, n46;
  wire   [2:0] cs;
  wire   [2:0] ns;
  assign N115 = Prescale[0];

  SDFFRQX2M \cs_reg[0]  ( .D(ns[0]), .SI(Parity_Error), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(cs[0]) );
  SDFFRQX2M \cs_reg[1]  ( .D(ns[1]), .SI(n33), .SE(test_se), .CK(CLK), .RN(RST), .Q(cs[1]) );
  SDFFRQX2M \cs_reg[2]  ( .D(ns[2]), .SI(cs[1]), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(cs[2]) );
  SDFFRQX2M data_valid_reg ( .D(data_valid_c), .SI(cs[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_valid) );
  NOR2X2M U7 ( .A(Prescale[5]), .B(\r99/carry[5] ), .Y(n1) );
  INVX2M U8 ( .A(deser_en), .Y(n32) );
  INVX2M U9 ( .A(N47), .Y(n31) );
  NOR2X2M U10 ( .A(n34), .B(n31), .Y(n44) );
  NOR2X2M U11 ( .A(n34), .B(n28), .Y(stp_chk_en) );
  INVX2M U12 ( .A(strt_glitch), .Y(n29) );
  INVX2M U13 ( .A(N122), .Y(n28) );
  NOR2X2M U14 ( .A(n35), .B(n33), .Y(deser_en) );
  OAI211X2M U15 ( .A0(n41), .A1(n32), .B0(n42), .C0(n43), .Y(ns[0]) );
  OR4X1M U16 ( .A(cs[2]), .B(RX_IN), .C(cs[0]), .D(cs[1]), .Y(n42) );
  NOR4X1M U17 ( .A(n45), .B(n31), .C(bit_cnt[2]), .D(bit_cnt[1]), .Y(n41) );
  AOI32X1M U18 ( .A0(n46), .A1(n30), .A2(n44), .B0(strt_chk_en), .B1(n29), .Y(
        n43) );
  OAI211X2M U19 ( .A0(N47), .A1(n34), .B0(n36), .C0(n37), .Y(ns[2]) );
  OR4X1M U20 ( .A(Parity_Error), .B(n31), .C(n35), .D(cs[0]), .Y(n36) );
  NAND4X2M U21 ( .A(bit_cnt[3]), .B(bit_cnt[0]), .C(deser_en), .D(n38), .Y(n37) );
  NOR4X1M U22 ( .A(bit_cnt[2]), .B(bit_cnt[1]), .C(PAR_EN), .D(n31), .Y(n38)
         );
  OR2X2M U23 ( .A(Prescale[1]), .B(N115), .Y(n2) );
  AND2X2M U24 ( .A(enable), .B(N122), .Y(dat_samp_en) );
  OAI221XLM U25 ( .A0(cs[2]), .A1(n39), .B0(N47), .B1(n34), .C0(n32), .Y(ns[1]) );
  AOI32XLM U26 ( .A0(cs[0]), .A1(n29), .A2(N47), .B0(cs[1]), .B1(n40), .Y(n39)
         );
  NAND2XLM U27 ( .A(Parity_Error), .B(N47), .Y(n40) );
  NOR4X1M U28 ( .A(Stop_Error), .B(Parity_Error), .C(n34), .D(n31), .Y(
        data_valid_c) );
  NOR3X2M U29 ( .A(n35), .B(cs[0]), .C(n28), .Y(par_chk_en) );
  INVX2M U30 ( .A(Prescale[1]), .Y(N116) );
  OAI211X2M U31 ( .A0(cs[2]), .A1(n33), .B0(n34), .C0(n35), .Y(enable) );
  NAND3X2M U32 ( .A(cs[1]), .B(n33), .C(cs[2]), .Y(n34) );
  NAND2BX2M U33 ( .AN(cs[2]), .B(cs[1]), .Y(n35) );
  INVX2M U34 ( .A(cs[0]), .Y(n33) );
  NOR3X2M U35 ( .A(cs[1]), .B(cs[2]), .C(n33), .Y(strt_chk_en) );
  NAND2X2M U36 ( .A(bit_cnt[3]), .B(bit_cnt[0]), .Y(n45) );
  INVX2M U37 ( .A(Stop_Error), .Y(n30) );
  INVX2M U38 ( .A(RX_IN), .Y(n46) );
  XNOR2X1M U39 ( .A(\r99/carry[5] ), .B(Prescale[5]), .Y(N120) );
  OR2X1M U40 ( .A(Prescale[4]), .B(\r99/carry[4] ), .Y(\r99/carry[5] ) );
  XNOR2X1M U41 ( .A(\r99/carry[4] ), .B(Prescale[4]), .Y(N119) );
  OR2X1M U42 ( .A(Prescale[3]), .B(\r99/carry[3] ), .Y(\r99/carry[4] ) );
  XNOR2X1M U43 ( .A(\r99/carry[3] ), .B(Prescale[3]), .Y(N118) );
  OR2X1M U44 ( .A(Prescale[2]), .B(Prescale[1]), .Y(\r99/carry[3] ) );
  XNOR2X1M U45 ( .A(Prescale[1]), .B(Prescale[2]), .Y(N117) );
  CLKINVX1M U46 ( .A(N115), .Y(N40) );
  OAI2BB1X1M U47 ( .A0N(N115), .A1N(Prescale[1]), .B0(n2), .Y(N41) );
  OR2X1M U48 ( .A(n2), .B(Prescale[2]), .Y(n3) );
  OAI2BB1X1M U49 ( .A0N(n2), .A1N(Prescale[2]), .B0(n3), .Y(N42) );
  OR2X1M U50 ( .A(n3), .B(Prescale[3]), .Y(n4) );
  OAI2BB1X1M U51 ( .A0N(n3), .A1N(Prescale[3]), .B0(n4), .Y(N43) );
  OR2X1M U52 ( .A(n4), .B(Prescale[4]), .Y(n5) );
  OAI2BB1X1M U53 ( .A0N(n4), .A1N(Prescale[4]), .B0(n5), .Y(N44) );
  NOR2X1M U54 ( .A(n5), .B(Prescale[5]), .Y(N46) );
  AO21XLM U55 ( .A0(n5), .A1(Prescale[5]), .B0(N46), .Y(N45) );
  NOR2BX1M U56 ( .AN(N40), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U57 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N41), .B1(n6), .Y(n10) );
  XNOR2X1M U58 ( .A(N45), .B(edge_cnt[5]), .Y(n9) );
  NOR2BX1M U59 ( .AN(edge_cnt[0]), .B(N40), .Y(n7) );
  OAI2B2X1M U60 ( .A1N(N41), .A0(n7), .B0(edge_cnt[1]), .B1(n7), .Y(n8) );
  NAND4BX1M U61 ( .AN(N46), .B(n10), .C(n9), .D(n8), .Y(n14) );
  CLKXOR2X2M U62 ( .A(N44), .B(edge_cnt[4]), .Y(n13) );
  CLKXOR2X2M U63 ( .A(N42), .B(edge_cnt[2]), .Y(n12) );
  CLKXOR2X2M U64 ( .A(N43), .B(edge_cnt[3]), .Y(n11) );
  NOR4X1M U65 ( .A(n14), .B(n13), .C(n12), .D(n11), .Y(N47) );
  NOR2BX1M U66 ( .AN(N115), .B(edge_cnt[0]), .Y(n15) );
  OAI2B2X1M U67 ( .A1N(edge_cnt[1]), .A0(n15), .B0(N116), .B1(n15), .Y(n19) );
  XNOR2X1M U68 ( .A(N120), .B(edge_cnt[5]), .Y(n18) );
  NOR2BX1M U69 ( .AN(edge_cnt[0]), .B(N115), .Y(n16) );
  OAI2B2X1M U70 ( .A1N(N116), .A0(n16), .B0(edge_cnt[1]), .B1(n16), .Y(n17) );
  NAND4BX1M U71 ( .AN(n1), .B(n19), .C(n18), .D(n17), .Y(n27) );
  CLKXOR2X2M U72 ( .A(N119), .B(edge_cnt[4]), .Y(n22) );
  CLKXOR2X2M U73 ( .A(N117), .B(edge_cnt[2]), .Y(n21) );
  CLKXOR2X2M U74 ( .A(N118), .B(edge_cnt[3]), .Y(n20) );
  NOR4X1M U75 ( .A(n27), .B(n22), .C(n21), .D(n20), .Y(N122) );
endmodule


module edge_bit_counter_DATA_WIDTH8_test_1 ( CLK, RST, enable, PAR_EN, 
        Prescale, bit_cnt, edge_cnt, test_si, test_se );
  input [5:0] Prescale;
  output [3:0] bit_cnt;
  output [5:0] edge_cnt;
  input CLK, RST, enable, PAR_EN, test_si, test_se;
  wire   N4, N5, N6, N7, N8, N9, N10, count_max, N19, N20, N21, N22, N28, N29,
         N30, N31, N32, N33, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, \add_24/carry[5] , \add_24/carry[4] ,
         \add_24/carry[3] , \add_24/carry[2] , n1, n2, n3, n4, n15, n16, n17,
         n18, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43;

  SDFFRQX2M \bit_cnt_reg[3]  ( .D(n33), .SI(bit_cnt[2]), .SE(test_se), .CK(CLK), .RN(RST), .Q(bit_cnt[3]) );
  SDFFSQX2M \bit_cnt_reg[0]  ( .D(n32), .SI(test_si), .SE(test_se), .CK(CLK), 
        .SN(RST), .Q(bit_cnt[0]) );
  SDFFRQX2M \bit_cnt_reg[2]  ( .D(n30), .SI(bit_cnt[1]), .SE(test_se), .CK(CLK), .RN(RST), .Q(bit_cnt[2]) );
  SDFFRQX2M \bit_cnt_reg[1]  ( .D(n31), .SI(bit_cnt[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(bit_cnt[1]) );
  SDFFRQX2M \edge_cnt_reg[5]  ( .D(N33), .SI(edge_cnt[4]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[5]) );
  SDFFRQX2M \edge_cnt_reg[4]  ( .D(N32), .SI(edge_cnt[3]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[4]) );
  SDFFRQX2M \edge_cnt_reg[0]  ( .D(N28), .SI(n42), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[0]) );
  SDFFRQX2M \edge_cnt_reg[3]  ( .D(N31), .SI(edge_cnt[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[3]) );
  SDFFRQX2M \edge_cnt_reg[2]  ( .D(N30), .SI(edge_cnt[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[2]) );
  SDFFRQX2M \edge_cnt_reg[1]  ( .D(N29), .SI(edge_cnt[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[1]) );
  NAND2BX2M U6 ( .AN(count_max), .B(enable), .Y(n25) );
  INVX2M U7 ( .A(n24), .Y(n41) );
  NOR2BX2M U15 ( .AN(N19), .B(n25), .Y(N29) );
  NOR2BX2M U16 ( .AN(N20), .B(n25), .Y(N30) );
  NOR2BX2M U17 ( .AN(N21), .B(n25), .Y(N31) );
  NOR2BX2M U18 ( .AN(N22), .B(n25), .Y(N32) );
  NAND3X2M U19 ( .A(count_max), .B(n28), .C(enable), .Y(n24) );
  NAND4BX1M U20 ( .AN(bit_cnt[2]), .B(n29), .C(bit_cnt[1]), .D(bit_cnt[3]), 
        .Y(n28) );
  CLKXOR2X2M U21 ( .A(PAR_EN), .B(n43), .Y(n29) );
  OAI32X1M U22 ( .A0(n26), .A1(bit_cnt[3]), .A2(n22), .B0(n27), .B1(n42), .Y(
        n33) );
  INVX2M U23 ( .A(bit_cnt[3]), .Y(n42) );
  AOI21X2M U24 ( .A0(n41), .A1(n26), .B0(n23), .Y(n27) );
  NAND2X2M U25 ( .A(bit_cnt[2]), .B(bit_cnt[1]), .Y(n26) );
  OAI222X1M U26 ( .A0(bit_cnt[0]), .A1(n24), .B0(n41), .B1(n40), .C0(n43), 
        .C1(n25), .Y(n32) );
  INVX2M U27 ( .A(n25), .Y(n40) );
  OAI21X2M U28 ( .A0(bit_cnt[0]), .A1(n24), .B0(n25), .Y(n23) );
  OAI2BB2X1M U29 ( .B0(bit_cnt[1]), .B1(n22), .A0N(n23), .A1N(bit_cnt[1]), .Y(
        n31) );
  OR2X2M U30 ( .A(Prescale[1]), .B(Prescale[0]), .Y(n2) );
  NAND2X2M U31 ( .A(n41), .B(bit_cnt[0]), .Y(n22) );
  NOR2X2M U32 ( .A(n1), .B(n25), .Y(N33) );
  XNOR2X2M U33 ( .A(\add_24/carry[5] ), .B(edge_cnt[5]), .Y(n1) );
  NOR2X2M U34 ( .A(edge_cnt[0]), .B(n25), .Y(N28) );
  NOR2BX2M U35 ( .AN(enable), .B(n19), .Y(n30) );
  AOI21X2M U36 ( .A0(bit_cnt[2]), .A1(n20), .B0(n21), .Y(n19) );
  AOI211X2M U37 ( .A0(bit_cnt[3]), .A1(PAR_EN), .B0(n20), .C0(bit_cnt[2]), .Y(
        n21) );
  NAND3X2M U38 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .C(count_max), .Y(n20) );
  INVX2M U39 ( .A(bit_cnt[0]), .Y(n43) );
  ADDHX1M U40 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_24/carry[2] ), .S(
        N19) );
  ADDHX1M U41 ( .A(edge_cnt[2]), .B(\add_24/carry[2] ), .CO(\add_24/carry[3] ), 
        .S(N20) );
  ADDHX1M U42 ( .A(edge_cnt[3]), .B(\add_24/carry[3] ), .CO(\add_24/carry[4] ), 
        .S(N21) );
  ADDHX1M U43 ( .A(edge_cnt[4]), .B(\add_24/carry[4] ), .CO(\add_24/carry[5] ), 
        .S(N22) );
  CLKINVX1M U44 ( .A(Prescale[0]), .Y(N4) );
  OAI2BB1X1M U45 ( .A0N(Prescale[0]), .A1N(Prescale[1]), .B0(n2), .Y(N5) );
  OR2X1M U46 ( .A(n2), .B(Prescale[2]), .Y(n3) );
  OAI2BB1X1M U47 ( .A0N(n2), .A1N(Prescale[2]), .B0(n3), .Y(N6) );
  OR2X1M U48 ( .A(n3), .B(Prescale[3]), .Y(n4) );
  OAI2BB1X1M U49 ( .A0N(n3), .A1N(Prescale[3]), .B0(n4), .Y(N7) );
  OR2X1M U50 ( .A(n4), .B(Prescale[4]), .Y(n15) );
  OAI2BB1X1M U51 ( .A0N(n4), .A1N(Prescale[4]), .B0(n15), .Y(N8) );
  NOR2X1M U52 ( .A(n15), .B(Prescale[5]), .Y(N10) );
  AO21XLM U53 ( .A0(n15), .A1(Prescale[5]), .B0(N10), .Y(N9) );
  NOR2BX1M U54 ( .AN(N4), .B(edge_cnt[0]), .Y(n16) );
  OAI2B2X1M U55 ( .A1N(edge_cnt[1]), .A0(n16), .B0(N5), .B1(n16), .Y(n35) );
  XNOR2X1M U56 ( .A(N9), .B(edge_cnt[5]), .Y(n34) );
  NOR2BX1M U57 ( .AN(edge_cnt[0]), .B(N4), .Y(n17) );
  OAI2B2X1M U58 ( .A1N(N5), .A0(n17), .B0(edge_cnt[1]), .B1(n17), .Y(n18) );
  NAND4BX1M U59 ( .AN(N10), .B(n35), .C(n34), .D(n18), .Y(n39) );
  CLKXOR2X2M U60 ( .A(N8), .B(edge_cnt[4]), .Y(n38) );
  CLKXOR2X2M U61 ( .A(N6), .B(edge_cnt[2]), .Y(n37) );
  CLKXOR2X2M U62 ( .A(N7), .B(edge_cnt[3]), .Y(n36) );
  NOR4X1M U63 ( .A(n39), .B(n38), .C(n37), .D(n36), .Y(count_max) );
endmodule


module data_sampling_test_1 ( CLK, RST, RX_IN, edge_cnt, Prescale, dat_samp_en, 
        sampled_bit, test_si, test_so, test_se );
  input [5:0] edge_cnt;
  input [5:0] Prescale;
  input CLK, RST, RX_IN, dat_samp_en, test_si, test_se;
  output sampled_bit, test_so;
  wire   n18, n19, n20, \add_13/carry[5] , \add_13/carry[4] ,
         \add_13/carry[3] , \add_13/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n12, n13, n14, n15, n16, n17, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49;
  wire   [5:0] half_edges;
  wire   [5:0] half_edges_p1;
  wire   [5:0] half_edges_n1;
  wire   [2:0] register;
  assign test_so = register[2];

  SDFFRQX2M \register_reg[2]  ( .D(n20), .SI(register[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(register[2]) );
  SDFFRQX2M \register_reg[0]  ( .D(n18), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(register[0]) );
  SDFFRQX2M \register_reg[1]  ( .D(n19), .SI(register[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(register[1]) );
  INVX2M U4 ( .A(half_edges[3]), .Y(n8) );
  OR2X2M U5 ( .A(half_edges[1]), .B(half_edges[0]), .Y(n4) );
  ADDHX1M U6 ( .A(half_edges[3]), .B(\add_13/carry[3] ), .CO(\add_13/carry[4] ), .S(half_edges_p1[3]) );
  ADDHX1M U7 ( .A(half_edges[1]), .B(half_edges[0]), .CO(\add_13/carry[2] ), 
        .S(half_edges_p1[1]) );
  ADDHX1M U10 ( .A(half_edges[2]), .B(\add_13/carry[2] ), .CO(
        \add_13/carry[3] ), .S(half_edges_p1[2]) );
  ADDHX1M U11 ( .A(half_edges[4]), .B(\add_13/carry[4] ), .CO(
        \add_13/carry[5] ), .S(half_edges_p1[4]) );
  OR2X2M U12 ( .A(Prescale[2]), .B(Prescale[1]), .Y(n1) );
  CLKINVX1M U13 ( .A(Prescale[1]), .Y(half_edges[0]) );
  OAI2BB1X1M U14 ( .A0N(Prescale[1]), .A1N(Prescale[2]), .B0(n1), .Y(
        half_edges[1]) );
  OR2X1M U15 ( .A(n1), .B(Prescale[3]), .Y(n2) );
  OAI2BB1X1M U16 ( .A0N(n1), .A1N(Prescale[3]), .B0(n2), .Y(half_edges[2]) );
  XNOR2X1M U17 ( .A(Prescale[4]), .B(n2), .Y(half_edges[3]) );
  NOR3X1M U18 ( .A(Prescale[4]), .B(Prescale[5]), .C(n2), .Y(half_edges[5]) );
  OAI21X1M U19 ( .A0(Prescale[4]), .A1(n2), .B0(Prescale[5]), .Y(n3) );
  NAND2BX1M U20 ( .AN(half_edges[5]), .B(n3), .Y(half_edges[4]) );
  CLKXOR2X2M U21 ( .A(\add_13/carry[5] ), .B(half_edges[5]), .Y(
        half_edges_p1[5]) );
  OAI2BB1X1M U22 ( .A0N(half_edges[0]), .A1N(half_edges[1]), .B0(n4), .Y(
        half_edges_n1[1]) );
  NOR2X1M U23 ( .A(n4), .B(half_edges[2]), .Y(n5) );
  AO21XLM U24 ( .A0(n4), .A1(half_edges[2]), .B0(n5), .Y(half_edges_n1[2]) );
  CLKNAND2X2M U25 ( .A(n5), .B(n8), .Y(n6) );
  OAI21X1M U26 ( .A0(n5), .A1(n8), .B0(n6), .Y(half_edges_n1[3]) );
  XNOR2X1M U27 ( .A(half_edges[4]), .B(n6), .Y(half_edges_n1[4]) );
  NOR2X1M U28 ( .A(half_edges[4]), .B(n6), .Y(n7) );
  CLKXOR2X2M U29 ( .A(half_edges[5]), .B(n7), .Y(half_edges_n1[5]) );
  NOR2BX1M U30 ( .AN(dat_samp_en), .B(n12), .Y(sampled_bit) );
  AOI21X1M U31 ( .A0(register[1]), .A1(register[0]), .B0(n13), .Y(n12) );
  AOI21X1M U32 ( .A0(n14), .A1(n15), .B0(n16), .Y(n13) );
  MXI2X1M U33 ( .A(n16), .B(n17), .S0(n21), .Y(n20) );
  NOR4X1M U34 ( .A(n22), .B(n23), .C(n24), .D(n25), .Y(n21) );
  NOR4X1M U35 ( .A(n26), .B(n27), .C(n28), .D(n29), .Y(n25) );
  CLKNAND2X2M U36 ( .A(n30), .B(n31), .Y(n23) );
  CLKXOR2X2M U37 ( .A(n32), .B(Prescale[1]), .Y(n31) );
  CLKXOR2X2M U38 ( .A(n33), .B(half_edges_p1[1]), .Y(n30) );
  NAND4X1M U39 ( .A(n34), .B(n35), .C(n36), .D(n37), .Y(n22) );
  XNOR2X1M U40 ( .A(edge_cnt[2]), .B(half_edges_p1[2]), .Y(n37) );
  XNOR2X1M U41 ( .A(edge_cnt[3]), .B(half_edges_p1[3]), .Y(n36) );
  XNOR2X1M U42 ( .A(edge_cnt[4]), .B(half_edges_p1[4]), .Y(n35) );
  XNOR2X1M U43 ( .A(edge_cnt[5]), .B(half_edges_p1[5]), .Y(n34) );
  CLKINVX1M U44 ( .A(register[2]), .Y(n16) );
  MXI2X1M U45 ( .A(n14), .B(n17), .S0(n38), .Y(n19) );
  NOR4X1M U46 ( .A(n39), .B(n27), .C(n24), .D(n26), .Y(n38) );
  CLKXOR2X2M U47 ( .A(edge_cnt[4]), .B(half_edges[4]), .Y(n26) );
  CLKXOR2X2M U48 ( .A(edge_cnt[3]), .B(half_edges[3]), .Y(n27) );
  OR2X1M U49 ( .A(n29), .B(n28), .Y(n39) );
  NAND3X1M U50 ( .A(n40), .B(n41), .C(n42), .Y(n28) );
  CLKXOR2X2M U51 ( .A(n33), .B(half_edges[1]), .Y(n42) );
  CLKINVX1M U52 ( .A(edge_cnt[1]), .Y(n33) );
  XNOR2X1M U53 ( .A(edge_cnt[5]), .B(half_edges[5]), .Y(n41) );
  CLKXOR2X2M U54 ( .A(n32), .B(half_edges[0]), .Y(n40) );
  CLKINVX1M U55 ( .A(edge_cnt[0]), .Y(n32) );
  CLKXOR2X2M U56 ( .A(edge_cnt[2]), .B(half_edges[2]), .Y(n29) );
  CLKINVX1M U57 ( .A(register[1]), .Y(n14) );
  MXI2X1M U58 ( .A(n15), .B(n17), .S0(n24), .Y(n18) );
  AND4X1M U59 ( .A(n43), .B(n44), .C(n45), .D(n46), .Y(n24) );
  NOR3X1M U60 ( .A(n47), .B(n48), .C(n49), .Y(n46) );
  CLKXOR2X2M U61 ( .A(half_edges_n1[4]), .B(edge_cnt[4]), .Y(n49) );
  CLKXOR2X2M U62 ( .A(half_edges_n1[1]), .B(edge_cnt[1]), .Y(n48) );
  CLKXOR2X2M U63 ( .A(Prescale[1]), .B(edge_cnt[0]), .Y(n47) );
  XNOR2X1M U64 ( .A(edge_cnt[2]), .B(half_edges_n1[2]), .Y(n45) );
  XNOR2X1M U65 ( .A(edge_cnt[3]), .B(half_edges_n1[3]), .Y(n44) );
  XNOR2X1M U66 ( .A(edge_cnt[5]), .B(half_edges_n1[5]), .Y(n43) );
  CLKINVX1M U67 ( .A(RX_IN), .Y(n17) );
  CLKINVX1M U68 ( .A(register[0]), .Y(n15) );
endmodule


module deserializer_DATA_WIDTH8_test_1 ( CLK, RST, deser_en, edge_cnt, 
        Prescale, sampled_bit, P_DATA, test_si, test_so, test_se );
  input [5:0] edge_cnt;
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input CLK, RST, deser_en, sampled_bit, test_si, test_se;
  output test_so;
  wire   N1, N2, N3, N4, N5, N6, N8, n1, n11, n13, n15, n17, n19, n21, n23,
         n25, \sub_17/carry[5] , \sub_17/carry[4] , \sub_17/carry[3] , n2, n3,
         n4, n5, n6, n7, n8, n9, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35;
  assign N1 = Prescale[0];
  assign test_so = n29;

  SDFFRQX2M \P_DATA_reg[0]  ( .D(n11), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[0]) );
  SDFFRQX2M \P_DATA_reg[5]  ( .D(n21), .SI(n32), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[5]) );
  SDFFRQX2M \P_DATA_reg[1]  ( .D(n13), .SI(P_DATA[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[1]) );
  SDFFRQX2M \P_DATA_reg[4]  ( .D(n19), .SI(n33), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[4]) );
  SDFFRQX2M \P_DATA_reg[7]  ( .D(n25), .SI(n30), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[7]) );
  SDFFRQX2M \P_DATA_reg[3]  ( .D(n17), .SI(n34), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[3]) );
  SDFFRQX2M \P_DATA_reg[6]  ( .D(n23), .SI(n31), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[6]) );
  SDFFRQX2M \P_DATA_reg[2]  ( .D(n15), .SI(n35), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[2]) );
  NOR2X2M U3 ( .A(Prescale[5]), .B(\sub_17/carry[5] ), .Y(n2) );
  OAI2BB2X1M U4 ( .B0(n28), .B1(n29), .A0N(sampled_bit), .A1N(n28), .Y(n25) );
  OAI22X1M U5 ( .A0(n28), .A1(n35), .B0(n1), .B1(n34), .Y(n13) );
  OAI22X1M U6 ( .A0(n28), .A1(n34), .B0(n1), .B1(n33), .Y(n15) );
  OAI22X1M U7 ( .A0(n28), .A1(n33), .B0(n1), .B1(n32), .Y(n17) );
  OAI22X1M U8 ( .A0(n28), .A1(n32), .B0(n1), .B1(n31), .Y(n19) );
  OAI22X1M U9 ( .A0(n28), .A1(n31), .B0(n1), .B1(n30), .Y(n21) );
  OAI22X1M U10 ( .A0(n28), .A1(n30), .B0(n1), .B1(n29), .Y(n23) );
  INVX2M U11 ( .A(n1), .Y(n28) );
  NAND2X2M U12 ( .A(deser_en), .B(N8), .Y(n1) );
  OAI2BB2X1M U13 ( .B0(n1), .B1(n35), .A0N(P_DATA[0]), .A1N(n1), .Y(n11) );
  INVX2M U14 ( .A(Prescale[1]), .Y(N2) );
  INVX2M U15 ( .A(P_DATA[2]), .Y(n34) );
  INVX2M U16 ( .A(P_DATA[6]), .Y(n30) );
  INVX2M U17 ( .A(P_DATA[7]), .Y(n29) );
  INVX2M U18 ( .A(P_DATA[3]), .Y(n33) );
  INVX2M U19 ( .A(P_DATA[4]), .Y(n32) );
  INVX2M U28 ( .A(P_DATA[5]), .Y(n31) );
  INVX2M U29 ( .A(P_DATA[1]), .Y(n35) );
  XNOR2X1M U30 ( .A(\sub_17/carry[5] ), .B(Prescale[5]), .Y(N6) );
  OR2X1M U31 ( .A(Prescale[4]), .B(\sub_17/carry[4] ), .Y(\sub_17/carry[5] )
         );
  XNOR2X1M U32 ( .A(\sub_17/carry[4] ), .B(Prescale[4]), .Y(N5) );
  OR2X1M U33 ( .A(Prescale[3]), .B(\sub_17/carry[3] ), .Y(\sub_17/carry[4] )
         );
  XNOR2X1M U34 ( .A(\sub_17/carry[3] ), .B(Prescale[3]), .Y(N4) );
  OR2X1M U35 ( .A(Prescale[2]), .B(Prescale[1]), .Y(\sub_17/carry[3] ) );
  XNOR2X1M U36 ( .A(Prescale[1]), .B(Prescale[2]), .Y(N3) );
  NOR2BX1M U37 ( .AN(N1), .B(edge_cnt[0]), .Y(n3) );
  OAI2B2X1M U38 ( .A1N(edge_cnt[1]), .A0(n3), .B0(N2), .B1(n3), .Y(n7) );
  XNOR2X1M U39 ( .A(N6), .B(edge_cnt[5]), .Y(n6) );
  NOR2BX1M U40 ( .AN(edge_cnt[0]), .B(N1), .Y(n4) );
  OAI2B2X1M U41 ( .A1N(N2), .A0(n4), .B0(edge_cnt[1]), .B1(n4), .Y(n5) );
  NAND4BX1M U42 ( .AN(n2), .B(n7), .C(n6), .D(n5), .Y(n27) );
  CLKXOR2X2M U43 ( .A(N5), .B(edge_cnt[4]), .Y(n26) );
  CLKXOR2X2M U44 ( .A(N3), .B(edge_cnt[2]), .Y(n9) );
  CLKXOR2X2M U45 ( .A(N4), .B(edge_cnt[3]), .Y(n8) );
  NOR4X1M U46 ( .A(n27), .B(n26), .C(n9), .D(n8), .Y(N8) );
endmodule


module stop_check_test_1 ( CLK, RST, stp_chk_en, sampled_bit, Stop_Error, 
        test_si, test_se );
  input CLK, RST, stp_chk_en, sampled_bit, test_si, test_se;
  output Stop_Error;
  wire   stp_err;

  SDFFRQX2M Stop_Error_reg ( .D(stp_err), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(Stop_Error) );
  NOR2BX2M U4 ( .AN(stp_chk_en), .B(sampled_bit), .Y(stp_err) );
endmodule


module start_check ( strt_chk_en, sampled_bit, strt_glitch );
  input strt_chk_en, sampled_bit;
  output strt_glitch;


  AND2X2M U2 ( .A(strt_chk_en), .B(sampled_bit), .Y(strt_glitch) );
endmodule


module parity_check_DATA_WIDTH8_test_1 ( CLK, RST, par_chk_en, sampled_bit, 
        P_DATA, PAR_TYP, Parity_Error, test_si, test_se );
  input [7:0] P_DATA;
  input CLK, RST, par_chk_en, sampled_bit, PAR_TYP, test_si, test_se;
  output Parity_Error;
  wire   par_err, n2, n3, n4, n5, n6, n7;

  SDFFRQX2M Parity_Error_reg ( .D(par_err), .SI(test_si), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(Parity_Error) );
  XNOR2X2M U4 ( .A(sampled_bit), .B(PAR_TYP), .Y(n5) );
  NOR2BX2M U5 ( .AN(par_chk_en), .B(n2), .Y(par_err) );
  XOR3XLM U6 ( .A(n3), .B(n4), .C(n5), .Y(n2) );
  XOR3XLM U7 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n6), .Y(n4) );
  XNOR2X2M U8 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n6) );
  XOR3XLM U9 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n7), .Y(n3) );
  XNOR2X2M U10 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n7) );
endmodule


module UART_Rx_DATA_WIDTH8_test_1 ( CLK, RST, RX_IN, PAR_EN, PAR_TYP, Prescale, 
        P_DATA, Parity_Error, Stop_Error, data_valid, test_si, test_se );
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input CLK, RST, RX_IN, PAR_EN, PAR_TYP, test_si, test_se;
  output Parity_Error, Stop_Error, data_valid;
  wire   strt_glitch, deser_en, par_chk_en, strt_chk_en, stp_chk_en, enable,
         dat_samp_en, sampled_bit, n1, n2, n3, n4;
  wire   [3:0] bit_cnt;
  wire   [5:0] edge_cnt;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  Rx_FSM_DATA_WIDTH8_test_1 rx_fsm ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), 
        .PAR_EN(PAR_EN), .Parity_Error(Parity_Error), .Stop_Error(Stop_Error), 
        .strt_glitch(strt_glitch), .bit_cnt(bit_cnt), .edge_cnt(edge_cnt), 
        .Prescale(Prescale), .deser_en(deser_en), .par_chk_en(par_chk_en), 
        .strt_chk_en(strt_chk_en), .stp_chk_en(stp_chk_en), .data_valid(
        data_valid), .enable(enable), .dat_samp_en(dat_samp_en), .test_se(
        test_se) );
  edge_bit_counter_DATA_WIDTH8_test_1 edge_count ( .CLK(CLK), .RST(n1), 
        .enable(enable), .PAR_EN(PAR_EN), .Prescale(Prescale), .bit_cnt(
        bit_cnt), .edge_cnt(edge_cnt), .test_si(n3), .test_se(test_se) );
  data_sampling_test_1 dat_samp ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), 
        .edge_cnt(edge_cnt), .Prescale(Prescale), .dat_samp_en(dat_samp_en), 
        .sampled_bit(sampled_bit), .test_si(test_si), .test_so(n4), .test_se(
        test_se) );
  deserializer_DATA_WIDTH8_test_1 deser ( .CLK(CLK), .RST(n1), .deser_en(
        deser_en), .edge_cnt(edge_cnt), .Prescale(Prescale), .sampled_bit(
        sampled_bit), .P_DATA(P_DATA), .test_si(n4), .test_so(n3), .test_se(
        test_se) );
  stop_check_test_1 stp_chk ( .CLK(CLK), .RST(n1), .stp_chk_en(stp_chk_en), 
        .sampled_bit(sampled_bit), .Stop_Error(Stop_Error), .test_si(
        data_valid), .test_se(test_se) );
  start_check strt_chk ( .strt_chk_en(strt_chk_en), .sampled_bit(sampled_bit), 
        .strt_glitch(strt_glitch) );
  parity_check_DATA_WIDTH8_test_1 parity_chk ( .CLK(CLK), .RST(n1), 
        .par_chk_en(par_chk_en), .sampled_bit(sampled_bit), .P_DATA(P_DATA), 
        .PAR_TYP(PAR_TYP), .Parity_Error(Parity_Error), .test_si(edge_cnt[5]), 
        .test_se(test_se) );
endmodule


module UART_TOP_DATA_WIDTH8_test_1 ( RST, TX_CLK, TX_IN_P, TX_IN_V, RX_CLK, 
        RX_IN_S, UART_CONFIG, TX_OUT_S, TX_OUT_V, RX_OUT_P, RX_OUT_V, 
        Parity_Error, Stop_Error, test_si, test_se );
  input [7:0] TX_IN_P;
  input [7:0] UART_CONFIG;
  output [7:0] RX_OUT_P;
  input RST, TX_CLK, TX_IN_V, RX_CLK, RX_IN_S, test_si, test_se;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, Parity_Error, Stop_Error;
  wire   n1, n2;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  UART_Tx_DATA_WIDTH8_test_1 TX ( .CLK(TX_CLK), .RST(n1), .Data_Valid(TX_IN_V), 
        .P_DATA(TX_IN_P), .PAR_EN(UART_CONFIG[0]), .PAR_TYP(UART_CONFIG[1]), 
        .TX_OUT(TX_OUT_S), .busy(TX_OUT_V), .test_si(Stop_Error), .test_se(
        test_se) );
  UART_Rx_DATA_WIDTH8_test_1 RX ( .CLK(RX_CLK), .RST(n1), .RX_IN(RX_IN_S), 
        .PAR_EN(UART_CONFIG[0]), .PAR_TYP(UART_CONFIG[1]), .Prescale(
        UART_CONFIG[7:2]), .P_DATA(RX_OUT_P), .Parity_Error(Parity_Error), 
        .Stop_Error(Stop_Error), .data_valid(RX_OUT_V), .test_si(test_si), 
        .test_se(test_se) );
endmodule


module clk_div_DIV_RATIO8_0_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module clk_div_DIV_RATIO8_0_DW01_inc_1 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module clk_div_DIV_RATIO8_test_0 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk, test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, clk_div, flag, N9, N18, N19, N20, N21, N22, N23, N24, N25, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38,
         n39, n40, n41, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62,
         n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76,
         n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88;
  wire   [7:0] half_toggle;
  wire   [7:0] half_toggle_p1;
  wire   [7:0] div_ratio;
  wire   [7:0] counter;
  assign test_so = flag;

  SDFFRQX2M clk_div_reg ( .D(n42), .SI(test_si), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(clk_div) );
  SDFFRQX2M \div_ratio_reg[1]  ( .D(i_div_ratio[1]), .SI(div_ratio[0]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[1]) );
  SDFFRQX2M flag_reg ( .D(n43), .SI(div_ratio[7]), .SE(test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  SDFFRQX2M \div_ratio_reg[7]  ( .D(i_div_ratio[7]), .SI(div_ratio[6]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[7]) );
  SDFFRQX2M \div_ratio_reg[6]  ( .D(i_div_ratio[6]), .SI(div_ratio[5]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[6]) );
  SDFFRQX2M \div_ratio_reg[5]  ( .D(i_div_ratio[5]), .SI(div_ratio[4]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[5]) );
  SDFFRQX2M \div_ratio_reg[4]  ( .D(i_div_ratio[4]), .SI(div_ratio[3]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[4]) );
  SDFFRQX2M \div_ratio_reg[3]  ( .D(i_div_ratio[3]), .SI(div_ratio[2]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[3]) );
  SDFFRQX2M \div_ratio_reg[2]  ( .D(i_div_ratio[2]), .SI(div_ratio[1]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[2]) );
  SDFFRQX2M \div_ratio_reg[0]  ( .D(i_div_ratio[0]), .SI(counter[7]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[0]) );
  SDFFRQX2M \counter_reg[7]  ( .D(n44), .SI(counter[6]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[7]) );
  SDFFRQX2M \counter_reg[0]  ( .D(n51), .SI(clk_div), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[0]) );
  SDFFRQX2M \counter_reg[6]  ( .D(n45), .SI(counter[5]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[6]) );
  SDFFRQX2M \counter_reg[5]  ( .D(n46), .SI(counter[4]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[5]) );
  SDFFRQX2M \counter_reg[4]  ( .D(n47), .SI(counter[3]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[4]) );
  SDFFRQX2M \counter_reg[3]  ( .D(n48), .SI(counter[2]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[3]) );
  SDFFRQX2M \counter_reg[2]  ( .D(n49), .SI(n38), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(counter[2]) );
  SDFFRQX2M \counter_reg[1]  ( .D(n50), .SI(n36), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(counter[1]) );
  INVX2M U5 ( .A(n55), .Y(N0) );
  OR2X2M U6 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  MX2X2M U7 ( .A(i_ref_clk), .B(clk_div), .S0(N0), .Y(o_div_clk) );
  CLKINVX1M U8 ( .A(i_div_ratio[1]), .Y(half_toggle[0]) );
  OAI2BB1X1M U15 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(
        half_toggle[1]) );
  OR2X1M U26 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U27 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(half_toggle[2])
         );
  OR2X1M U28 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  OAI2BB1X1M U29 ( .A0N(n2), .A1N(i_div_ratio[4]), .B0(n3), .Y(half_toggle[3])
         );
  OR2X1M U30 ( .A(n3), .B(i_div_ratio[5]), .Y(n4) );
  OAI2BB1X1M U31 ( .A0N(n3), .A1N(i_div_ratio[5]), .B0(n4), .Y(half_toggle[4])
         );
  XNOR2X1M U32 ( .A(i_div_ratio[6]), .B(n4), .Y(half_toggle[5]) );
  NOR3X1M U33 ( .A(i_div_ratio[6]), .B(i_div_ratio[7]), .C(n4), .Y(
        half_toggle[7]) );
  OAI21X1M U34 ( .A0(i_div_ratio[6]), .A1(n4), .B0(i_div_ratio[7]), .Y(n5) );
  NAND2BX1M U35 ( .AN(half_toggle[7]), .B(n5), .Y(half_toggle[6]) );
  NOR2BX1M U36 ( .AN(i_div_ratio[0]), .B(div_ratio[0]), .Y(n6) );
  OAI2B2X1M U37 ( .A1N(div_ratio[1]), .A0(n6), .B0(i_div_ratio[1]), .B1(n6), 
        .Y(n35) );
  NOR2BX1M U38 ( .AN(div_ratio[0]), .B(i_div_ratio[0]), .Y(n7) );
  OAI2B2X1M U39 ( .A1N(i_div_ratio[1]), .A0(n7), .B0(div_ratio[1]), .B1(n7), 
        .Y(n34) );
  CLKXOR2X2M U40 ( .A(i_div_ratio[2]), .B(div_ratio[2]), .Y(n9) );
  CLKXOR2X2M U41 ( .A(i_div_ratio[3]), .B(div_ratio[3]), .Y(n8) );
  NOR2X1M U42 ( .A(n9), .B(n8), .Y(n33) );
  CLKXOR2X2M U43 ( .A(i_div_ratio[4]), .B(div_ratio[4]), .Y(n31) );
  CLKXOR2X2M U44 ( .A(i_div_ratio[5]), .B(div_ratio[5]), .Y(n30) );
  CLKXOR2X2M U45 ( .A(i_div_ratio[6]), .B(div_ratio[6]), .Y(n29) );
  CLKXOR2X2M U46 ( .A(i_div_ratio[7]), .B(div_ratio[7]), .Y(n28) );
  NOR4X1M U47 ( .A(n31), .B(n30), .C(n29), .D(n28), .Y(n32) );
  NAND4X1M U48 ( .A(n35), .B(n34), .C(n33), .D(n32), .Y(N9) );
  OAI2BB2X1M U49 ( .B0(N0), .B1(n36), .A0N(N18), .A1N(n37), .Y(n51) );
  OAI2BB2X1M U50 ( .B0(N0), .B1(n38), .A0N(N19), .A1N(n37), .Y(n50) );
  OAI2BB2X1M U51 ( .B0(N0), .B1(n39), .A0N(N20), .A1N(n37), .Y(n49) );
  OAI2BB2X1M U52 ( .B0(N0), .B1(n40), .A0N(N21), .A1N(n37), .Y(n48) );
  OAI2BB2X1M U53 ( .B0(N0), .B1(n41), .A0N(N22), .A1N(n37), .Y(n47) );
  OAI2BB2X1M U54 ( .B0(N0), .B1(n52), .A0N(N23), .A1N(n37), .Y(n46) );
  OAI2BB2X1M U55 ( .B0(N0), .B1(n53), .A0N(N24), .A1N(n37), .Y(n45) );
  OAI2BB2X1M U56 ( .B0(N0), .B1(n54), .A0N(N25), .A1N(n37), .Y(n44) );
  NOR2X1M U57 ( .A(n55), .B(n56), .Y(n37) );
  MXI2X1M U58 ( .A(n57), .B(n58), .S0(flag), .Y(n43) );
  NOR2X1M U59 ( .A(n59), .B(n55), .Y(n58) );
  AOI21X1M U60 ( .A0(n60), .A1(n61), .B0(N9), .Y(n59) );
  NAND4X1M U61 ( .A(n60), .B(N0), .C(n61), .D(n62), .Y(n57) );
  MXI2X1M U62 ( .A(n63), .B(n64), .S0(clk_div), .Y(n42) );
  CLKNAND2X2M U63 ( .A(n64), .B(n62), .Y(n63) );
  AND2X1M U64 ( .A(n56), .B(N0), .Y(n64) );
  NAND3BX1M U65 ( .AN(n60), .B(n61), .C(n62), .Y(n56) );
  CLKINVX1M U66 ( .A(N9), .Y(n62) );
  NAND3BX1M U67 ( .AN(i_div_ratio[0]), .B(n65), .C(n66), .Y(n61) );
  MXI2X1M U68 ( .A(n67), .B(n68), .S0(flag), .Y(n60) );
  CLKNAND2X2M U69 ( .A(n66), .B(n65), .Y(n68) );
  AND4X1M U70 ( .A(n69), .B(n70), .C(n71), .D(n72), .Y(n65) );
  CLKXOR2X2M U71 ( .A(n40), .B(half_toggle[3]), .Y(n72) );
  CLKINVX1M U72 ( .A(counter[3]), .Y(n40) );
  CLKXOR2X2M U73 ( .A(n41), .B(half_toggle[4]), .Y(n71) );
  CLKINVX1M U74 ( .A(counter[4]), .Y(n41) );
  CLKXOR2X2M U75 ( .A(n52), .B(half_toggle[5]), .Y(n70) );
  CLKINVX1M U76 ( .A(counter[5]), .Y(n52) );
  CLKXOR2X2M U77 ( .A(n53), .B(half_toggle[6]), .Y(n69) );
  CLKINVX1M U78 ( .A(counter[6]), .Y(n53) );
  AND4X1M U79 ( .A(n73), .B(n74), .C(n75), .D(n76), .Y(n66) );
  CLKXOR2X2M U80 ( .A(n36), .B(half_toggle[0]), .Y(n76) );
  CLKINVX1M U81 ( .A(counter[0]), .Y(n36) );
  CLKXOR2X2M U82 ( .A(n38), .B(half_toggle[1]), .Y(n75) );
  CLKINVX1M U83 ( .A(counter[1]), .Y(n38) );
  CLKXOR2X2M U84 ( .A(n39), .B(half_toggle[2]), .Y(n74) );
  CLKINVX1M U85 ( .A(counter[2]), .Y(n39) );
  CLKXOR2X2M U86 ( .A(n54), .B(half_toggle[7]), .Y(n73) );
  CLKINVX1M U87 ( .A(counter[7]), .Y(n54) );
  CLKNAND2X2M U88 ( .A(n77), .B(n78), .Y(n67) );
  NOR4X1M U89 ( .A(n79), .B(n80), .C(n81), .D(n82), .Y(n78) );
  CLKXOR2X2M U90 ( .A(half_toggle_p1[3]), .B(counter[3]), .Y(n82) );
  CLKXOR2X2M U91 ( .A(half_toggle_p1[2]), .B(counter[2]), .Y(n81) );
  CLKXOR2X2M U92 ( .A(half_toggle_p1[1]), .B(counter[1]), .Y(n80) );
  CLKXOR2X2M U93 ( .A(half_toggle_p1[0]), .B(counter[0]), .Y(n79) );
  NOR4X1M U94 ( .A(n83), .B(n84), .C(n85), .D(n86), .Y(n77) );
  CLKXOR2X2M U95 ( .A(half_toggle_p1[7]), .B(counter[7]), .Y(n86) );
  CLKXOR2X2M U96 ( .A(half_toggle_p1[6]), .B(counter[6]), .Y(n85) );
  CLKXOR2X2M U97 ( .A(half_toggle_p1[5]), .B(counter[5]), .Y(n84) );
  CLKXOR2X2M U98 ( .A(half_toggle_p1[4]), .B(counter[4]), .Y(n83) );
  OAI2BB1X1M U99 ( .A0N(n87), .A1N(n88), .B0(i_clk_en), .Y(n55) );
  NOR4X1M U100 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n88) );
  NOR3X1M U101 ( .A(i_div_ratio[1]), .B(i_div_ratio[3]), .C(i_div_ratio[2]), 
        .Y(n87) );
  clk_div_DIV_RATIO8_0_DW01_inc_0 add_58 ( .A(counter), .SUM({N25, N24, N23, 
        N22, N21, N20, N19, N18}) );
  clk_div_DIV_RATIO8_0_DW01_inc_1 add_21 ( .A(half_toggle), .SUM(
        half_toggle_p1) );
endmodule


module clk_div_DIV_RATIO8_1_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module clk_div_DIV_RATIO8_1_DW01_inc_1 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module clk_div_DIV_RATIO8_test_1 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk, test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, clk_div, flag, N9, N18, N19, N20, N21, N22, N23, N24, N25, n1, n2,
         n3, n4, n5, n6, n7, n8, n9, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n52, n53, n54, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73,
         n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98;
  wire   [7:0] half_toggle;
  wire   [7:0] half_toggle_p1;
  wire   [7:0] div_ratio;
  wire   [7:0] counter;
  assign test_so = flag;

  SDFFRQX2M clk_div_reg ( .D(n98), .SI(test_si), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(clk_div) );
  SDFFRQX2M \div_ratio_reg[1]  ( .D(i_div_ratio[1]), .SI(div_ratio[0]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[1]) );
  SDFFRQX2M flag_reg ( .D(n97), .SI(div_ratio[7]), .SE(test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  SDFFRQX2M \div_ratio_reg[7]  ( .D(i_div_ratio[7]), .SI(div_ratio[6]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[7]) );
  SDFFRQX2M \div_ratio_reg[6]  ( .D(i_div_ratio[6]), .SI(div_ratio[5]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[6]) );
  SDFFRQX2M \div_ratio_reg[5]  ( .D(i_div_ratio[5]), .SI(div_ratio[4]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[5]) );
  SDFFRQX2M \div_ratio_reg[4]  ( .D(i_div_ratio[4]), .SI(div_ratio[3]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[4]) );
  SDFFRQX2M \div_ratio_reg[3]  ( .D(i_div_ratio[3]), .SI(div_ratio[2]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[3]) );
  SDFFRQX2M \div_ratio_reg[2]  ( .D(i_div_ratio[2]), .SI(div_ratio[1]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[2]) );
  SDFFRQX2M \div_ratio_reg[0]  ( .D(i_div_ratio[0]), .SI(counter[7]), .SE(
        test_se), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_ratio[0]) );
  SDFFRQX2M \counter_reg[7]  ( .D(n96), .SI(counter[6]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[7]) );
  SDFFRQX2M \counter_reg[0]  ( .D(n89), .SI(clk_div), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[0]) );
  SDFFRQX2M \counter_reg[6]  ( .D(n95), .SI(counter[5]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[6]) );
  SDFFRQX2M \counter_reg[5]  ( .D(n94), .SI(counter[4]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[5]) );
  SDFFRQX2M \counter_reg[4]  ( .D(n93), .SI(counter[3]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[4]) );
  SDFFRQX2M \counter_reg[3]  ( .D(n92), .SI(counter[2]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[3]) );
  SDFFRQX2M \counter_reg[2]  ( .D(n91), .SI(n38), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(counter[2]) );
  SDFFRQX2M \counter_reg[1]  ( .D(n90), .SI(n36), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(counter[1]) );
  OR2X2M U5 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  INVX2M U6 ( .A(n55), .Y(N0) );
  MX2X2M U7 ( .A(i_ref_clk), .B(clk_div), .S0(N0), .Y(o_div_clk) );
  CLKINVX1M U8 ( .A(i_div_ratio[1]), .Y(half_toggle[0]) );
  OAI2BB1X1M U15 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(
        half_toggle[1]) );
  OR2X1M U26 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U27 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(half_toggle[2])
         );
  OR2X1M U28 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  OAI2BB1X1M U29 ( .A0N(n2), .A1N(i_div_ratio[4]), .B0(n3), .Y(half_toggle[3])
         );
  OR2X1M U30 ( .A(n3), .B(i_div_ratio[5]), .Y(n4) );
  OAI2BB1X1M U31 ( .A0N(n3), .A1N(i_div_ratio[5]), .B0(n4), .Y(half_toggle[4])
         );
  XNOR2X1M U32 ( .A(i_div_ratio[6]), .B(n4), .Y(half_toggle[5]) );
  NOR3X1M U33 ( .A(i_div_ratio[6]), .B(i_div_ratio[7]), .C(n4), .Y(
        half_toggle[7]) );
  OAI21X1M U34 ( .A0(i_div_ratio[6]), .A1(n4), .B0(i_div_ratio[7]), .Y(n5) );
  NAND2BX1M U35 ( .AN(half_toggle[7]), .B(n5), .Y(half_toggle[6]) );
  NOR2BX1M U36 ( .AN(i_div_ratio[0]), .B(div_ratio[0]), .Y(n6) );
  OAI2B2X1M U37 ( .A1N(div_ratio[1]), .A0(n6), .B0(i_div_ratio[1]), .B1(n6), 
        .Y(n35) );
  NOR2BX1M U38 ( .AN(div_ratio[0]), .B(i_div_ratio[0]), .Y(n7) );
  OAI2B2X1M U39 ( .A1N(i_div_ratio[1]), .A0(n7), .B0(div_ratio[1]), .B1(n7), 
        .Y(n34) );
  CLKXOR2X2M U40 ( .A(i_div_ratio[2]), .B(div_ratio[2]), .Y(n9) );
  CLKXOR2X2M U41 ( .A(i_div_ratio[3]), .B(div_ratio[3]), .Y(n8) );
  NOR2X1M U42 ( .A(n9), .B(n8), .Y(n33) );
  CLKXOR2X2M U43 ( .A(i_div_ratio[4]), .B(div_ratio[4]), .Y(n31) );
  CLKXOR2X2M U44 ( .A(i_div_ratio[5]), .B(div_ratio[5]), .Y(n30) );
  CLKXOR2X2M U45 ( .A(i_div_ratio[6]), .B(div_ratio[6]), .Y(n29) );
  CLKXOR2X2M U46 ( .A(i_div_ratio[7]), .B(div_ratio[7]), .Y(n28) );
  NOR4X1M U47 ( .A(n31), .B(n30), .C(n29), .D(n28), .Y(n32) );
  NAND4X1M U48 ( .A(n35), .B(n34), .C(n33), .D(n32), .Y(N9) );
  OAI2BB2X1M U49 ( .B0(N0), .B1(n36), .A0N(N18), .A1N(n37), .Y(n89) );
  OAI2BB2X1M U50 ( .B0(N0), .B1(n38), .A0N(N19), .A1N(n37), .Y(n90) );
  OAI2BB2X1M U51 ( .B0(N0), .B1(n39), .A0N(N20), .A1N(n37), .Y(n91) );
  OAI2BB2X1M U52 ( .B0(N0), .B1(n40), .A0N(N21), .A1N(n37), .Y(n92) );
  OAI2BB2X1M U53 ( .B0(N0), .B1(n41), .A0N(N22), .A1N(n37), .Y(n93) );
  OAI2BB2X1M U54 ( .B0(N0), .B1(n52), .A0N(N23), .A1N(n37), .Y(n94) );
  OAI2BB2X1M U55 ( .B0(N0), .B1(n53), .A0N(N24), .A1N(n37), .Y(n95) );
  OAI2BB2X1M U56 ( .B0(N0), .B1(n54), .A0N(N25), .A1N(n37), .Y(n96) );
  NOR2X1M U57 ( .A(n55), .B(n56), .Y(n37) );
  MXI2X1M U58 ( .A(n57), .B(n58), .S0(flag), .Y(n97) );
  NOR2X1M U59 ( .A(n59), .B(n55), .Y(n58) );
  AOI21X1M U60 ( .A0(n60), .A1(n61), .B0(N9), .Y(n59) );
  NAND4X1M U61 ( .A(n60), .B(N0), .C(n61), .D(n62), .Y(n57) );
  MXI2X1M U62 ( .A(n63), .B(n64), .S0(clk_div), .Y(n98) );
  CLKNAND2X2M U63 ( .A(n64), .B(n62), .Y(n63) );
  AND2X1M U64 ( .A(n56), .B(N0), .Y(n64) );
  NAND3BX1M U65 ( .AN(n60), .B(n61), .C(n62), .Y(n56) );
  CLKINVX1M U66 ( .A(N9), .Y(n62) );
  NAND3BX1M U67 ( .AN(i_div_ratio[0]), .B(n65), .C(n66), .Y(n61) );
  MXI2X1M U68 ( .A(n67), .B(n68), .S0(flag), .Y(n60) );
  CLKNAND2X2M U69 ( .A(n66), .B(n65), .Y(n68) );
  AND4X1M U70 ( .A(n69), .B(n70), .C(n71), .D(n72), .Y(n65) );
  CLKXOR2X2M U71 ( .A(n40), .B(half_toggle[3]), .Y(n72) );
  CLKINVX1M U72 ( .A(counter[3]), .Y(n40) );
  CLKXOR2X2M U73 ( .A(n41), .B(half_toggle[4]), .Y(n71) );
  CLKINVX1M U74 ( .A(counter[4]), .Y(n41) );
  CLKXOR2X2M U75 ( .A(n52), .B(half_toggle[5]), .Y(n70) );
  CLKINVX1M U76 ( .A(counter[5]), .Y(n52) );
  CLKXOR2X2M U77 ( .A(n53), .B(half_toggle[6]), .Y(n69) );
  CLKINVX1M U78 ( .A(counter[6]), .Y(n53) );
  AND4X1M U79 ( .A(n73), .B(n74), .C(n75), .D(n76), .Y(n66) );
  CLKXOR2X2M U80 ( .A(n36), .B(half_toggle[0]), .Y(n76) );
  CLKINVX1M U81 ( .A(counter[0]), .Y(n36) );
  CLKXOR2X2M U82 ( .A(n38), .B(half_toggle[1]), .Y(n75) );
  CLKINVX1M U83 ( .A(counter[1]), .Y(n38) );
  CLKXOR2X2M U84 ( .A(n39), .B(half_toggle[2]), .Y(n74) );
  CLKINVX1M U85 ( .A(counter[2]), .Y(n39) );
  CLKXOR2X2M U86 ( .A(n54), .B(half_toggle[7]), .Y(n73) );
  CLKINVX1M U87 ( .A(counter[7]), .Y(n54) );
  CLKNAND2X2M U88 ( .A(n77), .B(n78), .Y(n67) );
  NOR4X1M U89 ( .A(n79), .B(n80), .C(n81), .D(n82), .Y(n78) );
  CLKXOR2X2M U90 ( .A(half_toggle_p1[3]), .B(counter[3]), .Y(n82) );
  CLKXOR2X2M U91 ( .A(half_toggle_p1[2]), .B(counter[2]), .Y(n81) );
  CLKXOR2X2M U92 ( .A(half_toggle_p1[1]), .B(counter[1]), .Y(n80) );
  CLKXOR2X2M U93 ( .A(half_toggle_p1[0]), .B(counter[0]), .Y(n79) );
  NOR4X1M U94 ( .A(n83), .B(n84), .C(n85), .D(n86), .Y(n77) );
  CLKXOR2X2M U95 ( .A(half_toggle_p1[7]), .B(counter[7]), .Y(n86) );
  CLKXOR2X2M U96 ( .A(half_toggle_p1[6]), .B(counter[6]), .Y(n85) );
  CLKXOR2X2M U97 ( .A(half_toggle_p1[5]), .B(counter[5]), .Y(n84) );
  CLKXOR2X2M U98 ( .A(half_toggle_p1[4]), .B(counter[4]), .Y(n83) );
  OAI2BB1X1M U99 ( .A0N(n87), .A1N(n88), .B0(i_clk_en), .Y(n55) );
  NOR4X1M U100 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n88) );
  NOR3X1M U101 ( .A(i_div_ratio[1]), .B(i_div_ratio[3]), .C(i_div_ratio[2]), 
        .Y(n87) );
  clk_div_DIV_RATIO8_1_DW01_inc_0 add_58 ( .A(counter), .SUM({N25, N24, N23, 
        N22, N21, N20, N19, N18}) );
  clk_div_DIV_RATIO8_1_DW01_inc_1 add_21 ( .A(half_toggle), .SUM(
        half_toggle_p1) );
endmodule


module Prescale_mux_DIV_RATIO8 ( Prescale, div_ratio );
  input [5:0] Prescale;
  output [7:0] div_ratio;
  wire   n5, n6, n7, n8, n9, n14, n15, n16, n17;

  NAND4BX1M U11 ( .AN(Prescale[4]), .B(Prescale[3]), .C(n15), .D(n14), .Y(n6)
         );
  NAND4BX1M U12 ( .AN(Prescale[3]), .B(Prescale[4]), .C(n15), .D(n14), .Y(n7)
         );
  NOR3X2M U13 ( .A(n7), .B(Prescale[1]), .C(Prescale[0]), .Y(div_ratio[1]) );
  NOR3X2M U14 ( .A(n6), .B(Prescale[1]), .C(Prescale[0]), .Y(div_ratio[2]) );
  NOR4X1M U15 ( .A(n5), .B(Prescale[3]), .C(Prescale[5]), .D(Prescale[4]), .Y(
        div_ratio[3]) );
  NAND3X2M U16 ( .A(n17), .B(n16), .C(Prescale[2]), .Y(n5) );
  INVX2M U17 ( .A(Prescale[1]), .Y(n16) );
  INVX2M U18 ( .A(Prescale[0]), .Y(n17) );
  INVX2M U19 ( .A(Prescale[2]), .Y(n15) );
  INVX2M U20 ( .A(Prescale[5]), .Y(n14) );
  OAI211X2M U21 ( .A0(n8), .A1(n9), .B0(n17), .C0(n16), .Y(div_ratio[0]) );
  NOR4X1M U22 ( .A(Prescale[5]), .B(Prescale[4]), .C(Prescale[3]), .D(n15), 
        .Y(n8) );
  NAND2X2M U23 ( .A(n7), .B(n6), .Y(n9) );
  INVX2M U3 ( .A(1'b1), .Y(div_ratio[4]) );
  INVX2M U5 ( .A(1'b1), .Y(div_ratio[5]) );
  INVX2M U7 ( .A(1'b1), .Y(div_ratio[6]) );
  INVX2M U9 ( .A(1'b1), .Y(div_ratio[7]) );
endmodule


module SYS_TOP ( scan_clk, scan_rst, test_mode, SE, SI, SO, RST_N, REF_CLK, 
        UART_CLK, UART_RX_IN, UART_TX_O, parity_error, framing_error, test_si2, 
        test_so2, test_si3, test_so3, test_si4 );
  input scan_clk, scan_rst, test_mode, SE, SI, RST_N, REF_CLK, UART_CLK,
         UART_RX_IN, test_si2, test_si3, test_si4;
  output SO, UART_TX_O, parity_error, framing_error, test_so2, test_so3;
  wire   funct_scan_clk_ref, funct_scan_clk_uart, tx_clk, funct_scan_clk_tx,
         rx_clk, funct_scan_clk_rx, funct_scan_rst, rst_d1, funct_scan_rst_d1,
         rst_d2, funct_scan_rst_d2, alu_out_valid, rd_data_valid,
         rx_data_valid, fifo_full, gate_en, alu_en, w_en, r_en, tx_data_valid,
         clk_div_en, gated_clk, rd_inc, fifo_empty, busy,
         before_sync_rx_data_valid, n1, n2, n3, n4, n5, n6, n7, n8, n10, n11,
         n14, n15, n18, n19, n20, n23, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44;
  wire   [15:0] alu_out;
  wire   [7:0] rd_data;
  wire   [7:0] rx_p_data;
  wire   [3:0] alu_func;
  wire   [3:0] reg_addr;
  wire   [7:0] wr_data;
  wire   [7:0] tx_p_data;
  wire   [7:0] alu_op_A;
  wire   [7:0] alu_op_B;
  wire   [7:0] uart_config;
  wire   [7:0] div_ratio;
  wire   [7:0] fifo_rd_data;
  wire   [7:0] unsync_rx_p_data;
  wire   [7:0] rx_div_ratio;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3;

  INVX4M U2 ( .A(n8), .Y(n7) );
  BUFX2M U3 ( .A(reg_addr[1]), .Y(n4) );
  BUFX2M U4 ( .A(reg_addr[0]), .Y(n3) );
  INVX2M U5 ( .A(fifo_empty), .Y(n1) );
  INVX2M U6 ( .A(funct_scan_rst_d1), .Y(n8) );
  INVX4M U7 ( .A(n6), .Y(n5) );
  INVX2M U8 ( .A(funct_scan_rst_d2), .Y(n6) );
  BUFX2M U9 ( .A(test_mode), .Y(n2) );
  DLY1X1M U14 ( .A(n34), .Y(n25) );
  INVXLM U15 ( .A(n42), .Y(n26) );
  INVXLM U16 ( .A(n26), .Y(n27) );
  INVXLM U17 ( .A(n26), .Y(n28) );
  INVXLM U18 ( .A(n26), .Y(n29) );
  DLY1X1M U19 ( .A(n32), .Y(n30) );
  INVXLM U20 ( .A(n38), .Y(n31) );
  INVXLM U21 ( .A(n31), .Y(n32) );
  INVXLM U22 ( .A(n44), .Y(n33) );
  INVXLM U23 ( .A(n33), .Y(n34) );
  INVXLM U24 ( .A(n33), .Y(n35) );
  INVXLM U25 ( .A(n43), .Y(n36) );
  INVXLM U26 ( .A(n36), .Y(n37) );
  INVXLM U27 ( .A(n36), .Y(n38) );
  INVXLM U28 ( .A(n36), .Y(n39) );
  INVXLM U29 ( .A(n36), .Y(n40) );
  INVXLM U30 ( .A(SE), .Y(n41) );
  INVXLM U31 ( .A(n41), .Y(n42) );
  INVXLM U32 ( .A(n41), .Y(n43) );
  INVXLM U33 ( .A(n41), .Y(n44) );
  mux2X1_1 clk_mode_ref ( .IN_0(REF_CLK), .IN_1(scan_clk), .SEL(n2), .OUT(
        funct_scan_clk_ref) );
  mux2X1_4 clk_mode_uart ( .IN_0(UART_CLK), .IN_1(scan_clk), .SEL(n2), .OUT(
        funct_scan_clk_uart) );
  mux2X1_3 clk_mode_tx ( .IN_0(tx_clk), .IN_1(scan_clk), .SEL(n2), .OUT(
        funct_scan_clk_tx) );
  mux2X1_2 clk_mode_rx ( .IN_0(rx_clk), .IN_1(scan_clk), .SEL(n2), .OUT(
        funct_scan_clk_rx) );
  mux2X1_0 rst_mode ( .IN_0(RST_N), .IN_1(scan_rst), .SEL(n2), .OUT(
        funct_scan_rst) );
  mux2X1_6 rst_mode_d1 ( .IN_0(rst_d1), .IN_1(scan_rst), .SEL(n2), .OUT(
        funct_scan_rst_d1) );
  mux2X1_5 rst_mode_d2 ( .IN_0(rst_d2), .IN_1(scan_rst), .SEL(n2), .OUT(
        funct_scan_rst_d2) );
  RST_SYNC_NUM_STAGES2_test_0 rst_sync_d1 ( .CLK(funct_scan_clk_ref), .RST(
        funct_scan_rst), .SYNC_RST(rst_d1), .test_si(n15), .test_so(n14), 
        .test_se(n37) );
  RST_SYNC_NUM_STAGES2_test_1 rst_sync_d2 ( .CLK(funct_scan_clk_uart), .RST(
        funct_scan_rst), .SYNC_RST(rst_d2), .test_si(n14), .test_so(test_so3), 
        .test_se(n40) );
  SYS_CTRL_ALU_OUT_WIDTH16_ALU_FUNC_WIDTH4_ADDR_WIDTH4_DATA_WIDTH8_test_1 ctrl_sys ( 
        .CLK(funct_scan_clk_ref), .RST(n7), .ALU_OUT(alu_out), .OUT_Valid(
        alu_out_valid), .RdData(rd_data), .RdData_Valid(rd_data_valid), 
        .RX_P_DATA(rx_p_data), .RX_D_VLD(rx_data_valid), .FIFO_FULL(fifo_full), 
        .CLK_EN(gate_en), .ALU_FUN(alu_func), .ALU_EN(alu_en), .Address(
        reg_addr), .WrEn(w_en), .RdEn(r_en), .WrData(wr_data), .TX_P_DATA(
        tx_p_data), .TX_D_VLD(tx_data_valid), .clk_div_en(clk_div_en), 
        .test_si2(test_si2), .test_si1(n23), .test_so2(n20), .test_so1(SO), 
        .test_se(n28) );
  RegisterFile_ADDR_WIDTH4_DATA_WIDTH8_test_1 reg_file ( .CLK(
        funct_scan_clk_ref), .RST(n7), .RdEn(r_en), .WrEn(w_en), .Address({
        reg_addr[3:2], n4, n3}), .WrData(wr_data), .RdData(rd_data), 
        .RdData_Valid(rd_data_valid), .REG0(alu_op_A), .REG1(alu_op_B), .REG2(
        uart_config), .REG3(div_ratio), .test_si2(test_si3), .test_si1(n18), 
        .test_so2(n15), .test_so1(test_so2), .test_se(SE) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_test_1 alu ( .CLK(gated_clk), .RST(n7), .A(
        alu_op_A), .B(alu_op_B), .ALU_FUN(alu_func), .Enable(alu_en), 
        .ALU_OUT(alu_out), .OUT_VALID(alu_out_valid), .test_si(SI), .test_se(
        n35) );
  CLK_GATE clk_gating ( .test_en(n2), .CLK_EN(gate_en), .CLK(
        funct_scan_clk_ref), .GATED_CLK(gated_clk) );
  ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH4_NUM_STAGES2_test_1 async_fifo ( .W_CLK(
        funct_scan_clk_ref), .W_RST(n7), .W_INC(tx_data_valid), .R_CLK(
        funct_scan_clk_tx), .R_RST(n5), .R_INC(rd_inc), .WR_DATA(tx_p_data), 
        .EMPTY(fifo_empty), .FULL(fifo_full), .RD_DATA(fifo_rd_data), 
        .test_si(alu_out_valid), .test_so(n23), .test_se(n30) );
  PULSE_GEN_test_1 pulse_gen ( .CLK(funct_scan_clk_tx), .RST(n5), .LVL_SIG(
        busy), .PULSE_SIG(rd_inc), .test_si(n19), .test_so(n18), .test_se(n28)
         );
  DATA_SYNC_NUM_STAGES2_BUS_WIDTH8_test_1 data_sync ( .CLK(funct_scan_clk_ref), 
        .RST(n7), .bus_enable(before_sync_rx_data_valid), .unsync_bus(
        unsync_rx_p_data), .enable_pulse(rx_data_valid), .sync_bus(rx_p_data), 
        .test_si(n20), .test_so(n19), .test_se(n29) );
  UART_TOP_DATA_WIDTH8_test_1 uart ( .RST(n5), .TX_CLK(funct_scan_clk_tx), 
        .TX_IN_P(fifo_rd_data), .TX_IN_V(n1), .RX_CLK(funct_scan_clk_rx), 
        .RX_IN_S(UART_RX_IN), .UART_CONFIG(uart_config), .TX_OUT_S(UART_TX_O), 
        .TX_OUT_V(busy), .RX_OUT_P(unsync_rx_p_data), .RX_OUT_V(
        before_sync_rx_data_valid), .Parity_Error(parity_error), .Stop_Error(
        framing_error), .test_si(n10), .test_se(n25) );
  clk_div_DIV_RATIO8_test_0 tx_clk_div ( .i_ref_clk(funct_scan_clk_uart), 
        .i_rst_n(n5), .i_clk_en(clk_div_en), .i_div_ratio(div_ratio), 
        .o_div_clk(tx_clk), .test_si(n11), .test_so(n10), .test_se(n39) );
  clk_div_DIV_RATIO8_test_1 rx_clk_div ( .i_ref_clk(funct_scan_clk_uart), 
        .i_rst_n(n5), .i_clk_en(clk_div_en), .i_div_ratio({1'b0, 1'b0, 1'b0, 
        1'b0, rx_div_ratio[3:0]}), .o_div_clk(rx_clk), .test_si(test_si4), 
        .test_so(n11), .test_se(n27) );
  Prescale_mux_DIV_RATIO8 prescale_mux ( .Prescale(uart_config[7:2]), 
        .div_ratio({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, rx_div_ratio[3:0]})
         );
endmodule

