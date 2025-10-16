/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Sun Oct  5 04:42:09 2025
/////////////////////////////////////////////////////////////


module RST_SYNC_NUM_STAGES2_0 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \stages[1] ;

  DFFRQX2M \stages_reg[0]  ( .D(\stages[1] ), .CK(CLK), .RN(RST), .Q(SYNC_RST)
         );
  DFFRQX2M \stages_reg[1]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\stages[1] ) );
endmodule


module RST_SYNC_NUM_STAGES2_1 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \stages[1] ;

  DFFRQX2M \stages_reg[0]  ( .D(\stages[1] ), .CK(CLK), .RN(RST), .Q(SYNC_RST)
         );
  DFFRQX2M \stages_reg[1]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\stages[1] ) );
endmodule


module SYS_CTRL_ALU_OUT_WIDTH16_ALU_FUNC_WIDTH4_ADDR_WIDTH4_DATA_WIDTH8 ( CLK, 
        RST, ALU_OUT, OUT_Valid, RdData, RdData_Valid, RX_P_DATA, RX_D_VLD, 
        FIFO_FULL, CLK_EN, ALU_FUN, ALU_EN, Address, WrEn, RdEn, WrData, 
        TX_P_DATA, TX_D_VLD, clk_div_en );
  input [15:0] ALU_OUT;
  input [7:0] RdData;
  input [7:0] RX_P_DATA;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  output [7:0] TX_P_DATA;
  input CLK, RST, OUT_Valid, RdData_Valid, RX_D_VLD, FIFO_FULL;
  output CLK_EN, ALU_EN, WrEn, RdEn, TX_D_VLD, clk_div_en;
  wire   n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31,
         n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45,
         n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73,
         n74, n75, n76, n77, n78, n79, n80, n81, n1, n2, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n13, n14, n15, n16;
  wire   [3:0] cs;
  wire   [3:0] ns;
  wire   [3:0] w_addr;
  wire   [3:0] r_addr;
  wire   [3:0] func_alu;

  DFFRQX2M \w_addr_reg[3]  ( .D(n71), .CK(CLK), .RN(RST), .Q(w_addr[3]) );
  DFFRQX2M \w_addr_reg[2]  ( .D(n73), .CK(CLK), .RN(RST), .Q(w_addr[2]) );
  DFFRQX2M \w_addr_reg[1]  ( .D(n75), .CK(CLK), .RN(RST), .Q(w_addr[1]) );
  DFFRQX2M \r_addr_reg[3]  ( .D(n70), .CK(CLK), .RN(RST), .Q(r_addr[3]) );
  DFFRQX2M \r_addr_reg[2]  ( .D(n72), .CK(CLK), .RN(RST), .Q(r_addr[2]) );
  DFFRQX2M \r_addr_reg[1]  ( .D(n74), .CK(CLK), .RN(RST), .Q(r_addr[1]) );
  DFFRQX2M \w_addr_reg[0]  ( .D(n77), .CK(CLK), .RN(RST), .Q(w_addr[0]) );
  DFFRQX2M \r_addr_reg[0]  ( .D(n76), .CK(CLK), .RN(RST), .Q(r_addr[0]) );
  DFFRQX2M \func_alu_reg[2]  ( .D(n79), .CK(CLK), .RN(RST), .Q(func_alu[2]) );
  DFFRQX2M \func_alu_reg[0]  ( .D(n81), .CK(CLK), .RN(RST), .Q(func_alu[0]) );
  DFFRQX2M \func_alu_reg[3]  ( .D(n78), .CK(CLK), .RN(RST), .Q(func_alu[3]) );
  DFFRQX2M \func_alu_reg[1]  ( .D(n80), .CK(CLK), .RN(RST), .Q(func_alu[1]) );
  DFFRQX2M \cs_reg[1]  ( .D(ns[1]), .CK(CLK), .RN(RST), .Q(cs[1]) );
  DFFRQX2M \cs_reg[2]  ( .D(ns[2]), .CK(CLK), .RN(RST), .Q(cs[2]) );
  DFFRQX2M \cs_reg[0]  ( .D(ns[0]), .CK(CLK), .RN(RST), .Q(cs[0]) );
  DFFRQX2M \cs_reg[3]  ( .D(ns[3]), .CK(CLK), .RN(RST), .Q(cs[3]) );
  OAI2BB2X1M U3 ( .B0(n7), .B1(n42), .A0N(n41), .A1N(func_alu[1]), .Y(
        ALU_FUN[1]) );
  OAI2BB2X1M U4 ( .B0(n8), .B1(n42), .A0N(n41), .A1N(func_alu[0]), .Y(
        ALU_FUN[0]) );
  INVX2M U5 ( .A(n42), .Y(ALU_EN) );
  NOR2X2M U6 ( .A(n41), .B(n39), .Y(n67) );
  INVX2M U7 ( .A(n54), .Y(n10) );
  NAND2X2M U8 ( .A(n67), .B(n42), .Y(CLK_EN) );
  NOR2BX2M U9 ( .AN(n56), .B(n33), .Y(n41) );
  NAND2X2M U10 ( .A(n69), .B(n56), .Y(n42) );
  INVX2M U11 ( .A(n50), .Y(Address[3]) );
  INVX2M U12 ( .A(n51), .Y(Address[2]) );
  NAND2X2M U13 ( .A(n30), .B(n21), .Y(n55) );
  NAND2X2M U14 ( .A(n34), .B(n69), .Y(n58) );
  INVX2M U15 ( .A(n19), .Y(RdEn) );
  INVX2M U16 ( .A(n57), .Y(n14) );
  INVX2M U17 ( .A(n52), .Y(Address[1]) );
  OAI32X1M U18 ( .A0(n9), .A1(FIFO_FULL), .A2(n67), .B0(n19), .B1(n18), .Y(
        TX_D_VLD) );
  AOI22X1M U19 ( .A0(n39), .A1(FIFO_FULL), .B0(n48), .B1(n41), .Y(n24) );
  OR3X2M U20 ( .A(n9), .B(FIFO_FULL), .C(n40), .Y(n48) );
  NOR4BX1M U21 ( .AN(n49), .B(ALU_FUN[3]), .C(FIFO_FULL), .D(ALU_FUN[2]), .Y(
        n40) );
  NOR2X2M U22 ( .A(ALU_FUN[0]), .B(n9), .Y(n49) );
  NOR2BX2M U23 ( .AN(n34), .B(n33), .Y(n39) );
  NOR4X1M U24 ( .A(n3), .B(n6), .C(n2), .D(n47), .Y(n38) );
  NAND3X2M U25 ( .A(n57), .B(n37), .C(n58), .Y(n54) );
  NOR2X2M U26 ( .A(n10), .B(n4), .Y(WrData[5]) );
  NOR2X2M U27 ( .A(n10), .B(n7), .Y(WrData[1]) );
  NOR2X2M U28 ( .A(n10), .B(n6), .Y(WrData[3]) );
  NOR2X2M U29 ( .A(n10), .B(n5), .Y(WrData[4]) );
  NOR2X2M U30 ( .A(n10), .B(n3), .Y(WrData[7]) );
  NOR2X2M U31 ( .A(n10), .B(n8), .Y(WrData[0]) );
  NAND3X2M U32 ( .A(n11), .B(n16), .C(n56), .Y(n47) );
  NAND3X2M U33 ( .A(n11), .B(n16), .C(n34), .Y(n37) );
  OAI211X2M U34 ( .A0(n2), .A1(n57), .B0(n58), .C0(n37), .Y(WrEn) );
  NAND3X2M U35 ( .A(n5), .B(n4), .C(n7), .Y(n36) );
  INVX2M U36 ( .A(n30), .Y(n13) );
  NAND4BX1M U37 ( .AN(CLK_EN), .B(n47), .C(n19), .D(n53), .Y(clk_div_en) );
  NOR2X2M U38 ( .A(n54), .B(n55), .Y(n53) );
  NOR2X2M U39 ( .A(cs[3]), .B(cs[1]), .Y(n56) );
  OAI2BB2X1M U40 ( .B0(n6), .B1(n42), .A0N(n41), .A1N(func_alu[3]), .Y(
        ALU_FUN[3]) );
  AO2B2X2M U41 ( .B0(n41), .B1(func_alu[2]), .A0(RX_P_DATA[2]), .A1N(n42), .Y(
        ALU_FUN[2]) );
  NOR2X2M U42 ( .A(n16), .B(cs[0]), .Y(n69) );
  INVX2M U43 ( .A(cs[2]), .Y(n16) );
  NAND2X2M U44 ( .A(cs[0]), .B(cs[2]), .Y(n33) );
  AOI222X1M U45 ( .A0(RdEn), .A1(r_addr[1]), .B0(n55), .B1(RX_P_DATA[1]), .C0(
        n14), .C1(w_addr[1]), .Y(n52) );
  AOI222X1M U46 ( .A0(RdEn), .A1(r_addr[3]), .B0(n55), .B1(RX_P_DATA[3]), .C0(
        n14), .C1(w_addr[3]), .Y(n50) );
  AOI222X1M U47 ( .A0(RdEn), .A1(r_addr[2]), .B0(n55), .B1(RX_P_DATA[2]), .C0(
        n14), .C1(w_addr[2]), .Y(n51) );
  INVX2M U48 ( .A(Address[0]), .Y(n1) );
  OAI2B11X2M U49 ( .A1N(n55), .A0(n8), .B0(n58), .C0(n68), .Y(Address[0]) );
  AOI22X1M U50 ( .A0(r_addr[0]), .A1(RdEn), .B0(w_addr[0]), .B1(n14), .Y(n68)
         );
  NAND4X2M U51 ( .A(cs[3]), .B(n11), .C(n15), .D(n16), .Y(n21) );
  NOR2X2M U52 ( .A(n15), .B(cs[3]), .Y(n34) );
  NAND3X2M U53 ( .A(n56), .B(n16), .C(cs[0]), .Y(n30) );
  NAND3X2M U54 ( .A(cs[3]), .B(n15), .C(n69), .Y(n19) );
  NAND3X2M U55 ( .A(cs[0]), .B(n16), .C(n34), .Y(n57) );
  INVX2M U56 ( .A(cs[0]), .Y(n11) );
  INVX2M U57 ( .A(RX_P_DATA[1]), .Y(n7) );
  INVX2M U58 ( .A(RX_P_DATA[0]), .Y(n8) );
  INVX2M U59 ( .A(cs[1]), .Y(n15) );
  INVX2M U60 ( .A(RX_P_DATA[3]), .Y(n6) );
  OAI2B11X2M U61 ( .A1N(n18), .A0(n19), .B0(n20), .C0(n21), .Y(ns[3]) );
  NAND3X2M U62 ( .A(RX_P_DATA[4]), .B(RX_P_DATA[0]), .C(n22), .Y(n20) );
  NOR3X2M U63 ( .A(n23), .B(RX_P_DATA[6]), .C(RX_P_DATA[2]), .Y(n22) );
  OAI211X2M U64 ( .A0(n2), .A1(n21), .B0(n24), .C0(n25), .Y(ns[2]) );
  AOI21X2M U65 ( .A0(RdEn), .A1(n18), .B0(n26), .Y(n25) );
  OAI33X2M U66 ( .A0(n27), .A1(cs[3]), .A2(cs[0]), .B0(n28), .B1(n5), .B2(n29), 
        .Y(n26) );
  AOI21X2M U67 ( .A0(cs[1]), .A1(RX_D_VLD), .B0(cs[2]), .Y(n27) );
  OAI211X2M U68 ( .A0(n2), .A1(n30), .B0(n31), .C0(n32), .Y(ns[1]) );
  AOI31X2M U69 ( .A0(n33), .A1(n2), .A2(n34), .B0(n35), .Y(n32) );
  AOI22X1M U70 ( .A0(FIFO_FULL), .A1(n39), .B0(n40), .B1(n41), .Y(n31) );
  OAI31X1M U71 ( .A0(n36), .A1(RX_P_DATA[0]), .A2(n29), .B0(n37), .Y(n35) );
  OAI211X2M U72 ( .A0(n2), .A1(n42), .B0(n24), .C0(n43), .Y(ns[0]) );
  AOI211X2M U73 ( .A0(n44), .A1(n45), .B0(n46), .C0(n13), .Y(n43) );
  NOR3X2M U74 ( .A(RX_P_DATA[2]), .B(RX_P_DATA[6]), .C(RX_P_DATA[4]), .Y(n45)
         );
  NOR4X1M U75 ( .A(cs[3]), .B(cs[2]), .C(RX_D_VLD), .D(n11), .Y(n46) );
  OAI2BB2X1M U76 ( .B0(n1), .B1(n21), .A0N(n21), .A1N(r_addr[0]), .Y(n76) );
  OAI2BB2X1M U77 ( .B0(n52), .B1(n21), .A0N(n21), .A1N(r_addr[1]), .Y(n74) );
  OAI2BB2X1M U78 ( .B0(n51), .B1(n21), .A0N(n21), .A1N(r_addr[2]), .Y(n72) );
  OAI2BB2X1M U79 ( .B0(n50), .B1(n21), .A0N(n21), .A1N(r_addr[3]), .Y(n70) );
  OAI2BB2X1M U80 ( .B0(n52), .B1(n30), .A0N(n30), .A1N(w_addr[1]), .Y(n75) );
  OAI2BB2X1M U81 ( .B0(n51), .B1(n30), .A0N(n30), .A1N(w_addr[2]), .Y(n73) );
  OAI2BB2X1M U82 ( .B0(n50), .B1(n30), .A0N(n30), .A1N(w_addr[3]), .Y(n71) );
  OAI2BB2X1M U83 ( .B0(n1), .B1(n30), .A0N(n30), .A1N(w_addr[0]), .Y(n77) );
  INVX2M U84 ( .A(RX_D_VLD), .Y(n2) );
  NAND3X2M U85 ( .A(RX_P_DATA[1]), .B(n38), .C(RX_P_DATA[5]), .Y(n23) );
  NAND3X2M U86 ( .A(RX_P_DATA[2]), .B(n38), .C(RX_P_DATA[6]), .Y(n29) );
  AOI22X1M U87 ( .A0(ALU_OUT[8]), .A1(n39), .B0(RdData[0]), .B1(RdEn), .Y(n66)
         );
  NAND2BX2M U88 ( .AN(FIFO_FULL), .B(RdData_Valid), .Y(n18) );
  INVX2M U89 ( .A(OUT_Valid), .Y(n9) );
  AO21XLM U90 ( .A0(n42), .A1(func_alu[0]), .B0(ALU_FUN[0]), .Y(n81) );
  AND2X2M U91 ( .A(RX_P_DATA[6]), .B(n54), .Y(WrData[6]) );
  NOR2X2M U92 ( .A(RX_P_DATA[0]), .B(n23), .Y(n44) );
  AND2X2M U93 ( .A(RX_P_DATA[2]), .B(n54), .Y(WrData[2]) );
  INVX2M U94 ( .A(RX_P_DATA[4]), .Y(n5) );
  INVX2M U95 ( .A(RX_P_DATA[5]), .Y(n4) );
  NAND3X2M U96 ( .A(n7), .B(n4), .C(RX_P_DATA[0]), .Y(n28) );
  OAI2BB1X2M U97 ( .A0N(ALU_OUT[1]), .A1N(n41), .B0(n65), .Y(TX_P_DATA[1]) );
  AOI22X1M U98 ( .A0(ALU_OUT[9]), .A1(n39), .B0(RdData[1]), .B1(RdEn), .Y(n65)
         );
  OAI2BB1X2M U99 ( .A0N(ALU_OUT[2]), .A1N(n41), .B0(n64), .Y(TX_P_DATA[2]) );
  AOI22X1M U100 ( .A0(ALU_OUT[10]), .A1(n39), .B0(RdData[2]), .B1(RdEn), .Y(
        n64) );
  OAI2BB1X2M U101 ( .A0N(ALU_OUT[3]), .A1N(n41), .B0(n63), .Y(TX_P_DATA[3]) );
  AOI22X1M U102 ( .A0(ALU_OUT[11]), .A1(n39), .B0(RdData[3]), .B1(RdEn), .Y(
        n63) );
  OAI2BB1X2M U103 ( .A0N(ALU_OUT[4]), .A1N(n41), .B0(n62), .Y(TX_P_DATA[4]) );
  AOI22X1M U104 ( .A0(ALU_OUT[12]), .A1(n39), .B0(RdData[4]), .B1(RdEn), .Y(
        n62) );
  OAI2BB1X2M U105 ( .A0N(ALU_OUT[5]), .A1N(n41), .B0(n61), .Y(TX_P_DATA[5]) );
  AOI22X1M U106 ( .A0(ALU_OUT[13]), .A1(n39), .B0(RdData[5]), .B1(RdEn), .Y(
        n61) );
  OAI2BB1X2M U107 ( .A0N(ALU_OUT[6]), .A1N(n41), .B0(n60), .Y(TX_P_DATA[6]) );
  AOI22X1M U108 ( .A0(ALU_OUT[14]), .A1(n39), .B0(RdData[6]), .B1(RdEn), .Y(
        n60) );
  OAI2BB1X2M U109 ( .A0N(ALU_OUT[7]), .A1N(n41), .B0(n59), .Y(TX_P_DATA[7]) );
  AOI22X1M U110 ( .A0(ALU_OUT[15]), .A1(n39), .B0(RdData[7]), .B1(RdEn), .Y(
        n59) );
  INVX2M U111 ( .A(RX_P_DATA[7]), .Y(n3) );
  AO21XLM U112 ( .A0(n42), .A1(func_alu[1]), .B0(ALU_FUN[1]), .Y(n80) );
  AO21XLM U113 ( .A0(n42), .A1(func_alu[3]), .B0(ALU_FUN[3]), .Y(n78) );
  AO21XLM U114 ( .A0(n42), .A1(func_alu[2]), .B0(ALU_FUN[2]), .Y(n79) );
  OAI2BB1X2M U115 ( .A0N(ALU_OUT[0]), .A1N(n41), .B0(n66), .Y(TX_P_DATA[0]) );
endmodule


module RegisterFile_ADDR_WIDTH4_DATA_WIDTH8 ( CLK, RST, RdEn, WrEn, Address, 
        WrData, RdData, RdData_Valid, REG0, REG1, REG2, REG3 );
  input [3:0] Address;
  input [7:0] WrData;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input CLK, RST, RdEn, WrEn;
  output RdData_Valid;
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
         N41, N42, N43, n13, n14, n15, n16, n17, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38,
         n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52,
         n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66,
         n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80,
         n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94,
         n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106,
         n107, n108, n109, n110, n111, n112, n113, n114, n115, n116, n117,
         n118, n119, n120, n121, n122, n123, n124, n125, n126, n127, n128,
         n129, n130, n131, n132, n133, n134, n135, n136, n137, n138, n139,
         n140, n141, n142, n143, n144, n145, n146, n147, n148, n149, n150,
         n151, n152, n153, n154, n155, n156, n157, n158, n159, n160, n161,
         n162, n163, n164, n165, n166, n167, n168, n169, n170, n171, n172,
         n173, n174, n175, n176, n177, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n18, n178, n179, n180, n181, n182, n183, n184, n185, n186,
         n187, n188, n189, n190, n191, n192, n193, n194, n195, n196, n197,
         n198, n199, n200, n201, n202, n203, n204, n205, n206, n207, n208,
         n209, n210, n211, n212, n213, n214, n215, n216, n217, n218, n219,
         n220, n221, n222, n223, n224, n225, n226, n227, n228, n229, n230,
         n231, n232, n233, n234;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign N14 = Address[3];

  DFFRQX2M \register_file_reg[13][7]  ( .D(n161), .CK(CLK), .RN(n215), .Q(
        \register_file[13][7] ) );
  DFFRQX2M \register_file_reg[13][6]  ( .D(n160), .CK(CLK), .RN(n215), .Q(
        \register_file[13][6] ) );
  DFFRQX2M \register_file_reg[13][5]  ( .D(n159), .CK(CLK), .RN(n214), .Q(
        \register_file[13][5] ) );
  DFFRQX2M \register_file_reg[13][4]  ( .D(n158), .CK(CLK), .RN(n214), .Q(
        \register_file[13][4] ) );
  DFFRQX2M \register_file_reg[13][3]  ( .D(n157), .CK(CLK), .RN(n214), .Q(
        \register_file[13][3] ) );
  DFFRQX2M \register_file_reg[13][2]  ( .D(n156), .CK(CLK), .RN(n214), .Q(
        \register_file[13][2] ) );
  DFFRQX2M \register_file_reg[13][1]  ( .D(n155), .CK(CLK), .RN(n214), .Q(
        \register_file[13][1] ) );
  DFFRQX2M \register_file_reg[13][0]  ( .D(n154), .CK(CLK), .RN(n214), .Q(
        \register_file[13][0] ) );
  DFFRQX2M \register_file_reg[9][7]  ( .D(n129), .CK(CLK), .RN(n212), .Q(
        \register_file[9][7] ) );
  DFFRQX2M \register_file_reg[9][6]  ( .D(n128), .CK(CLK), .RN(n212), .Q(
        \register_file[9][6] ) );
  DFFRQX2M \register_file_reg[9][5]  ( .D(n127), .CK(CLK), .RN(n212), .Q(
        \register_file[9][5] ) );
  DFFRQX2M \register_file_reg[9][4]  ( .D(n126), .CK(CLK), .RN(n212), .Q(
        \register_file[9][4] ) );
  DFFRQX2M \register_file_reg[9][3]  ( .D(n125), .CK(CLK), .RN(n212), .Q(
        \register_file[9][3] ) );
  DFFRQX2M \register_file_reg[9][2]  ( .D(n124), .CK(CLK), .RN(n212), .Q(
        \register_file[9][2] ) );
  DFFRQX2M \register_file_reg[9][1]  ( .D(n123), .CK(CLK), .RN(n212), .Q(
        \register_file[9][1] ) );
  DFFRQX2M \register_file_reg[9][0]  ( .D(n122), .CK(CLK), .RN(n212), .Q(
        \register_file[9][0] ) );
  DFFRQX2M \register_file_reg[5][7]  ( .D(n97), .CK(CLK), .RN(n210), .Q(
        \register_file[5][7] ) );
  DFFRQX2M \register_file_reg[5][6]  ( .D(n96), .CK(CLK), .RN(n210), .Q(
        \register_file[5][6] ) );
  DFFRQX2M \register_file_reg[5][5]  ( .D(n95), .CK(CLK), .RN(n210), .Q(
        \register_file[5][5] ) );
  DFFRQX2M \register_file_reg[5][4]  ( .D(n94), .CK(CLK), .RN(n210), .Q(
        \register_file[5][4] ) );
  DFFRQX2M \register_file_reg[5][3]  ( .D(n93), .CK(CLK), .RN(n210), .Q(
        \register_file[5][3] ) );
  DFFRQX2M \register_file_reg[5][2]  ( .D(n92), .CK(CLK), .RN(n210), .Q(
        \register_file[5][2] ) );
  DFFRQX2M \register_file_reg[5][1]  ( .D(n91), .CK(CLK), .RN(n210), .Q(
        \register_file[5][1] ) );
  DFFRQX2M \register_file_reg[5][0]  ( .D(n90), .CK(CLK), .RN(n210), .Q(
        \register_file[5][0] ) );
  DFFRQX2M \register_file_reg[15][7]  ( .D(n177), .CK(CLK), .RN(n207), .Q(
        \register_file[15][7] ) );
  DFFRQX2M \register_file_reg[15][6]  ( .D(n176), .CK(CLK), .RN(n216), .Q(
        \register_file[15][6] ) );
  DFFRQX2M \register_file_reg[15][5]  ( .D(n175), .CK(CLK), .RN(n216), .Q(
        \register_file[15][5] ) );
  DFFRQX2M \register_file_reg[15][4]  ( .D(n174), .CK(CLK), .RN(n215), .Q(
        \register_file[15][4] ) );
  DFFRQX2M \register_file_reg[15][3]  ( .D(n173), .CK(CLK), .RN(n215), .Q(
        \register_file[15][3] ) );
  DFFRQX2M \register_file_reg[15][2]  ( .D(n172), .CK(CLK), .RN(n215), .Q(
        \register_file[15][2] ) );
  DFFRQX2M \register_file_reg[15][1]  ( .D(n171), .CK(CLK), .RN(n215), .Q(
        \register_file[15][1] ) );
  DFFRQX2M \register_file_reg[15][0]  ( .D(n170), .CK(CLK), .RN(n215), .Q(
        \register_file[15][0] ) );
  DFFRQX2M \register_file_reg[11][7]  ( .D(n145), .CK(CLK), .RN(n214), .Q(
        \register_file[11][7] ) );
  DFFRQX2M \register_file_reg[11][6]  ( .D(n144), .CK(CLK), .RN(n213), .Q(
        \register_file[11][6] ) );
  DFFRQX2M \register_file_reg[11][5]  ( .D(n143), .CK(CLK), .RN(n213), .Q(
        \register_file[11][5] ) );
  DFFRQX2M \register_file_reg[11][4]  ( .D(n142), .CK(CLK), .RN(n213), .Q(
        \register_file[11][4] ) );
  DFFRQX2M \register_file_reg[11][3]  ( .D(n141), .CK(CLK), .RN(n213), .Q(
        \register_file[11][3] ) );
  DFFRQX2M \register_file_reg[11][2]  ( .D(n140), .CK(CLK), .RN(n213), .Q(
        \register_file[11][2] ) );
  DFFRQX2M \register_file_reg[11][1]  ( .D(n139), .CK(CLK), .RN(n213), .Q(
        \register_file[11][1] ) );
  DFFRQX2M \register_file_reg[11][0]  ( .D(n138), .CK(CLK), .RN(n213), .Q(
        \register_file[11][0] ) );
  DFFRQX2M \register_file_reg[7][7]  ( .D(n113), .CK(CLK), .RN(n211), .Q(
        \register_file[7][7] ) );
  DFFRQX2M \register_file_reg[7][6]  ( .D(n112), .CK(CLK), .RN(n211), .Q(
        \register_file[7][6] ) );
  DFFRQX2M \register_file_reg[7][5]  ( .D(n111), .CK(CLK), .RN(n211), .Q(
        \register_file[7][5] ) );
  DFFRQX2M \register_file_reg[7][4]  ( .D(n110), .CK(CLK), .RN(n211), .Q(
        \register_file[7][4] ) );
  DFFRQX2M \register_file_reg[7][3]  ( .D(n109), .CK(CLK), .RN(n211), .Q(
        \register_file[7][3] ) );
  DFFRQX2M \register_file_reg[7][2]  ( .D(n108), .CK(CLK), .RN(n211), .Q(
        \register_file[7][2] ) );
  DFFRQX2M \register_file_reg[7][1]  ( .D(n107), .CK(CLK), .RN(n211), .Q(
        \register_file[7][1] ) );
  DFFRQX2M \register_file_reg[7][0]  ( .D(n106), .CK(CLK), .RN(n211), .Q(
        \register_file[7][0] ) );
  DFFRQX2M \register_file_reg[14][7]  ( .D(n169), .CK(CLK), .RN(n215), .Q(
        \register_file[14][7] ) );
  DFFRQX2M \register_file_reg[14][6]  ( .D(n168), .CK(CLK), .RN(n215), .Q(
        \register_file[14][6] ) );
  DFFRQX2M \register_file_reg[14][5]  ( .D(n167), .CK(CLK), .RN(n215), .Q(
        \register_file[14][5] ) );
  DFFRQX2M \register_file_reg[14][4]  ( .D(n166), .CK(CLK), .RN(n215), .Q(
        \register_file[14][4] ) );
  DFFRQX2M \register_file_reg[14][3]  ( .D(n165), .CK(CLK), .RN(n215), .Q(
        \register_file[14][3] ) );
  DFFRQX2M \register_file_reg[14][2]  ( .D(n164), .CK(CLK), .RN(n215), .Q(
        \register_file[14][2] ) );
  DFFRQX2M \register_file_reg[14][1]  ( .D(n163), .CK(CLK), .RN(n215), .Q(
        \register_file[14][1] ) );
  DFFRQX2M \register_file_reg[14][0]  ( .D(n162), .CK(CLK), .RN(n215), .Q(
        \register_file[14][0] ) );
  DFFRQX2M \register_file_reg[10][7]  ( .D(n137), .CK(CLK), .RN(n213), .Q(
        \register_file[10][7] ) );
  DFFRQX2M \register_file_reg[10][6]  ( .D(n136), .CK(CLK), .RN(n213), .Q(
        \register_file[10][6] ) );
  DFFRQX2M \register_file_reg[10][5]  ( .D(n135), .CK(CLK), .RN(n213), .Q(
        \register_file[10][5] ) );
  DFFRQX2M \register_file_reg[10][4]  ( .D(n134), .CK(CLK), .RN(n213), .Q(
        \register_file[10][4] ) );
  DFFRQX2M \register_file_reg[10][3]  ( .D(n133), .CK(CLK), .RN(n213), .Q(
        \register_file[10][3] ) );
  DFFRQX2M \register_file_reg[10][2]  ( .D(n132), .CK(CLK), .RN(n213), .Q(
        \register_file[10][2] ) );
  DFFRQX2M \register_file_reg[10][1]  ( .D(n131), .CK(CLK), .RN(n213), .Q(
        \register_file[10][1] ) );
  DFFRQX2M \register_file_reg[10][0]  ( .D(n130), .CK(CLK), .RN(n213), .Q(
        \register_file[10][0] ) );
  DFFRQX2M \register_file_reg[6][7]  ( .D(n105), .CK(CLK), .RN(n211), .Q(
        \register_file[6][7] ) );
  DFFRQX2M \register_file_reg[6][6]  ( .D(n104), .CK(CLK), .RN(n211), .Q(
        \register_file[6][6] ) );
  DFFRQX2M \register_file_reg[6][5]  ( .D(n103), .CK(CLK), .RN(n211), .Q(
        \register_file[6][5] ) );
  DFFRQX2M \register_file_reg[6][4]  ( .D(n102), .CK(CLK), .RN(n211), .Q(
        \register_file[6][4] ) );
  DFFRQX2M \register_file_reg[6][3]  ( .D(n101), .CK(CLK), .RN(n211), .Q(
        \register_file[6][3] ) );
  DFFRQX2M \register_file_reg[6][2]  ( .D(n100), .CK(CLK), .RN(n210), .Q(
        \register_file[6][2] ) );
  DFFRQX2M \register_file_reg[6][1]  ( .D(n99), .CK(CLK), .RN(n210), .Q(
        \register_file[6][1] ) );
  DFFRQX2M \register_file_reg[6][0]  ( .D(n98), .CK(CLK), .RN(n210), .Q(
        \register_file[6][0] ) );
  DFFRQX2M \register_file_reg[12][7]  ( .D(n153), .CK(CLK), .RN(n214), .Q(
        \register_file[12][7] ) );
  DFFRQX2M \register_file_reg[12][6]  ( .D(n152), .CK(CLK), .RN(n214), .Q(
        \register_file[12][6] ) );
  DFFRQX2M \register_file_reg[12][5]  ( .D(n151), .CK(CLK), .RN(n214), .Q(
        \register_file[12][5] ) );
  DFFRQX2M \register_file_reg[12][4]  ( .D(n150), .CK(CLK), .RN(n214), .Q(
        \register_file[12][4] ) );
  DFFRQX2M \register_file_reg[12][3]  ( .D(n149), .CK(CLK), .RN(n214), .Q(
        \register_file[12][3] ) );
  DFFRQX2M \register_file_reg[12][2]  ( .D(n148), .CK(CLK), .RN(n214), .Q(
        \register_file[12][2] ) );
  DFFRQX2M \register_file_reg[12][1]  ( .D(n147), .CK(CLK), .RN(n214), .Q(
        \register_file[12][1] ) );
  DFFRQX2M \register_file_reg[12][0]  ( .D(n146), .CK(CLK), .RN(n214), .Q(
        \register_file[12][0] ) );
  DFFRQX2M \register_file_reg[8][7]  ( .D(n121), .CK(CLK), .RN(n212), .Q(
        \register_file[8][7] ) );
  DFFRQX2M \register_file_reg[8][6]  ( .D(n120), .CK(CLK), .RN(n212), .Q(
        \register_file[8][6] ) );
  DFFRQX2M \register_file_reg[8][5]  ( .D(n119), .CK(CLK), .RN(n212), .Q(
        \register_file[8][5] ) );
  DFFRQX2M \register_file_reg[8][4]  ( .D(n118), .CK(CLK), .RN(n212), .Q(
        \register_file[8][4] ) );
  DFFRQX2M \register_file_reg[8][3]  ( .D(n117), .CK(CLK), .RN(n212), .Q(
        \register_file[8][3] ) );
  DFFRQX2M \register_file_reg[8][2]  ( .D(n116), .CK(CLK), .RN(n212), .Q(
        \register_file[8][2] ) );
  DFFRQX2M \register_file_reg[8][1]  ( .D(n115), .CK(CLK), .RN(n212), .Q(
        \register_file[8][1] ) );
  DFFRQX2M \register_file_reg[8][0]  ( .D(n114), .CK(CLK), .RN(n211), .Q(
        \register_file[8][0] ) );
  DFFRQX2M \register_file_reg[4][7]  ( .D(n89), .CK(CLK), .RN(n210), .Q(
        \register_file[4][7] ) );
  DFFRQX2M \register_file_reg[4][6]  ( .D(n88), .CK(CLK), .RN(n210), .Q(
        \register_file[4][6] ) );
  DFFRQX2M \register_file_reg[4][5]  ( .D(n87), .CK(CLK), .RN(n210), .Q(
        \register_file[4][5] ) );
  DFFRQX2M \register_file_reg[4][4]  ( .D(n86), .CK(CLK), .RN(n210), .Q(
        \register_file[4][4] ) );
  DFFRQX2M \register_file_reg[4][3]  ( .D(n85), .CK(CLK), .RN(n209), .Q(
        \register_file[4][3] ) );
  DFFRQX2M \register_file_reg[4][2]  ( .D(n84), .CK(CLK), .RN(n209), .Q(
        \register_file[4][2] ) );
  DFFRQX2M \register_file_reg[4][1]  ( .D(n83), .CK(CLK), .RN(n209), .Q(
        \register_file[4][1] ) );
  DFFRQX2M \register_file_reg[4][0]  ( .D(n82), .CK(CLK), .RN(n209), .Q(
        \register_file[4][0] ) );
  DFFSQX2M \register_file_reg[3][5]  ( .D(n79), .CK(CLK), .SN(n207), .Q(
        REG3[5]) );
  DFFRQX2M \RdData_reg[7]  ( .D(n49), .CK(CLK), .RN(n207), .Q(RdData[7]) );
  DFFRQX2M \RdData_reg[6]  ( .D(n48), .CK(CLK), .RN(n207), .Q(RdData[6]) );
  DFFRQX2M \RdData_reg[5]  ( .D(n47), .CK(CLK), .RN(n207), .Q(RdData[5]) );
  DFFRQX2M \RdData_reg[4]  ( .D(n46), .CK(CLK), .RN(n207), .Q(RdData[4]) );
  DFFRQX2M \RdData_reg[3]  ( .D(n45), .CK(CLK), .RN(n209), .Q(RdData[3]) );
  DFFRQX2M \RdData_reg[2]  ( .D(n44), .CK(CLK), .RN(n207), .Q(RdData[2]) );
  DFFRQX2M \RdData_reg[1]  ( .D(n43), .CK(CLK), .RN(n207), .Q(RdData[1]) );
  DFFRQX2M \RdData_reg[0]  ( .D(n42), .CK(CLK), .RN(n207), .Q(RdData[0]) );
  DFFRQX2M \register_file_reg[3][0]  ( .D(n74), .CK(CLK), .RN(n209), .Q(
        REG3[0]) );
  DFFRQX2M \register_file_reg[3][2]  ( .D(n76), .CK(CLK), .RN(n209), .Q(
        REG3[2]) );
  DFFRQX2M \register_file_reg[3][3]  ( .D(n77), .CK(CLK), .RN(n209), .Q(
        REG3[3]) );
  DFFRQX2M \register_file_reg[3][4]  ( .D(n78), .CK(CLK), .RN(n209), .Q(
        REG3[4]) );
  DFFRQX2M \register_file_reg[3][7]  ( .D(n81), .CK(CLK), .RN(n209), .Q(
        REG3[7]) );
  DFFRQX2M \register_file_reg[3][6]  ( .D(n80), .CK(CLK), .RN(n209), .Q(
        REG3[6]) );
  DFFRQX2M \register_file_reg[2][1]  ( .D(n67), .CK(CLK), .RN(n208), .Q(
        REG2[1]) );
  DFFRQX2M RdData_Valid_reg ( .D(n41), .CK(CLK), .RN(n211), .Q(RdData_Valid)
         );
  DFFRQX2M \register_file_reg[3][1]  ( .D(n75), .CK(CLK), .RN(n209), .Q(
        REG3[1]) );
  DFFSQX2M \register_file_reg[2][0]  ( .D(n66), .CK(CLK), .SN(n207), .Q(
        REG2[0]) );
  DFFRQX2M \register_file_reg[2][4]  ( .D(n70), .CK(CLK), .RN(n209), .Q(
        REG2[4]) );
  DFFSQX2M \register_file_reg[2][7]  ( .D(n73), .CK(CLK), .SN(n207), .Q(
        REG2[7]) );
  DFFRQX2M \register_file_reg[2][5]  ( .D(n71), .CK(CLK), .RN(n209), .Q(
        REG2[5]) );
  DFFRQX2M \register_file_reg[2][6]  ( .D(n72), .CK(CLK), .RN(n209), .Q(
        REG2[6]) );
  DFFRQX2M \register_file_reg[2][2]  ( .D(n68), .CK(CLK), .RN(n208), .Q(
        REG2[2]) );
  DFFRQX2M \register_file_reg[2][3]  ( .D(n69), .CK(CLK), .RN(n208), .Q(
        REG2[3]) );
  DFFRQX2M \register_file_reg[0][2]  ( .D(n52), .CK(CLK), .RN(n208), .Q(
        REG0[2]) );
  DFFRQX2M \register_file_reg[0][1]  ( .D(n51), .CK(CLK), .RN(n208), .Q(
        REG0[1]) );
  DFFRQX2M \register_file_reg[0][0]  ( .D(n50), .CK(CLK), .RN(n207), .Q(
        REG0[0]) );
  DFFRQX2M \register_file_reg[0][3]  ( .D(n53), .CK(CLK), .RN(n208), .Q(
        REG0[3]) );
  DFFRQX2M \register_file_reg[0][4]  ( .D(n54), .CK(CLK), .RN(n208), .Q(
        REG0[4]) );
  DFFRQX2M \register_file_reg[0][5]  ( .D(n55), .CK(CLK), .RN(n208), .Q(
        REG0[5]) );
  DFFRQX2M \register_file_reg[0][6]  ( .D(n56), .CK(CLK), .RN(n208), .Q(
        REG0[6]) );
  DFFRHQX2M \register_file_reg[1][0]  ( .D(n58), .CK(CLK), .RN(n207), .Q(
        REG1[0]) );
  DFFRHQX2M \register_file_reg[1][5]  ( .D(n63), .CK(CLK), .RN(n208), .Q(
        REG1[5]) );
  DFFRHQX2M \register_file_reg[1][4]  ( .D(n62), .CK(CLK), .RN(n208), .Q(
        REG1[4]) );
  DFFRHQX2M \register_file_reg[1][2]  ( .D(n60), .CK(CLK), .RN(n208), .Q(
        REG1[2]) );
  DFFRHQX4M \register_file_reg[1][6]  ( .D(n64), .CK(CLK), .RN(n207), .Q(
        REG1[6]) );
  DFFRHQX2M \register_file_reg[1][3]  ( .D(n61), .CK(CLK), .RN(n208), .Q(
        REG1[3]) );
  DFFRHQX2M \register_file_reg[0][7]  ( .D(n57), .CK(CLK), .RN(RST), .Q(
        REG0[7]) );
  DFFRHQX4M \register_file_reg[1][1]  ( .D(n59), .CK(CLK), .RN(n208), .Q(
        REG1[1]) );
  DFFRHQX8M \register_file_reg[1][7]  ( .D(n65), .CK(CLK), .RN(n207), .Q(
        REG1[7]) );
  NOR2X2M U3 ( .A(n224), .B(n223), .Y(n1) );
  INVXLM U4 ( .A(REG1[6]), .Y(n2) );
  INVX2M U5 ( .A(n2), .Y(n3) );
  NOR2X2M U6 ( .A(n206), .B(N13), .Y(n21) );
  MX2XLM U7 ( .A(REG0[5]), .B(WrData[5]), .S0(n222), .Y(n55) );
  MX2XLM U8 ( .A(REG0[6]), .B(WrData[6]), .S0(n222), .Y(n56) );
  INVX2M U9 ( .A(n201), .Y(n202) );
  INVX2M U10 ( .A(n200), .Y(n203) );
  BUFX2M U11 ( .A(n204), .Y(n200) );
  BUFX2M U12 ( .A(n204), .Y(n201) );
  INVX2M U13 ( .A(n19), .Y(n223) );
  INVX2M U14 ( .A(n15), .Y(n222) );
  NAND2X2M U15 ( .A(n21), .B(n17), .Y(n20) );
  NAND2X2M U16 ( .A(n21), .B(n19), .Y(n22) );
  NAND2X2M U17 ( .A(n24), .B(n17), .Y(n23) );
  NAND2X2M U18 ( .A(n24), .B(n19), .Y(n25) );
  NAND2X2M U19 ( .A(n27), .B(n17), .Y(n26) );
  NAND2X2M U20 ( .A(n27), .B(n19), .Y(n29) );
  NAND2X2M U21 ( .A(n31), .B(n24), .Y(n36) );
  NAND2X2M U22 ( .A(n33), .B(n24), .Y(n37) );
  NAND2X2M U23 ( .A(n31), .B(n27), .Y(n38) );
  NAND2X2M U24 ( .A(n33), .B(n27), .Y(n40) );
  NAND2X2M U25 ( .A(n31), .B(n21), .Y(n34) );
  NAND2X2M U26 ( .A(n33), .B(n21), .Y(n35) );
  NAND2X2M U27 ( .A(n31), .B(n16), .Y(n30) );
  NAND2X2M U28 ( .A(n33), .B(n16), .Y(n32) );
  NAND2BX2M U29 ( .AN(n224), .B(n17), .Y(n15) );
  AND2X2M U30 ( .A(n39), .B(N11), .Y(n33) );
  AND2X2M U31 ( .A(n28), .B(N11), .Y(n19) );
  INVX2M U32 ( .A(n16), .Y(n224) );
  INVX2M U33 ( .A(n14), .Y(n225) );
  NOR2X2M U34 ( .A(n205), .B(N13), .Y(n16) );
  NOR2BX2M U35 ( .AN(n13), .B(N14), .Y(n28) );
  AND2X2M U36 ( .A(N13), .B(n206), .Y(n24) );
  AND2X2M U37 ( .A(N13), .B(n205), .Y(n27) );
  AND2X2M U38 ( .A(n39), .B(n204), .Y(n31) );
  AND2X2M U39 ( .A(n28), .B(n204), .Y(n17) );
  AND2X2M U40 ( .A(N14), .B(n13), .Y(n39) );
  INVX2M U41 ( .A(n206), .Y(n205) );
  INVX2M U42 ( .A(WrData[0]), .Y(n234) );
  INVX2M U43 ( .A(WrData[1]), .Y(n233) );
  INVX2M U44 ( .A(WrData[3]), .Y(n231) );
  INVX2M U45 ( .A(WrData[4]), .Y(n230) );
  INVX2M U46 ( .A(WrData[5]), .Y(n229) );
  INVX2M U47 ( .A(WrData[7]), .Y(n227) );
  NAND2X2M U48 ( .A(RdEn), .B(n226), .Y(n14) );
  NOR2X2M U49 ( .A(n226), .B(RdEn), .Y(n13) );
  BUFX2M U50 ( .A(n221), .Y(n207) );
  BUFX2M U51 ( .A(n221), .Y(n208) );
  BUFX2M U52 ( .A(n220), .Y(n209) );
  BUFX2M U53 ( .A(n220), .Y(n210) );
  BUFX2M U54 ( .A(n219), .Y(n211) );
  BUFX2M U55 ( .A(n219), .Y(n212) );
  BUFX2M U56 ( .A(n218), .Y(n213) );
  BUFX2M U57 ( .A(n218), .Y(n214) );
  BUFX2M U58 ( .A(n217), .Y(n215) );
  BUFX2M U59 ( .A(n217), .Y(n216) );
  INVX2M U60 ( .A(N12), .Y(n206) );
  INVX2M U61 ( .A(N11), .Y(n204) );
  INVX2M U62 ( .A(WrEn), .Y(n226) );
  INVX2M U63 ( .A(WrData[6]), .Y(n228) );
  INVX2M U64 ( .A(WrData[2]), .Y(n232) );
  BUFX2M U65 ( .A(RST), .Y(n220) );
  BUFX2M U66 ( .A(RST), .Y(n219) );
  BUFX2M U67 ( .A(RST), .Y(n218) );
  BUFX2M U68 ( .A(RST), .Y(n217) );
  BUFX2M U69 ( .A(RST), .Y(n221) );
  OAI2BB2X1M U70 ( .B0(n233), .B1(n20), .A0N(REG2[1]), .A1N(n20), .Y(n67) );
  OAI2BB2X1M U71 ( .B0(n232), .B1(n20), .A0N(REG2[2]), .A1N(n20), .Y(n68) );
  OAI2BB2X1M U72 ( .B0(n231), .B1(n20), .A0N(REG2[3]), .A1N(n20), .Y(n69) );
  OAI2BB2X1M U73 ( .B0(n230), .B1(n20), .A0N(REG2[4]), .A1N(n20), .Y(n70) );
  OAI2BB2X1M U74 ( .B0(n229), .B1(n20), .A0N(REG2[5]), .A1N(n20), .Y(n71) );
  OAI2BB2X1M U75 ( .B0(n228), .B1(n20), .A0N(REG2[6]), .A1N(n20), .Y(n72) );
  OAI2BB2X1M U76 ( .B0(n234), .B1(n22), .A0N(REG3[0]), .A1N(n22), .Y(n74) );
  OAI2BB2X1M U77 ( .B0(n233), .B1(n22), .A0N(REG3[1]), .A1N(n22), .Y(n75) );
  OAI2BB2X1M U78 ( .B0(n232), .B1(n22), .A0N(REG3[2]), .A1N(n22), .Y(n76) );
  OAI2BB2X1M U79 ( .B0(n231), .B1(n22), .A0N(REG3[3]), .A1N(n22), .Y(n77) );
  OAI2BB2X1M U80 ( .B0(n230), .B1(n22), .A0N(REG3[4]), .A1N(n22), .Y(n78) );
  OAI2BB2X1M U81 ( .B0(n228), .B1(n22), .A0N(REG3[6]), .A1N(n22), .Y(n80) );
  OAI2BB2X1M U82 ( .B0(n227), .B1(n22), .A0N(REG3[7]), .A1N(n22), .Y(n81) );
  OAI2BB2X1M U83 ( .B0(n234), .B1(n34), .A0N(\register_file[10][0] ), .A1N(n34), .Y(n130) );
  OAI2BB2X1M U84 ( .B0(n233), .B1(n34), .A0N(\register_file[10][1] ), .A1N(n34), .Y(n131) );
  OAI2BB2X1M U85 ( .B0(n232), .B1(n34), .A0N(\register_file[10][2] ), .A1N(n34), .Y(n132) );
  OAI2BB2X1M U86 ( .B0(n231), .B1(n34), .A0N(\register_file[10][3] ), .A1N(n34), .Y(n133) );
  OAI2BB2X1M U87 ( .B0(n230), .B1(n34), .A0N(\register_file[10][4] ), .A1N(n34), .Y(n134) );
  OAI2BB2X1M U88 ( .B0(n229), .B1(n34), .A0N(\register_file[10][5] ), .A1N(n34), .Y(n135) );
  OAI2BB2X1M U89 ( .B0(n228), .B1(n34), .A0N(\register_file[10][6] ), .A1N(n34), .Y(n136) );
  OAI2BB2X1M U90 ( .B0(n227), .B1(n34), .A0N(\register_file[10][7] ), .A1N(n34), .Y(n137) );
  OAI2BB2X1M U91 ( .B0(n234), .B1(n35), .A0N(\register_file[11][0] ), .A1N(n35), .Y(n138) );
  OAI2BB2X1M U92 ( .B0(n233), .B1(n35), .A0N(\register_file[11][1] ), .A1N(n35), .Y(n139) );
  OAI2BB2X1M U93 ( .B0(n232), .B1(n35), .A0N(\register_file[11][2] ), .A1N(n35), .Y(n140) );
  OAI2BB2X1M U94 ( .B0(n231), .B1(n35), .A0N(\register_file[11][3] ), .A1N(n35), .Y(n141) );
  OAI2BB2X1M U95 ( .B0(n230), .B1(n35), .A0N(\register_file[11][4] ), .A1N(n35), .Y(n142) );
  OAI2BB2X1M U96 ( .B0(n229), .B1(n35), .A0N(\register_file[11][5] ), .A1N(n35), .Y(n143) );
  OAI2BB2X1M U97 ( .B0(n228), .B1(n35), .A0N(\register_file[11][6] ), .A1N(n35), .Y(n144) );
  OAI2BB2X1M U98 ( .B0(n227), .B1(n35), .A0N(\register_file[11][7] ), .A1N(n35), .Y(n145) );
  OAI2BB2X1M U99 ( .B0(n234), .B1(n30), .A0N(\register_file[8][0] ), .A1N(n30), 
        .Y(n114) );
  OAI2BB2X1M U100 ( .B0(n233), .B1(n30), .A0N(\register_file[8][1] ), .A1N(n30), .Y(n115) );
  OAI2BB2X1M U101 ( .B0(n232), .B1(n30), .A0N(\register_file[8][2] ), .A1N(n30), .Y(n116) );
  OAI2BB2X1M U102 ( .B0(n231), .B1(n30), .A0N(\register_file[8][3] ), .A1N(n30), .Y(n117) );
  OAI2BB2X1M U103 ( .B0(n230), .B1(n30), .A0N(\register_file[8][4] ), .A1N(n30), .Y(n118) );
  OAI2BB2X1M U104 ( .B0(n229), .B1(n30), .A0N(\register_file[8][5] ), .A1N(n30), .Y(n119) );
  OAI2BB2X1M U105 ( .B0(n228), .B1(n30), .A0N(\register_file[8][6] ), .A1N(n30), .Y(n120) );
  OAI2BB2X1M U106 ( .B0(n227), .B1(n30), .A0N(\register_file[8][7] ), .A1N(n30), .Y(n121) );
  OAI2BB2X1M U107 ( .B0(n234), .B1(n32), .A0N(\register_file[9][0] ), .A1N(n32), .Y(n122) );
  OAI2BB2X1M U108 ( .B0(n233), .B1(n32), .A0N(\register_file[9][1] ), .A1N(n32), .Y(n123) );
  OAI2BB2X1M U109 ( .B0(n232), .B1(n32), .A0N(\register_file[9][2] ), .A1N(n32), .Y(n124) );
  OAI2BB2X1M U110 ( .B0(n231), .B1(n32), .A0N(\register_file[9][3] ), .A1N(n32), .Y(n125) );
  OAI2BB2X1M U111 ( .B0(n230), .B1(n32), .A0N(\register_file[9][4] ), .A1N(n32), .Y(n126) );
  OAI2BB2X1M U112 ( .B0(n229), .B1(n32), .A0N(\register_file[9][5] ), .A1N(n32), .Y(n127) );
  OAI2BB2X1M U113 ( .B0(n228), .B1(n32), .A0N(\register_file[9][6] ), .A1N(n32), .Y(n128) );
  OAI2BB2X1M U114 ( .B0(n227), .B1(n32), .A0N(\register_file[9][7] ), .A1N(n32), .Y(n129) );
  OAI2BB2X1M U115 ( .B0(n234), .B1(n23), .A0N(\register_file[4][0] ), .A1N(n23), .Y(n82) );
  OAI2BB2X1M U116 ( .B0(n233), .B1(n23), .A0N(\register_file[4][1] ), .A1N(n23), .Y(n83) );
  OAI2BB2X1M U117 ( .B0(n232), .B1(n23), .A0N(\register_file[4][2] ), .A1N(n23), .Y(n84) );
  OAI2BB2X1M U118 ( .B0(n231), .B1(n23), .A0N(\register_file[4][3] ), .A1N(n23), .Y(n85) );
  OAI2BB2X1M U119 ( .B0(n230), .B1(n23), .A0N(\register_file[4][4] ), .A1N(n23), .Y(n86) );
  OAI2BB2X1M U120 ( .B0(n229), .B1(n23), .A0N(\register_file[4][5] ), .A1N(n23), .Y(n87) );
  OAI2BB2X1M U121 ( .B0(n228), .B1(n23), .A0N(\register_file[4][6] ), .A1N(n23), .Y(n88) );
  OAI2BB2X1M U122 ( .B0(n227), .B1(n23), .A0N(\register_file[4][7] ), .A1N(n23), .Y(n89) );
  OAI2BB2X1M U123 ( .B0(n234), .B1(n25), .A0N(\register_file[5][0] ), .A1N(n25), .Y(n90) );
  OAI2BB2X1M U124 ( .B0(n233), .B1(n25), .A0N(\register_file[5][1] ), .A1N(n25), .Y(n91) );
  OAI2BB2X1M U125 ( .B0(n232), .B1(n25), .A0N(\register_file[5][2] ), .A1N(n25), .Y(n92) );
  OAI2BB2X1M U126 ( .B0(n231), .B1(n25), .A0N(\register_file[5][3] ), .A1N(n25), .Y(n93) );
  OAI2BB2X1M U127 ( .B0(n230), .B1(n25), .A0N(\register_file[5][4] ), .A1N(n25), .Y(n94) );
  OAI2BB2X1M U128 ( .B0(n229), .B1(n25), .A0N(\register_file[5][5] ), .A1N(n25), .Y(n95) );
  OAI2BB2X1M U129 ( .B0(n228), .B1(n25), .A0N(\register_file[5][6] ), .A1N(n25), .Y(n96) );
  OAI2BB2X1M U130 ( .B0(n227), .B1(n25), .A0N(\register_file[5][7] ), .A1N(n25), .Y(n97) );
  OAI2BB2X1M U131 ( .B0(n234), .B1(n26), .A0N(\register_file[6][0] ), .A1N(n26), .Y(n98) );
  OAI2BB2X1M U132 ( .B0(n233), .B1(n26), .A0N(\register_file[6][1] ), .A1N(n26), .Y(n99) );
  OAI2BB2X1M U133 ( .B0(n232), .B1(n26), .A0N(\register_file[6][2] ), .A1N(n26), .Y(n100) );
  OAI2BB2X1M U134 ( .B0(n231), .B1(n26), .A0N(\register_file[6][3] ), .A1N(n26), .Y(n101) );
  OAI2BB2X1M U135 ( .B0(n230), .B1(n26), .A0N(\register_file[6][4] ), .A1N(n26), .Y(n102) );
  OAI2BB2X1M U136 ( .B0(n229), .B1(n26), .A0N(\register_file[6][5] ), .A1N(n26), .Y(n103) );
  OAI2BB2X1M U137 ( .B0(n228), .B1(n26), .A0N(\register_file[6][6] ), .A1N(n26), .Y(n104) );
  OAI2BB2X1M U138 ( .B0(n227), .B1(n26), .A0N(\register_file[6][7] ), .A1N(n26), .Y(n105) );
  OAI2BB2X1M U139 ( .B0(n234), .B1(n29), .A0N(\register_file[7][0] ), .A1N(n29), .Y(n106) );
  OAI2BB2X1M U140 ( .B0(n233), .B1(n29), .A0N(\register_file[7][1] ), .A1N(n29), .Y(n107) );
  OAI2BB2X1M U141 ( .B0(n232), .B1(n29), .A0N(\register_file[7][2] ), .A1N(n29), .Y(n108) );
  OAI2BB2X1M U142 ( .B0(n231), .B1(n29), .A0N(\register_file[7][3] ), .A1N(n29), .Y(n109) );
  OAI2BB2X1M U143 ( .B0(n230), .B1(n29), .A0N(\register_file[7][4] ), .A1N(n29), .Y(n110) );
  OAI2BB2X1M U144 ( .B0(n229), .B1(n29), .A0N(\register_file[7][5] ), .A1N(n29), .Y(n111) );
  OAI2BB2X1M U145 ( .B0(n228), .B1(n29), .A0N(\register_file[7][6] ), .A1N(n29), .Y(n112) );
  OAI2BB2X1M U146 ( .B0(n227), .B1(n29), .A0N(\register_file[7][7] ), .A1N(n29), .Y(n113) );
  OAI2BB2X1M U147 ( .B0(n234), .B1(n36), .A0N(\register_file[12][0] ), .A1N(
        n36), .Y(n146) );
  OAI2BB2X1M U148 ( .B0(n233), .B1(n36), .A0N(\register_file[12][1] ), .A1N(
        n36), .Y(n147) );
  OAI2BB2X1M U149 ( .B0(n232), .B1(n36), .A0N(\register_file[12][2] ), .A1N(
        n36), .Y(n148) );
  OAI2BB2X1M U150 ( .B0(n231), .B1(n36), .A0N(\register_file[12][3] ), .A1N(
        n36), .Y(n149) );
  OAI2BB2X1M U151 ( .B0(n230), .B1(n36), .A0N(\register_file[12][4] ), .A1N(
        n36), .Y(n150) );
  OAI2BB2X1M U152 ( .B0(n229), .B1(n36), .A0N(\register_file[12][5] ), .A1N(
        n36), .Y(n151) );
  OAI2BB2X1M U153 ( .B0(n228), .B1(n36), .A0N(\register_file[12][6] ), .A1N(
        n36), .Y(n152) );
  OAI2BB2X1M U154 ( .B0(n227), .B1(n36), .A0N(\register_file[12][7] ), .A1N(
        n36), .Y(n153) );
  OAI2BB2X1M U155 ( .B0(n234), .B1(n37), .A0N(\register_file[13][0] ), .A1N(
        n37), .Y(n154) );
  OAI2BB2X1M U156 ( .B0(n233), .B1(n37), .A0N(\register_file[13][1] ), .A1N(
        n37), .Y(n155) );
  OAI2BB2X1M U157 ( .B0(n232), .B1(n37), .A0N(\register_file[13][2] ), .A1N(
        n37), .Y(n156) );
  OAI2BB2X1M U158 ( .B0(n231), .B1(n37), .A0N(\register_file[13][3] ), .A1N(
        n37), .Y(n157) );
  OAI2BB2X1M U159 ( .B0(n230), .B1(n37), .A0N(\register_file[13][4] ), .A1N(
        n37), .Y(n158) );
  OAI2BB2X1M U160 ( .B0(n229), .B1(n37), .A0N(\register_file[13][5] ), .A1N(
        n37), .Y(n159) );
  OAI2BB2X1M U161 ( .B0(n228), .B1(n37), .A0N(\register_file[13][6] ), .A1N(
        n37), .Y(n160) );
  OAI2BB2X1M U162 ( .B0(n227), .B1(n37), .A0N(\register_file[13][7] ), .A1N(
        n37), .Y(n161) );
  OAI2BB2X1M U163 ( .B0(n234), .B1(n38), .A0N(\register_file[14][0] ), .A1N(
        n38), .Y(n162) );
  OAI2BB2X1M U164 ( .B0(n233), .B1(n38), .A0N(\register_file[14][1] ), .A1N(
        n38), .Y(n163) );
  OAI2BB2X1M U165 ( .B0(n232), .B1(n38), .A0N(\register_file[14][2] ), .A1N(
        n38), .Y(n164) );
  OAI2BB2X1M U166 ( .B0(n231), .B1(n38), .A0N(\register_file[14][3] ), .A1N(
        n38), .Y(n165) );
  OAI2BB2X1M U167 ( .B0(n230), .B1(n38), .A0N(\register_file[14][4] ), .A1N(
        n38), .Y(n166) );
  OAI2BB2X1M U168 ( .B0(n229), .B1(n38), .A0N(\register_file[14][5] ), .A1N(
        n38), .Y(n167) );
  OAI2BB2X1M U169 ( .B0(n228), .B1(n38), .A0N(\register_file[14][6] ), .A1N(
        n38), .Y(n168) );
  OAI2BB2X1M U170 ( .B0(n227), .B1(n38), .A0N(\register_file[14][7] ), .A1N(
        n38), .Y(n169) );
  OAI2BB2X1M U171 ( .B0(n234), .B1(n40), .A0N(\register_file[15][0] ), .A1N(
        n40), .Y(n170) );
  OAI2BB2X1M U172 ( .B0(n233), .B1(n40), .A0N(\register_file[15][1] ), .A1N(
        n40), .Y(n171) );
  OAI2BB2X1M U173 ( .B0(n232), .B1(n40), .A0N(\register_file[15][2] ), .A1N(
        n40), .Y(n172) );
  OAI2BB2X1M U174 ( .B0(n231), .B1(n40), .A0N(\register_file[15][3] ), .A1N(
        n40), .Y(n173) );
  OAI2BB2X1M U175 ( .B0(n230), .B1(n40), .A0N(\register_file[15][4] ), .A1N(
        n40), .Y(n174) );
  OAI2BB2X1M U176 ( .B0(n229), .B1(n40), .A0N(\register_file[15][5] ), .A1N(
        n40), .Y(n175) );
  OAI2BB2X1M U177 ( .B0(n228), .B1(n40), .A0N(\register_file[15][6] ), .A1N(
        n40), .Y(n176) );
  OAI2BB2X1M U178 ( .B0(n227), .B1(n40), .A0N(\register_file[15][7] ), .A1N(
        n40), .Y(n177) );
  OAI2BB2X1M U179 ( .B0(n234), .B1(n20), .A0N(REG2[0]), .A1N(n20), .Y(n66) );
  OAI2BB2X1M U180 ( .B0(n227), .B1(n20), .A0N(REG2[7]), .A1N(n20), .Y(n73) );
  OAI2BB2X1M U181 ( .B0(n229), .B1(n22), .A0N(REG3[5]), .A1N(n22), .Y(n79) );
  OAI2BB2X1M U182 ( .B0(n15), .B1(n234), .A0N(REG0[0]), .A1N(n15), .Y(n50) );
  OAI2BB2X1M U183 ( .B0(n15), .B1(n233), .A0N(REG0[1]), .A1N(n15), .Y(n51) );
  OAI2BB2X1M U184 ( .B0(n15), .B1(n232), .A0N(REG0[2]), .A1N(n15), .Y(n52) );
  OAI2BB2X1M U185 ( .B0(n15), .B1(n231), .A0N(REG0[3]), .A1N(n15), .Y(n53) );
  OAI2BB2X1M U186 ( .B0(n15), .B1(n230), .A0N(REG0[4]), .A1N(n15), .Y(n54) );
  AO22X1M U187 ( .A0(N43), .A1(n225), .B0(RdData[0]), .B1(n14), .Y(n42) );
  MX4X1M U188 ( .A(n7), .B(n5), .C(n6), .D(n4), .S0(N14), .S1(N13), .Y(N43) );
  MX4X1M U189 ( .A(\register_file[8][0] ), .B(\register_file[9][0] ), .C(
        \register_file[10][0] ), .D(\register_file[11][0] ), .S0(N11), .S1(
        n205), .Y(n5) );
  MX4X1M U190 ( .A(\register_file[4][0] ), .B(\register_file[5][0] ), .C(
        \register_file[6][0] ), .D(\register_file[7][0] ), .S0(N11), .S1(N12), 
        .Y(n6) );
  AO22X1M U191 ( .A0(N42), .A1(n225), .B0(RdData[1]), .B1(n14), .Y(n43) );
  MX4X1M U192 ( .A(n11), .B(n9), .C(n10), .D(n8), .S0(N14), .S1(N13), .Y(N42)
         );
  MX4XLM U193 ( .A(REG0[1]), .B(REG1[1]), .C(REG2[1]), .D(REG3[1]), .S0(n202), 
        .S1(n205), .Y(n11) );
  MX4X1M U194 ( .A(\register_file[8][1] ), .B(\register_file[9][1] ), .C(
        \register_file[10][1] ), .D(\register_file[11][1] ), .S0(N11), .S1(N12), .Y(n9) );
  AO22X1M U195 ( .A0(N41), .A1(n225), .B0(RdData[2]), .B1(n14), .Y(n44) );
  MX4X1M U196 ( .A(n179), .B(n18), .C(n178), .D(n12), .S0(N14), .S1(N13), .Y(
        N41) );
  MX4XLM U197 ( .A(REG0[2]), .B(REG1[2]), .C(REG2[2]), .D(REG3[2]), .S0(n202), 
        .S1(N12), .Y(n179) );
  MX4X1M U198 ( .A(\register_file[8][2] ), .B(\register_file[9][2] ), .C(
        \register_file[10][2] ), .D(\register_file[11][2] ), .S0(n202), .S1(
        N12), .Y(n18) );
  AO22X1M U199 ( .A0(N40), .A1(n225), .B0(RdData[3]), .B1(n14), .Y(n45) );
  MX4X1M U200 ( .A(n183), .B(n181), .C(n182), .D(n180), .S0(N14), .S1(N13), 
        .Y(N40) );
  MX4XLM U201 ( .A(REG0[3]), .B(REG1[3]), .C(REG2[3]), .D(REG3[3]), .S0(n202), 
        .S1(N12), .Y(n183) );
  MX4X1M U202 ( .A(\register_file[8][3] ), .B(\register_file[9][3] ), .C(
        \register_file[10][3] ), .D(\register_file[11][3] ), .S0(n202), .S1(
        N12), .Y(n181) );
  AO22X1M U203 ( .A0(N39), .A1(n225), .B0(RdData[4]), .B1(n14), .Y(n46) );
  MX4X1M U204 ( .A(n187), .B(n185), .C(n186), .D(n184), .S0(N14), .S1(N13), 
        .Y(N39) );
  MX4XLM U205 ( .A(REG0[4]), .B(REG1[4]), .C(REG2[4]), .D(REG3[4]), .S0(n203), 
        .S1(N12), .Y(n187) );
  MX4X1M U206 ( .A(\register_file[8][4] ), .B(\register_file[9][4] ), .C(
        \register_file[10][4] ), .D(\register_file[11][4] ), .S0(n202), .S1(
        N12), .Y(n185) );
  AO22X1M U207 ( .A0(N38), .A1(n225), .B0(RdData[5]), .B1(n14), .Y(n47) );
  MX4X1M U208 ( .A(n191), .B(n189), .C(n190), .D(n188), .S0(N14), .S1(N13), 
        .Y(N38) );
  MX4XLM U209 ( .A(REG0[5]), .B(REG1[5]), .C(REG2[5]), .D(REG3[5]), .S0(n203), 
        .S1(n205), .Y(n191) );
  MX4X1M U210 ( .A(\register_file[8][5] ), .B(\register_file[9][5] ), .C(
        \register_file[10][5] ), .D(\register_file[11][5] ), .S0(n203), .S1(
        n205), .Y(n189) );
  AO22X1M U211 ( .A0(N37), .A1(n225), .B0(RdData[6]), .B1(n14), .Y(n48) );
  MX4X1M U212 ( .A(n195), .B(n193), .C(n194), .D(n192), .S0(N14), .S1(N13), 
        .Y(N37) );
  MX4X1M U213 ( .A(\register_file[8][6] ), .B(\register_file[9][6] ), .C(
        \register_file[10][6] ), .D(\register_file[11][6] ), .S0(n203), .S1(
        n205), .Y(n193) );
  MX4X1M U214 ( .A(\register_file[4][6] ), .B(\register_file[5][6] ), .C(
        \register_file[6][6] ), .D(\register_file[7][6] ), .S0(n203), .S1(n205), .Y(n194) );
  AO22X1M U215 ( .A0(N36), .A1(n225), .B0(RdData[7]), .B1(n14), .Y(n49) );
  MX4X1M U216 ( .A(n199), .B(n197), .C(n198), .D(n196), .S0(N14), .S1(N13), 
        .Y(N36) );
  MX4X1M U217 ( .A(\register_file[8][7] ), .B(\register_file[9][7] ), .C(
        \register_file[10][7] ), .D(\register_file[11][7] ), .S0(n203), .S1(
        n205), .Y(n197) );
  MX4X1M U218 ( .A(\register_file[4][7] ), .B(\register_file[5][7] ), .C(
        \register_file[6][7] ), .D(\register_file[7][7] ), .S0(n203), .S1(n205), .Y(n198) );
  MX4X1M U219 ( .A(\register_file[4][1] ), .B(\register_file[5][1] ), .C(
        \register_file[6][1] ), .D(\register_file[7][1] ), .S0(n202), .S1(n205), .Y(n10) );
  MX4X1M U220 ( .A(\register_file[4][2] ), .B(\register_file[5][2] ), .C(
        \register_file[6][2] ), .D(\register_file[7][2] ), .S0(n202), .S1(N12), 
        .Y(n178) );
  MX4X1M U221 ( .A(\register_file[4][3] ), .B(\register_file[5][3] ), .C(
        \register_file[6][3] ), .D(\register_file[7][3] ), .S0(n202), .S1(N12), 
        .Y(n182) );
  MX4X1M U222 ( .A(\register_file[4][4] ), .B(\register_file[5][4] ), .C(
        \register_file[6][4] ), .D(\register_file[7][4] ), .S0(n202), .S1(N12), 
        .Y(n186) );
  MX4X1M U223 ( .A(\register_file[4][5] ), .B(\register_file[5][5] ), .C(
        \register_file[6][5] ), .D(\register_file[7][5] ), .S0(n203), .S1(n205), .Y(n190) );
  MX4X1M U224 ( .A(\register_file[12][0] ), .B(\register_file[13][0] ), .C(
        \register_file[14][0] ), .D(\register_file[15][0] ), .S0(n202), .S1(
        n205), .Y(n4) );
  MX4X1M U225 ( .A(\register_file[12][1] ), .B(\register_file[13][1] ), .C(
        \register_file[14][1] ), .D(\register_file[15][1] ), .S0(N11), .S1(
        n205), .Y(n8) );
  MX4X1M U226 ( .A(\register_file[12][2] ), .B(\register_file[13][2] ), .C(
        \register_file[14][2] ), .D(\register_file[15][2] ), .S0(n202), .S1(
        n205), .Y(n12) );
  MX4X1M U227 ( .A(\register_file[12][3] ), .B(\register_file[13][3] ), .C(
        \register_file[14][3] ), .D(\register_file[15][3] ), .S0(n202), .S1(
        N12), .Y(n180) );
  MX4X1M U228 ( .A(\register_file[12][4] ), .B(\register_file[13][4] ), .C(
        \register_file[14][4] ), .D(\register_file[15][4] ), .S0(n202), .S1(
        N12), .Y(n184) );
  MX4X1M U229 ( .A(\register_file[12][5] ), .B(\register_file[13][5] ), .C(
        \register_file[14][5] ), .D(\register_file[15][5] ), .S0(n203), .S1(
        n205), .Y(n188) );
  MX4X1M U230 ( .A(\register_file[12][6] ), .B(\register_file[13][6] ), .C(
        \register_file[14][6] ), .D(\register_file[15][6] ), .S0(n203), .S1(
        n205), .Y(n192) );
  MX4X1M U231 ( .A(\register_file[12][7] ), .B(\register_file[13][7] ), .C(
        \register_file[14][7] ), .D(\register_file[15][7] ), .S0(n203), .S1(
        n205), .Y(n196) );
  MX2XLM U232 ( .A(REG1[5]), .B(WrData[5]), .S0(n1), .Y(n63) );
  MX2XLM U233 ( .A(REG1[1]), .B(WrData[1]), .S0(n1), .Y(n59) );
  MX2XLM U234 ( .A(REG1[3]), .B(WrData[3]), .S0(n1), .Y(n61) );
  MX2XLM U235 ( .A(REG1[2]), .B(WrData[2]), .S0(n1), .Y(n60) );
  MX2XLM U236 ( .A(REG1[4]), .B(WrData[4]), .S0(n1), .Y(n62) );
  AO21XLM U237 ( .A0(RdData_Valid), .A1(n13), .B0(n225), .Y(n41) );
  MX4XLM U238 ( .A(REG0[0]), .B(REG1[0]), .C(REG2[0]), .D(REG3[0]), .S0(n203), 
        .S1(n205), .Y(n7) );
  MX4XLM U239 ( .A(REG0[7]), .B(REG1[7]), .C(REG2[7]), .D(REG3[7]), .S0(n203), 
        .S1(n205), .Y(n199) );
  MX4XLM U240 ( .A(REG0[6]), .B(n3), .C(REG2[6]), .D(REG3[6]), .S0(n203), .S1(
        n205), .Y(n195) );
  MX2XLM U241 ( .A(REG1[0]), .B(WrData[0]), .S0(n1), .Y(n58) );
  MX2XLM U242 ( .A(REG1[7]), .B(WrData[7]), .S0(n1), .Y(n65) );
  MX2XLM U243 ( .A(n3), .B(WrData[6]), .S0(n1), .Y(n64) );
  MX2XLM U244 ( .A(REG0[7]), .B(WrData[7]), .S0(n222), .Y(n57) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_sub_0 ( A, B, CI, DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9;
  wire   [9:0] carry;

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
  ADDFX2M U2_7 ( .A(A[7]), .B(n2), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  INVX2M U1 ( .A(B[6]), .Y(n3) );
  INVXLM U2 ( .A(B[2]), .Y(n7) );
  INVXLM U3 ( .A(B[3]), .Y(n6) );
  INVXLM U4 ( .A(B[5]), .Y(n4) );
  INVXLM U5 ( .A(B[1]), .Y(n8) );
  NAND2X2M U6 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U7 ( .A(A[0]), .Y(n1) );
  XNOR2X2M U8 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U9 ( .A(B[4]), .Y(n5) );
  INVXLM U10 ( .A(B[7]), .Y(n2) );
  INVXLM U11 ( .A(B[0]), .Y(n9) );
  CLKINVX1M U12 ( .A(carry[8]), .Y(DIFF[8]) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_add_0 ( A, B, CI, SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;

  wire   [8:1] carry;

  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(carry[1]), .CO(carry[2]), .S(SUM[1])
         );
  ADDFX2M U1_0 ( .A(A[0]), .B(B[0]), .CI(1'b0), .CO(carry[1]), .S(SUM[0]) );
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
  XNOR2X2M U5 ( .A(B[13]), .B(n1), .Y(SUM[13]) );
  XNOR2X2M U6 ( .A(A[7]), .B(n8), .Y(SUM[7]) );
  INVX2M U7 ( .A(B[7]), .Y(n8) );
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

  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_add_1 FS_1 ( .A({1'b0, \A1[12] , \A1[11] , 
        \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \SUMB[7][0] , \A1[4] , 
        \A1[3] , \A1[2] , \A1[1] , \A1[0] }), .B({n10, n16, n15, n13, n14, n12, 
        n11, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(
        PRODUCT[15:2]) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n6), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n9), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .CI(\SUMB[5][2] ), .CO(
        \CARRYB[6][1] ), .S(\SUMB[6][1] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S2_5_3 ( .A(\ab[5][3] ), .B(\CARRYB[4][3] ), .CI(\SUMB[4][4] ), .CO(
        \CARRYB[5][3] ), .S(\SUMB[5][3] ) );
  ADDFX2M S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .CI(\SUMB[4][3] ), .CO(
        \CARRYB[5][2] ), .S(\SUMB[5][2] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_4_4 ( .A(\ab[4][4] ), .B(\CARRYB[3][4] ), .CI(\SUMB[3][5] ), .CO(
        \CARRYB[4][4] ), .S(\SUMB[4][4] ) );
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n5), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S2_3_5 ( .A(\ab[3][5] ), .B(\CARRYB[2][5] ), .CI(\SUMB[2][6] ), .CO(
        \CARRYB[3][5] ), .S(\SUMB[3][5] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n7), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n4), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n3), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n8), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  AND2X2M U2 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(n10) );
  INVX2M U10 ( .A(B[6]), .Y(n26) );
  CLKXOR2X2M U11 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  CLKXOR2X2M U12 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U13 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  CLKXOR2X2M U14 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U15 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  INVX2M U16 ( .A(\ab[0][7] ), .Y(n24) );
  INVX2M U17 ( .A(\ab[0][4] ), .Y(n21) );
  INVX2M U18 ( .A(\ab[0][5] ), .Y(n22) );
  INVX2M U19 ( .A(\ab[0][6] ), .Y(n23) );
  INVX2M U20 ( .A(\ab[0][3] ), .Y(n20) );
  AND2X2M U21 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n11) );
  AND2X2M U22 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n12) );
  AND2X2M U23 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n13) );
  AND2X2M U24 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n14) );
  CLKXOR2X2M U25 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  INVX2M U26 ( .A(\ab[0][2] ), .Y(n19) );
  AND2X2M U27 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  AND2X2M U28 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  XNOR2X2M U29 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U30 ( .A(\SUMB[7][1] ), .Y(n17) );
  XNOR2X2M U31 ( .A(\ab[1][3] ), .B(n21), .Y(\SUMB[1][3] ) );
  XNOR2X2M U32 ( .A(\ab[1][5] ), .B(n23), .Y(\SUMB[1][5] ) );
  XNOR2X2M U33 ( .A(\ab[1][4] ), .B(n22), .Y(\SUMB[1][4] ) );
  XNOR2X2M U34 ( .A(\ab[1][2] ), .B(n20), .Y(\SUMB[1][2] ) );
  XNOR2X2M U35 ( .A(\ab[1][6] ), .B(n24), .Y(\SUMB[1][6] ) );
  INVX2M U36 ( .A(A[1]), .Y(n39) );
  INVX2M U37 ( .A(A[2]), .Y(n38) );
  XNOR2X2M U38 ( .A(\ab[1][1] ), .B(n19), .Y(\SUMB[1][1] ) );
  INVX2M U39 ( .A(A[3]), .Y(n37) );
  INVX2M U40 ( .A(A[4]), .Y(n36) );
  INVX2M U41 ( .A(A[5]), .Y(n35) );
  XNOR2X2M U42 ( .A(\ab[1][0] ), .B(n18), .Y(PRODUCT[1]) );
  INVX2M U43 ( .A(\ab[0][1] ), .Y(n18) );
  INVX2M U44 ( .A(A[6]), .Y(n34) );
  INVXLM U45 ( .A(B[2]), .Y(n30) );
  INVXLM U46 ( .A(B[5]), .Y(n27) );
  INVXLM U47 ( .A(B[3]), .Y(n29) );
  INVX2M U48 ( .A(A[0]), .Y(n40) );
  INVXLM U49 ( .A(B[1]), .Y(n31) );
  INVXLM U50 ( .A(A[7]), .Y(n33) );
  INVX2M U51 ( .A(B[4]), .Y(n28) );
  INVXLM U52 ( .A(B[7]), .Y(n25) );
  INVXLM U53 ( .A(B[0]), .Y(n32) );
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
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8_DW_div_uns_1 ( a, b, quotient, remainder, 
        divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   n83, \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] , \u_div/SumTmp[1][3] ,
         \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] , \u_div/SumTmp[1][6] ,
         \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] , \u_div/SumTmp[2][2] ,
         \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] , \u_div/SumTmp[2][5] ,
         \u_div/SumTmp[3][0] , \u_div/SumTmp[3][1] , \u_div/SumTmp[3][2] ,
         \u_div/SumTmp[3][3] , \u_div/SumTmp[3][4] , \u_div/SumTmp[4][1] ,
         \u_div/SumTmp[4][2] , \u_div/SumTmp[4][3] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[6][0] , \u_div/SumTmp[6][1] ,
         \u_div/CryTmp[0][1] , \u_div/CryTmp[0][2] , \u_div/CryTmp[0][3] ,
         \u_div/CryTmp[0][4] , \u_div/CryTmp[0][5] , \u_div/CryTmp[0][6] ,
         \u_div/CryTmp[0][7] , \u_div/CryTmp[1][1] , \u_div/CryTmp[1][2] ,
         \u_div/CryTmp[1][3] , \u_div/CryTmp[1][4] , \u_div/CryTmp[1][5] ,
         \u_div/CryTmp[1][6] , \u_div/CryTmp[1][7] , \u_div/CryTmp[2][1] ,
         \u_div/CryTmp[2][2] , \u_div/CryTmp[2][3] , \u_div/CryTmp[2][4] ,
         \u_div/CryTmp[2][5] , \u_div/CryTmp[2][6] , \u_div/CryTmp[3][1] ,
         \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] , \u_div/CryTmp[3][4] ,
         \u_div/CryTmp[3][5] , \u_div/CryTmp[4][1] , \u_div/CryTmp[4][2] ,
         \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] , \u_div/CryTmp[5][1] ,
         \u_div/CryTmp[5][2] , \u_div/CryTmp[5][3] , \u_div/CryTmp[6][1] ,
         \u_div/CryTmp[6][2] , \u_div/CryTmp[7][1] , \u_div/PartRem[1][1] ,
         \u_div/PartRem[1][2] , \u_div/PartRem[1][3] , \u_div/PartRem[1][4] ,
         \u_div/PartRem[1][5] , \u_div/PartRem[1][6] , \u_div/PartRem[1][7] ,
         \u_div/PartRem[2][1] , \u_div/PartRem[2][2] , \u_div/PartRem[2][3] ,
         \u_div/PartRem[2][4] , \u_div/PartRem[2][5] , \u_div/PartRem[2][6] ,
         \u_div/PartRem[4][1] , \u_div/PartRem[5][1] , \u_div/PartRem[6][1] ,
         n1, n2, n3, n4, n5, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n40, n41, n42, n43, n44, n45,
         n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73,
         n74, n75, n76, n77, n78, n79, n80, n81, n82;
  wire   [7:0] \u_div/BInv ;

  ADDFHX8M \u_div/u_fa_PartRem_0_5_2  ( .A(n21), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), 
        .S(\u_div/SumTmp[1][5] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), 
        .S(\u_div/SumTmp[1][6] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_4_3  ( .A(n22), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/BInv [1]), .B(
        \u_div/PartRem[2][1] ), .CI(\u_div/CryTmp[1][1] ), .CO(
        \u_div/CryTmp[1][2] ), .S(\u_div/SumTmp[1][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/CryTmp[0][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/PartRem[1][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_3_4  ( .A(n1), .B(\u_div/BInv [4]), .CI(
        \u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_6_1  ( .A(n34), .B(\u_div/BInv [1]), .CI(
        \u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), 
        .S(\u_div/SumTmp[1][4] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), 
        .S(\u_div/SumTmp[1][2] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), 
        .S(\u_div/SumTmp[1][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_4_2  ( .A(n27), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_3_3  ( .A(n30), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n41), 
        .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFHX2M \u_div/u_fa_PartRem_0_2_5  ( .A(n18), .B(\u_div/BInv [5]), .CI(
        \u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), 
        .S(\u_div/SumTmp[4][1] ) );
  ADDFHX8M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/CryTmp[5][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/PartRem[6][1] ), .CO(\u_div/CryTmp[5][2] ), .S(\u_div/SumTmp[5][1] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_2_4  ( .A(n20), .B(\u_div/BInv [4]), .CI(
        \u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_2_3  ( .A(n19), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_1  ( .A(n42), .B(\u_div/BInv [1]), .CI(
        \u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_2_2  ( .A(n26), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_6_0  ( .A(a[6]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[6][1] ), .S(\u_div/SumTmp[6][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_0  ( .A(a[3]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[3][1] ), .S(\u_div/SumTmp[3][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_0  ( .A(a[2]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[2][1] ), .S(\u_div/SumTmp[2][0] ) );
  NAND2X2M U1 ( .A(\u_div/CryTmp[3][5] ), .B(n80), .Y(n79) );
  CLKNAND2X4M U2 ( .A(n10), .B(n2), .Y(\u_div/CryTmp[3][3] ) );
  INVX6M U3 ( .A(\u_div/CryTmp[5][3] ), .Y(n58) );
  MX2X4M U4 ( .A(n27), .B(\u_div/SumTmp[4][2] ), .S0(quotient[4]), .Y(n30) );
  MXI2X6M U5 ( .A(n28), .B(n29), .S0(quotient[5]), .Y(n27) );
  MXI2X3M U6 ( .A(n4), .B(n60), .S0(n15), .Y(\u_div/PartRem[4][1] ) );
  INVX6M U7 ( .A(n57), .Y(n72) );
  NAND2X8M U8 ( .A(n75), .B(\u_div/BInv [3]), .Y(n57) );
  CLKINVX8M U9 ( .A(n61), .Y(n75) );
  NAND3X4M U10 ( .A(n9), .B(n8), .C(n7), .Y(\u_div/CryTmp[3][2] ) );
  NAND2BX12M U11 ( .AN(b[6]), .B(n41), .Y(n67) );
  CLKNAND2X8M U12 ( .A(n77), .B(n78), .Y(n61) );
  INVX5M U13 ( .A(n73), .Y(quotient[6]) );
  NAND2X6M U14 ( .A(\u_div/CryTmp[6][2] ), .B(n33), .Y(n73) );
  NAND2X4M U15 ( .A(\u_div/CryTmp[3][2] ), .B(\u_div/BInv [2]), .Y(n12) );
  NAND2X4M U16 ( .A(n25), .B(\u_div/BInv [2]), .Y(n11) );
  INVX6M U17 ( .A(b[2]), .Y(\u_div/BInv [2]) );
  INVX6M U18 ( .A(b[3]), .Y(\u_div/BInv [3]) );
  INVX8M U19 ( .A(n67), .Y(n78) );
  INVX2M U20 ( .A(n79), .Y(quotient[3]) );
  BUFX4M U21 ( .A(n31), .Y(n1) );
  INVX3M U22 ( .A(\u_div/CryTmp[3][5] ), .Y(n40) );
  AND2X4M U23 ( .A(n12), .B(n11), .Y(n2) );
  MXI2X6M U24 ( .A(n5), .B(n36), .S0(n43), .Y(\u_div/PartRem[1][1] ) );
  INVX8M U25 ( .A(b[7]), .Y(n41) );
  INVX4M U26 ( .A(n70), .Y(quotient[7]) );
  MX2X1M U27 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(n26) );
  NAND2X2M U28 ( .A(b[0]), .B(n37), .Y(\u_div/CryTmp[7][1] ) );
  INVX5M U29 ( .A(n49), .Y(\u_div/PartRem[2][1] ) );
  INVX5M U30 ( .A(n82), .Y(quotient[1]) );
  CLKINVX3M U31 ( .A(\u_div/CryTmp[2][6] ), .Y(n68) );
  MXI2X4M U32 ( .A(n38), .B(n13), .S0(quotient[4]), .Y(n25) );
  MXI2X6M U33 ( .A(n16), .B(n17), .S0(n32), .Y(n42) );
  OR2X6M U34 ( .A(n40), .B(n64), .Y(n32) );
  INVX6M U35 ( .A(b[1]), .Y(\u_div/BInv [1]) );
  INVX2M U36 ( .A(\u_div/SumTmp[4][1] ), .Y(n13) );
  NOR2X4M U37 ( .A(b[5]), .B(b[4]), .Y(n77) );
  INVX2M U38 ( .A(a[7]), .Y(n37) );
  INVX2M U39 ( .A(n76), .Y(quotient[4]) );
  INVX2M U40 ( .A(\u_div/CryTmp[4][4] ), .Y(n62) );
  INVX2M U41 ( .A(n44), .Y(\u_div/PartRem[2][6] ) );
  MX2XLM U42 ( .A(n22), .B(\u_div/SumTmp[4][3] ), .S0(quotient[4]), .Y(n31) );
  DLY1X1M U43 ( .A(n83), .Y(quotient[2]) );
  NAND2XLM U44 ( .A(n25), .B(\u_div/CryTmp[3][2] ), .Y(n10) );
  INVX2M U45 ( .A(b[0]), .Y(\u_div/BInv [0]) );
  CLKXOR2X2M U46 ( .A(\u_div/BInv [0]), .B(a[5]), .Y(n3) );
  CLKXOR2X2M U47 ( .A(\u_div/BInv [0]), .B(a[4]), .Y(n4) );
  CLKXOR2X2M U48 ( .A(\u_div/BInv [0]), .B(a[1]), .Y(n5) );
  INVX2M U49 ( .A(n81), .Y(n83) );
  INVX2M U50 ( .A(n47), .Y(\u_div/PartRem[2][3] ) );
  MXI2X4M U51 ( .A(n42), .B(\u_div/SumTmp[2][1] ), .S0(n83), .Y(n48) );
  NAND2X2M U52 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/BInv [1]), .Y(n8) );
  XOR3XLM U53 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/CryTmp[3][1] ), .C(
        \u_div/BInv [1]), .Y(\u_div/SumTmp[3][1] ) );
  NAND2X2M U54 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/CryTmp[3][1] ), .Y(n7)
         );
  NAND2XLM U55 ( .A(\u_div/CryTmp[3][1] ), .B(\u_div/BInv [1]), .Y(n9) );
  XOR3XLM U56 ( .A(n25), .B(\u_div/CryTmp[3][2] ), .C(\u_div/BInv [2]), .Y(
        \u_div/SumTmp[3][2] ) );
  NAND2BX1M U57 ( .AN(n61), .B(\u_div/CryTmp[4][4] ), .Y(n15) );
  NAND2X4M U58 ( .A(n71), .B(n72), .Y(n70) );
  INVX3M U59 ( .A(n74), .Y(quotient[5]) );
  MXI2X6M U60 ( .A(n55), .B(n3), .S0(n56), .Y(\u_div/PartRem[5][1] ) );
  MX2X4M U61 ( .A(a[7]), .B(n14), .S0(quotient[7]), .Y(n34) );
  MX2X6M U62 ( .A(\u_div/SumTmp[6][1] ), .B(n34), .S0(n73), .Y(n21) );
  INVX3M U63 ( .A(n48), .Y(\u_div/PartRem[2][2] ) );
  MX2XLM U64 ( .A(n1), .B(\u_div/SumTmp[3][4] ), .S0(quotient[3]), .Y(n18) );
  MX2XLM U65 ( .A(n30), .B(\u_div/SumTmp[3][3] ), .S0(quotient[3]), .Y(n20) );
  INVXLM U66 ( .A(n21), .Y(n23) );
  NAND2BX4M U67 ( .AN(b[7]), .B(\u_div/CryTmp[1][7] ), .Y(n82) );
  NOR2X4M U68 ( .A(n58), .B(n57), .Y(n56) );
  MXI2X4M U69 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(n66), .Y(n49) );
  NOR2X2M U70 ( .A(n68), .B(n67), .Y(n66) );
  MXI2X6M U71 ( .A(n52), .B(n53), .S0(quotient[6]), .Y(\u_div/PartRem[6][1] )
         );
  INVXLM U72 ( .A(a[6]), .Y(n52) );
  CLKINVX4M U73 ( .A(\u_div/SumTmp[6][0] ), .Y(n53) );
  INVXLM U74 ( .A(\u_div/PartRem[6][1] ), .Y(n28) );
  INVX3M U75 ( .A(\u_div/SumTmp[5][1] ), .Y(n29) );
  XNOR2XLM U76 ( .A(\u_div/BInv [0]), .B(a[7]), .Y(n14) );
  INVX2M U77 ( .A(a[3]), .Y(n17) );
  INVX2M U78 ( .A(\u_div/SumTmp[3][0] ), .Y(n16) );
  NAND2BXLM U79 ( .AN(n68), .B(n78), .Y(n81) );
  MXI2X1M U80 ( .A(n23), .B(n24), .S0(quotient[5]), .Y(n22) );
  INVX3M U81 ( .A(\u_div/SumTmp[5][2] ), .Y(n24) );
  NAND2BXLM U82 ( .AN(n62), .B(n75), .Y(n76) );
  MX2XLM U83 ( .A(n25), .B(\u_div/SumTmp[3][2] ), .S0(quotient[3]), .Y(n19) );
  INVX2M U84 ( .A(n64), .Y(n80) );
  INVX1M U85 ( .A(n46), .Y(\u_div/PartRem[2][4] ) );
  OR2X1M U86 ( .A(\u_div/BInv [0]), .B(a[5]), .Y(\u_div/CryTmp[5][1] ) );
  OR2X1M U87 ( .A(\u_div/BInv [0]), .B(a[4]), .Y(\u_div/CryTmp[4][1] ) );
  CLKINVX4M U88 ( .A(n45), .Y(\u_div/PartRem[2][5] ) );
  NAND2BX2M U89 ( .AN(n58), .B(n72), .Y(n74) );
  MXI2XLM U90 ( .A(n48), .B(n63), .S0(quotient[1]), .Y(\u_div/PartRem[1][3] )
         );
  INVX2M U91 ( .A(\u_div/SumTmp[1][2] ), .Y(n63) );
  MXI2XLM U92 ( .A(n46), .B(n54), .S0(quotient[1]), .Y(\u_div/PartRem[1][5] )
         );
  INVX2M U93 ( .A(\u_div/SumTmp[1][4] ), .Y(n54) );
  MXI2XLM U94 ( .A(n44), .B(n50), .S0(quotient[1]), .Y(\u_div/PartRem[1][7] )
         );
  INVX2M U95 ( .A(\u_div/SumTmp[1][6] ), .Y(n50) );
  MXI2XLM U96 ( .A(n26), .B(\u_div/SumTmp[2][2] ), .S0(n83), .Y(n47) );
  MXI2XLM U97 ( .A(n19), .B(\u_div/SumTmp[2][3] ), .S0(n83), .Y(n46) );
  MXI2XLM U98 ( .A(n18), .B(\u_div/SumTmp[2][5] ), .S0(quotient[2]), .Y(n44)
         );
  MXI2XLM U99 ( .A(n20), .B(\u_div/SumTmp[2][4] ), .S0(quotient[2]), .Y(n45)
         );
  INVX2M U100 ( .A(a[5]), .Y(n55) );
  INVX2M U101 ( .A(a[4]), .Y(n60) );
  CLKINVX8M U102 ( .A(n69), .Y(n43) );
  AND2X1M U103 ( .A(n72), .B(\u_div/BInv [2]), .Y(n33) );
  MXI2XLM U104 ( .A(n45), .B(n51), .S0(quotient[1]), .Y(\u_div/PartRem[1][6] )
         );
  INVX2M U105 ( .A(\u_div/SumTmp[1][5] ), .Y(n51) );
  MXI2XLM U106 ( .A(n47), .B(n59), .S0(quotient[1]), .Y(\u_div/PartRem[1][4] )
         );
  INVX2M U107 ( .A(\u_div/SumTmp[1][3] ), .Y(n59) );
  INVX2M U108 ( .A(\u_div/SumTmp[1][1] ), .Y(n65) );
  NAND2X2M U109 ( .A(n35), .B(n36), .Y(\u_div/CryTmp[1][1] ) );
  INVX2M U110 ( .A(a[1]), .Y(n36) );
  NAND2XLM U111 ( .A(n78), .B(\u_div/BInv [5]), .Y(n64) );
  INVXLM U112 ( .A(\u_div/BInv [0]), .Y(n35) );
  CLKINVX1M U113 ( .A(b[5]), .Y(\u_div/BInv [5]) );
  OR2X1M U114 ( .A(\u_div/BInv [0]), .B(a[0]), .Y(\u_div/CryTmp[0][1] ) );
  INVX2M U115 ( .A(b[4]), .Y(\u_div/BInv [4]) );
  INVXLM U116 ( .A(\u_div/PartRem[5][1] ), .Y(n38) );
  INVX2M U117 ( .A(b[6]), .Y(\u_div/BInv [6]) );
  AND3X6M U118 ( .A(\u_div/CryTmp[7][1] ), .B(\u_div/BInv [2]), .C(
        \u_div/BInv [1]), .Y(n71) );
  MXI2X2M U119 ( .A(n49), .B(n65), .S0(quotient[1]), .Y(\u_div/PartRem[1][2] )
         );
  NOR2BX8M U120 ( .AN(\u_div/CryTmp[1][7] ), .B(b[7]), .Y(n69) );
endmodule


module ALU_FUNC_WIDTH4_DATA_WIDTH8 ( CLK, RST, A, B, ALU_FUN, Enable, ALU_OUT, 
        OUT_VALID );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input CLK, RST, Enable;
  output OUT_VALID;
  wire   N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101,
         N102, N103, N104, N105, N106, N107, N108, N109, N110, N111, N112,
         N113, N114, N115, N116, N117, N118, N119, N120, N121, N122, N123,
         N124, N125, N126, N127, N128, N129, N130, N155, N156, N157, n10, n12,
         n13, n25, n26, n28, n30, n31, n36, n37, n39, n43, n45, n47, n48, n49,
         n53, n55, n61, n62, n63, n64, n71, n72, n79, n80, n87, n88, n95, n96,
         n97, n100, n105, n106, n107, n108, n109, n110, n111, n112, n113, n114,
         n115, n116, n117, n118, n119, n120, n121, n122, n123, n124, n125,
         n126, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n3, n4, n5, n6, n7, n8, n9, n11, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, n23, n24, n27, n29, n32, n33, n34, n35, n38, n40, n41,
         n42, n44, n46, n50, n51, n52, n54, n56, n57, n58, n59, n60, n65, n66,
         n67, n68, n69, n70, n73, n74, n75, n76, n77, n78, n81, n82, n83, n84,
         n85, n86, n89, n90, n91, n92, n93, n94, n98, n99, n101, n102, n103,
         n104, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186;

  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_sub_0 sub_29 ( .A({1'b0, n6, n27, n24, n23, 
        n22, n21, n20, A[0]}), .B({1'b0, n8, n17, B[5:0]}), .CI(1'b0), .DIFF({
        N106, N105, N104, N103, N102, N101, N100, N99, N98}) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW01_add_0 add_28 ( .A({1'b0, n5, n27, n24, n23, 
        n22, n21, n20, A[0]}), .B({1'b0, n8, n17, B[5:0]}), .CI(1'b0), .SUM({
        N97, N96, N95, N94, N93, N92, N91, N90, N89}) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW02_mult_0 mult_30 ( .A({n6, n27, n24, n23, n22, 
        n21, n20, A[0]}), .B({n8, n17, B[5:0]}), .TC(1'b0), .PRODUCT({N122, 
        N121, N120, N119, N118, N117, N116, N115, N114, N113, N112, N111, N110, 
        N109, N108, N107}) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8_DW_div_uns_1 div_31 ( .a({n4, n27, n24, n23, n22, 
        n21, n20, A[0]}), .b({B[7], n19, B[5:0]}), .quotient({N130, N129, N128, 
        N127, N126, N125, N124, N123}) );
  DFFRQX1M \ALU_OUT_reg[0]  ( .D(n122), .CK(CLK), .RN(RST), .Q(ALU_OUT[0]) );
  DFFRQX2M \ALU_OUT_reg[6]  ( .D(n128), .CK(CLK), .RN(RST), .Q(ALU_OUT[6]) );
  DFFRQX2M \ALU_OUT_reg[5]  ( .D(n127), .CK(CLK), .RN(RST), .Q(ALU_OUT[5]) );
  DFFRQX2M \ALU_OUT_reg[4]  ( .D(n126), .CK(CLK), .RN(RST), .Q(ALU_OUT[4]) );
  DFFRQX2M \ALU_OUT_reg[3]  ( .D(n125), .CK(CLK), .RN(RST), .Q(ALU_OUT[3]) );
  DFFRQX2M \ALU_OUT_reg[2]  ( .D(n124), .CK(CLK), .RN(RST), .Q(ALU_OUT[2]) );
  DFFRQX2M \ALU_OUT_reg[7]  ( .D(n129), .CK(CLK), .RN(RST), .Q(ALU_OUT[7]) );
  DFFRQX2M \ALU_OUT_reg[8]  ( .D(n130), .CK(CLK), .RN(RST), .Q(ALU_OUT[8]) );
  DFFRQX2M \ALU_OUT_reg[15]  ( .D(n137), .CK(CLK), .RN(RST), .Q(ALU_OUT[15])
         );
  DFFRQX2M \ALU_OUT_reg[14]  ( .D(n136), .CK(CLK), .RN(RST), .Q(ALU_OUT[14])
         );
  DFFRQX2M \ALU_OUT_reg[13]  ( .D(n135), .CK(CLK), .RN(RST), .Q(ALU_OUT[13])
         );
  DFFRQX2M \ALU_OUT_reg[12]  ( .D(n134), .CK(CLK), .RN(RST), .Q(ALU_OUT[12])
         );
  DFFRQX2M \ALU_OUT_reg[11]  ( .D(n133), .CK(CLK), .RN(RST), .Q(ALU_OUT[11])
         );
  DFFRQX2M \ALU_OUT_reg[10]  ( .D(n132), .CK(CLK), .RN(RST), .Q(ALU_OUT[10])
         );
  DFFRQX2M \ALU_OUT_reg[9]  ( .D(n131), .CK(CLK), .RN(RST), .Q(ALU_OUT[9]) );
  DFFRQX2M OUT_VALID_reg ( .D(n121), .CK(CLK), .RN(RST), .Q(OUT_VALID) );
  DFFRX1M \ALU_OUT_reg[1]  ( .D(n123), .CK(CLK), .RN(RST), .Q(ALU_OUT[1]), 
        .QN(n34) );
  BUFX4M U3 ( .A(A[7]), .Y(n29) );
  BUFX8M U4 ( .A(B[6]), .Y(n19) );
  CLKINVX6M U7 ( .A(n29), .Y(n3) );
  INVX4M U8 ( .A(n3), .Y(n4) );
  INVXLM U9 ( .A(n3), .Y(n5) );
  INVXLM U10 ( .A(n3), .Y(n6) );
  BUFX2M U11 ( .A(A[5]), .Y(n24) );
  OAI2B11X2M U12 ( .A1N(N123), .A0(n99), .B0(n98), .C0(n94), .Y(n122) );
  BUFX2M U13 ( .A(A[6]), .Y(n27) );
  INVXLM U14 ( .A(B[7]), .Y(n7) );
  INVX2M U15 ( .A(n7), .Y(n8) );
  AO22XLM U16 ( .A0(N124), .A1(n78), .B0(n21), .B1(n11), .Y(n42) );
  AOI21XLM U17 ( .A0(n143), .A1(n169), .B0(B[1]), .Y(n144) );
  INVX2M U18 ( .A(Enable), .Y(n142) );
  INVX2M U19 ( .A(n33), .Y(n138) );
  INVX2M U20 ( .A(n25), .Y(n179) );
  INVX2M U21 ( .A(n43), .Y(n38) );
  INVX2M U22 ( .A(n37), .Y(n101) );
  INVX2M U23 ( .A(n105), .Y(n177) );
  INVX2M U24 ( .A(n26), .Y(n103) );
  NAND2X2M U25 ( .A(n13), .B(Enable), .Y(n25) );
  NAND3BX2M U26 ( .AN(n141), .B(n95), .C(n178), .Y(n33) );
  INVX2M U27 ( .A(n28), .Y(n104) );
  AOI211X2M U28 ( .A0(N106), .A1(n61), .B0(n179), .C0(n104), .Y(n112) );
  AND2X2M U29 ( .A(n138), .B(n140), .Y(n61) );
  INVX2M U30 ( .A(n55), .Y(n40) );
  NOR3BX2M U31 ( .AN(n31), .B(n178), .C(n140), .Y(n43) );
  OR2X2M U32 ( .A(n140), .B(n33), .Y(n37) );
  OR2X2M U33 ( .A(n178), .B(n32), .Y(n26) );
  NAND3BX2M U34 ( .AN(n41), .B(N157), .C(n141), .Y(n92) );
  NAND2X2M U35 ( .A(n31), .B(n178), .Y(n105) );
  INVX2M U36 ( .A(n99), .Y(n78) );
  INVX2M U37 ( .A(n45), .Y(n41) );
  NOR3BX2M U38 ( .AN(n95), .B(n178), .C(n140), .Y(n45) );
  INVX2M U39 ( .A(n18), .Y(n178) );
  INVX2M U40 ( .A(n36), .Y(n102) );
  NOR2X2M U41 ( .A(n18), .B(n32), .Y(n9) );
  NOR2X2M U42 ( .A(n141), .B(n41), .Y(n11) );
  AOI222XLM U43 ( .A0(N91), .A1(n9), .B0(n22), .B1(n11), .C0(N125), .C1(n78), 
        .Y(n52) );
  OAI221X1M U44 ( .A0(ALU_FUN[1]), .A1(n140), .B0(n18), .B1(ALU_FUN[2]), .C0(
        ALU_FUN[0]), .Y(n12) );
  AOI222X1M U45 ( .A0(N113), .A1(n62), .B0(n27), .B1(n101), .C0(n170), .C1(
        n104), .Y(n75) );
  AOI222XLM U46 ( .A0(N93), .A1(n9), .B0(n24), .B1(n11), .C0(N127), .C1(n78), 
        .Y(n66) );
  NAND3BX2M U47 ( .AN(n140), .B(n120), .C(n40), .Y(n28) );
  NOR2X2M U48 ( .A(n18), .B(ALU_FUN[0]), .Y(n120) );
  AOI221XLM U49 ( .A0(N99), .A1(n138), .B0(N108), .B1(n177), .C0(n53), .Y(n48)
         );
  NOR4BX1M U50 ( .AN(N156), .B(n141), .C(n178), .D(n55), .Y(n53) );
  AOI21X2M U51 ( .A0(ALU_FUN[1]), .A1(n18), .B0(n12), .Y(n13) );
  NAND2BX2M U52 ( .AN(n142), .B(ALU_FUN[1]), .Y(n55) );
  INVX2M U53 ( .A(ALU_FUN[0]), .Y(n141) );
  NOR2X2M U54 ( .A(n142), .B(ALU_FUN[1]), .Y(n95) );
  INVX2M U55 ( .A(ALU_FUN[2]), .Y(n140) );
  BUFX2M U56 ( .A(ALU_FUN[3]), .Y(n18) );
  INVX2M U57 ( .A(n20), .Y(n169) );
  AOI222X1M U58 ( .A0(N112), .A1(n62), .B0(n24), .B1(n101), .C0(n183), .C1(
        n104), .Y(n69) );
  AOI221XLM U59 ( .A0(n103), .A1(n169), .B0(n102), .B1(n20), .C0(n101), .Y(n49) );
  AOI221XLM U60 ( .A0(n103), .A1(n20), .B0(n179), .B1(n169), .C0(n104), .Y(n47) );
  OAI221X1M U61 ( .A0(n36), .A1(n186), .B0(n21), .B1(n26), .C0(n37), .Y(n63)
         );
  OAI221X1M U62 ( .A0(n36), .A1(n185), .B0(n22), .B1(n26), .C0(n37), .Y(n71)
         );
  OAI221X1M U63 ( .A0(n36), .A1(n184), .B0(n23), .B1(n26), .C0(n37), .Y(n79)
         );
  OAI221X1M U64 ( .A0(n36), .A1(n183), .B0(n24), .B1(n26), .C0(n37), .Y(n87)
         );
  OAI221X1M U65 ( .A0(n21), .A1(n25), .B0(n26), .B1(n186), .C0(n28), .Y(n64)
         );
  OAI221X1M U66 ( .A0(n22), .A1(n25), .B0(n26), .B1(n185), .C0(n28), .Y(n72)
         );
  OAI221X1M U67 ( .A0(n23), .A1(n25), .B0(n26), .B1(n184), .C0(n28), .Y(n80)
         );
  OAI221X1M U68 ( .A0(n24), .A1(n25), .B0(n26), .B1(n183), .C0(n28), .Y(n88)
         );
  OAI221X1M U69 ( .A0(n27), .A1(n25), .B0(n26), .B1(n170), .C0(n28), .Y(n97)
         );
  NAND4BX1M U70 ( .AN(n18), .B(n40), .C(ALU_FUN[0]), .D(n140), .Y(n99) );
  OAI221X1M U71 ( .A0(n36), .A1(n170), .B0(n27), .B1(n26), .C0(n37), .Y(n96)
         );
  INVX2M U72 ( .A(n27), .Y(n170) );
  NAND2X2M U73 ( .A(n108), .B(n95), .Y(n36) );
  OAI32X1M U74 ( .A0(n178), .A1(ALU_FUN[2]), .A2(n141), .B0(n18), .B1(n140), 
        .Y(n108) );
  NOR2X2M U75 ( .A(n55), .B(ALU_FUN[0]), .Y(n31) );
  INVX2M U76 ( .A(n109), .Y(n32) );
  NOR3BX2M U77 ( .AN(n95), .B(ALU_FUN[0]), .C(ALU_FUN[2]), .Y(n109) );
  AO22X1M U78 ( .A0(n27), .A1(n43), .B0(N105), .B1(n61), .Y(n81) );
  AO22X1M U79 ( .A0(n169), .A1(n104), .B0(n20), .B1(n101), .Y(n44) );
  NOR2X2M U80 ( .A(n105), .B(ALU_FUN[2]), .Y(n62) );
  INVX2M U81 ( .A(n22), .Y(n185) );
  INVX2M U82 ( .A(n23), .Y(n184) );
  INVX2M U83 ( .A(n24), .Y(n183) );
  INVX2M U84 ( .A(n21), .Y(n186) );
  AOI221XLM U85 ( .A0(N89), .A1(n9), .B0(ALU_OUT[0]), .B1(n142), .C0(n93), .Y(
        n94) );
  NOR3BX2M U86 ( .AN(n92), .B(n91), .C(n90), .Y(n98) );
  NAND4BX1M U87 ( .AN(n39), .B(n92), .C(n50), .D(n46), .Y(n123) );
  OA22X2M U88 ( .A0(n38), .A1(n35), .B0(Enable), .B1(n34), .Y(n50) );
  OAI222XLM U89 ( .A0(B[1]), .A1(n47), .B0(ALU_FUN[2]), .B1(n48), .C0(n49), 
        .C1(n182), .Y(n39) );
  AOI211X2M U90 ( .A0(N90), .A1(n9), .B0(n44), .C0(n42), .Y(n46) );
  BUFX2M U91 ( .A(A[4]), .Y(n23) );
  BUFX2M U92 ( .A(A[3]), .Y(n22) );
  NAND4BX1M U93 ( .AN(n56), .B(n54), .C(n52), .D(n51), .Y(n124) );
  AOI222X1M U94 ( .A0(N109), .A1(n62), .B0(n21), .B1(n101), .C0(n186), .C1(
        n104), .Y(n51) );
  AO22X1M U95 ( .A0(ALU_OUT[2]), .A1(n142), .B0(n64), .B1(n173), .Y(n56) );
  AOI222XLM U96 ( .A0(n63), .A1(B[2]), .B0(N100), .B1(n61), .C0(n43), .C1(n20), 
        .Y(n54) );
  NAND2X2M U97 ( .A(n117), .B(n112), .Y(n135) );
  AOI22X1M U98 ( .A0(N120), .A1(n177), .B0(ALU_OUT[13]), .B1(n142), .Y(n117)
         );
  NAND2X2M U99 ( .A(n116), .B(n112), .Y(n134) );
  AOI22X1M U100 ( .A0(N119), .A1(n177), .B0(ALU_OUT[12]), .B1(n142), .Y(n116)
         );
  NAND2X2M U101 ( .A(n118), .B(n112), .Y(n136) );
  AOI22X1M U102 ( .A0(N121), .A1(n177), .B0(ALU_OUT[14]), .B1(n142), .Y(n118)
         );
  NAND2X2M U103 ( .A(n119), .B(n112), .Y(n137) );
  AOI22X1M U104 ( .A0(N122), .A1(n177), .B0(ALU_OUT[15]), .B1(n142), .Y(n119)
         );
  NAND4BX1M U105 ( .AN(n60), .B(n59), .C(n58), .D(n57), .Y(n125) );
  AOI222XLM U106 ( .A0(n71), .A1(B[3]), .B0(N101), .B1(n61), .C0(n21), .C1(n43), .Y(n59) );
  AO22X1M U107 ( .A0(ALU_OUT[3]), .A1(n142), .B0(n72), .B1(n175), .Y(n60) );
  AOI222X1M U108 ( .A0(N110), .A1(n62), .B0(n22), .B1(n101), .C0(n185), .C1(
        n104), .Y(n57) );
  BUFX2M U109 ( .A(A[1]), .Y(n20) );
  BUFX2M U110 ( .A(A[2]), .Y(n21) );
  NAND2XLM U111 ( .A(n115), .B(n112), .Y(n133) );
  AOI22X1M U112 ( .A0(N118), .A1(n177), .B0(ALU_OUT[11]), .B1(n142), .Y(n115)
         );
  NAND2XLM U113 ( .A(n114), .B(n112), .Y(n132) );
  AOI22X1M U114 ( .A0(N117), .A1(n177), .B0(ALU_OUT[10]), .B1(n142), .Y(n114)
         );
  NAND2XLM U115 ( .A(n113), .B(n112), .Y(n131) );
  AOI22X1M U116 ( .A0(N116), .A1(n177), .B0(ALU_OUT[9]), .B1(n142), .Y(n113)
         );
  NAND4X2M U117 ( .A(n14), .B(n77), .C(n76), .D(n75), .Y(n128) );
  AOI22X1M U118 ( .A0(ALU_OUT[6]), .A1(n142), .B0(n97), .B1(n176), .Y(n14) );
  OAI2B11X2M U119 ( .A1N(N115), .A0(n105), .B0(n110), .C0(n111), .Y(n130) );
  AOI21BX1M U120 ( .A0(ALU_OUT[8]), .A1(n142), .B0N(n112), .Y(n111) );
  NAND3BX2M U121 ( .AN(n84), .B(n83), .C(n82), .Y(n129) );
  AOI211X2M U122 ( .A0(ALU_OUT[7]), .A1(n142), .B0(n81), .C0(n100), .Y(n82) );
  AO22X1M U123 ( .A0(N114), .A1(n62), .B0(n171), .B1(n104), .Y(n84) );
  NAND4BX1M U124 ( .AN(n68), .B(n67), .C(n66), .D(n65), .Y(n126) );
  AOI222XLM U125 ( .A0(n79), .A1(B[4]), .B0(N102), .B1(n61), .C0(n22), .C1(n43), .Y(n67) );
  AO22X1M U126 ( .A0(ALU_OUT[4]), .A1(n142), .B0(n80), .B1(n181), .Y(n68) );
  AOI222X1M U127 ( .A0(N111), .A1(n62), .B0(n23), .B1(n101), .C0(n184), .C1(
        n104), .Y(n65) );
  INVX2M U128 ( .A(n154), .Y(n174) );
  AO22X1M U129 ( .A0(n20), .A1(n11), .B0(n85), .B1(n140), .Y(n91) );
  OAI2BB1X2M U130 ( .A0N(N98), .A1N(n138), .B0(n30), .Y(n85) );
  AOI32X1M U131 ( .A0(n31), .A1(n18), .A2(N155), .B0(N107), .B1(n177), .Y(n30)
         );
  INVX2M U132 ( .A(n143), .Y(n172) );
  NAND4BX1M U133 ( .AN(n74), .B(n73), .C(n70), .D(n69), .Y(n127) );
  AOI222XLM U134 ( .A0(n87), .A1(B[5]), .B0(N103), .B1(n61), .C0(n23), .C1(n43), .Y(n73) );
  AO22X1M U135 ( .A0(ALU_OUT[5]), .A1(n142), .B0(n88), .B1(n180), .Y(n74) );
  MXI2X1M U136 ( .A(n15), .B(n16), .S0(A[0]), .Y(n90) );
  NOR2X2M U137 ( .A(n104), .B(n86), .Y(n15) );
  NOR2X2M U138 ( .A(n101), .B(n89), .Y(n16) );
  INVXLM U139 ( .A(B[2]), .Y(n173) );
  INVXLM U140 ( .A(B[3]), .Y(n175) );
  OAI2BB2X1M U141 ( .B0(n10), .B1(n142), .A0N(OUT_VALID), .A1N(n142), .Y(n121)
         );
  NOR3X2M U142 ( .A(n12), .B(n13), .C(n140), .Y(n10) );
  INVXLM U143 ( .A(B[4]), .Y(n181) );
  INVXLM U144 ( .A(B[1]), .Y(n182) );
  INVXLM U145 ( .A(B[5]), .Y(n180) );
  INVX2M U146 ( .A(A[0]), .Y(n35) );
  INVXLM U147 ( .A(n5), .Y(n171) );
  MX2XLM U148 ( .A(n104), .B(n101), .S0(B[0]), .Y(n93) );
  MX2XLM U149 ( .A(n179), .B(n103), .S0(B[0]), .Y(n86) );
  MX2XLM U150 ( .A(n103), .B(n102), .S0(B[0]), .Y(n89) );
  NAND2BXLM U151 ( .AN(n23), .B(B[4]), .Y(n147) );
  AOI222XLM U152 ( .A0(N92), .A1(n9), .B0(n23), .B1(n11), .C0(N126), .C1(n78), 
        .Y(n58) );
  AOI222XLM U153 ( .A0(N94), .A1(n9), .B0(n27), .B1(n11), .C0(N128), .C1(n78), 
        .Y(n70) );
  OAI2B2XLM U154 ( .A1N(n8), .A0(n106), .B0(n8), .B1(n107), .Y(n100) );
  INVX2M U155 ( .A(n176), .Y(n17) );
  INVXLM U156 ( .A(B[6]), .Y(n176) );
  NAND2XLM U157 ( .A(n8), .B(n171), .Y(n166) );
  AOI222XLM U158 ( .A0(n96), .A1(n17), .B0(N104), .B1(n61), .C0(n24), .C1(n43), 
        .Y(n77) );
  AOI32XLM U159 ( .A0(n149), .A1(n159), .A2(n162), .B0(n17), .B1(n170), .Y(
        n150) );
  XNOR2XLM U160 ( .A(n27), .B(n17), .Y(n162) );
  INVXLM U161 ( .A(B[0]), .Y(n139) );
  AOI32XLM U162 ( .A0(n31), .A1(ALU_FUN[2]), .A2(n6), .B0(N97), .B1(n9), .Y(
        n110) );
  AOI222XLM U163 ( .A0(n5), .A1(n101), .B0(N130), .B1(n78), .C0(N96), .C1(n9), 
        .Y(n83) );
  AOI222XLM U164 ( .A0(N95), .A1(n9), .B0(n6), .B1(n11), .C0(N129), .C1(n78), 
        .Y(n76) );
  AOI221XLM U165 ( .A0(n103), .A1(n171), .B0(n6), .B1(n102), .C0(n101), .Y(
        n106) );
  AOI221XLM U166 ( .A0(n5), .A1(n103), .B0(n179), .B1(n171), .C0(n104), .Y(
        n107) );
  NOR2XLM U167 ( .A(n171), .B(n8), .Y(n165) );
  NAND2BX1M U168 ( .AN(B[4]), .B(n23), .Y(n158) );
  CLKNAND2X2M U169 ( .A(n158), .B(n147), .Y(n160) );
  NOR2X1M U170 ( .A(n175), .B(n22), .Y(n155) );
  NOR2X1M U171 ( .A(n173), .B(n21), .Y(n146) );
  NOR2X1M U172 ( .A(n139), .B(A[0]), .Y(n143) );
  CLKNAND2X2M U173 ( .A(n21), .B(n173), .Y(n157) );
  NAND2BX1M U174 ( .AN(n146), .B(n157), .Y(n152) );
  AOI211X1M U175 ( .A0(n20), .A1(n172), .B0(n152), .C0(n144), .Y(n145) );
  CLKNAND2X2M U176 ( .A(n22), .B(n175), .Y(n156) );
  OAI31X1M U177 ( .A0(n155), .A1(n146), .A2(n145), .B0(n156), .Y(n148) );
  NAND2BX1M U178 ( .AN(n24), .B(B[5]), .Y(n163) );
  OAI211X1M U179 ( .A0(n160), .A1(n148), .B0(n147), .C0(n163), .Y(n149) );
  NAND2BX1M U180 ( .AN(B[5]), .B(n24), .Y(n159) );
  OAI21X1M U181 ( .A0(n165), .A1(n150), .B0(n166), .Y(N157) );
  CLKNAND2X2M U182 ( .A(A[0]), .B(n139), .Y(n153) );
  OA21X1M U183 ( .A0(n153), .A1(n169), .B0(B[1]), .Y(n151) );
  AOI211X1M U184 ( .A0(n153), .A1(n169), .B0(n152), .C0(n151), .Y(n154) );
  AOI31X1M U185 ( .A0(n174), .A1(n157), .A2(n156), .B0(n155), .Y(n161) );
  OAI2B11X1M U186 ( .A1N(n161), .A0(n160), .B0(n159), .C0(n158), .Y(n164) );
  AOI32X1M U187 ( .A0(n164), .A1(n163), .A2(n162), .B0(n27), .B1(n176), .Y(
        n167) );
  AOI2B1X1M U188 ( .A1N(n167), .A0(n166), .B0(n165), .Y(n168) );
  CLKINVX1M U189 ( .A(n168), .Y(N156) );
  NOR2X1M U190 ( .A(N157), .B(N156), .Y(N155) );
endmodule


module CLK_GATE ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;


  TLATNCAX4M U0 ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
endmodule


module FIFO_MEM_CNTRL_FIFO_DEPTH4_DATA_WIDTH8 ( W_CLK, W_RST, W_INC, FULL, 
        W_DATA, w_addr, r_addr, R_DATA );
  input [7:0] W_DATA;
  input [1:0] w_addr;
  input [1:0] r_addr;
  output [7:0] R_DATA;
  input W_CLK, W_RST, W_INC, FULL;
  wire   N6, N7, \MEM[0][7] , \MEM[0][6] , \MEM[0][5] , \MEM[0][4] ,
         \MEM[0][3] , \MEM[0][2] , \MEM[0][1] , \MEM[0][0] , \MEM[1][7] ,
         \MEM[1][6] , \MEM[1][5] , \MEM[1][4] , \MEM[1][3] , \MEM[1][2] ,
         \MEM[1][1] , \MEM[1][0] , \MEM[2][7] , \MEM[2][6] , \MEM[2][5] ,
         \MEM[2][4] , \MEM[2][3] , \MEM[2][2] , \MEM[2][1] , \MEM[2][0] ,
         \MEM[3][7] , \MEM[3][6] , \MEM[3][5] , \MEM[3][4] , \MEM[3][3] ,
         \MEM[3][2] , \MEM[3][1] , \MEM[3][0] , n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n48, n49, n50
;
  assign N6 = r_addr[0];
  assign N7 = r_addr[1];

  DFFRQX2M \MEM_reg[1][7]  ( .D(n39), .CK(W_CLK), .RN(W_RST), .Q(\MEM[1][7] )
         );
  DFFRQX2M \MEM_reg[1][6]  ( .D(n38), .CK(W_CLK), .RN(W_RST), .Q(\MEM[1][6] )
         );
  DFFRQX2M \MEM_reg[1][5]  ( .D(n37), .CK(W_CLK), .RN(W_RST), .Q(\MEM[1][5] )
         );
  DFFRQX2M \MEM_reg[1][4]  ( .D(n36), .CK(W_CLK), .RN(W_RST), .Q(\MEM[1][4] )
         );
  DFFRQX2M \MEM_reg[1][3]  ( .D(n35), .CK(W_CLK), .RN(W_RST), .Q(\MEM[1][3] )
         );
  DFFRQX2M \MEM_reg[1][2]  ( .D(n34), .CK(W_CLK), .RN(n1), .Q(\MEM[1][2] ) );
  DFFRQX2M \MEM_reg[1][1]  ( .D(n33), .CK(W_CLK), .RN(n1), .Q(\MEM[1][1] ) );
  DFFRQX2M \MEM_reg[1][0]  ( .D(n32), .CK(W_CLK), .RN(n1), .Q(\MEM[1][0] ) );
  DFFRQX2M \MEM_reg[3][7]  ( .D(n23), .CK(W_CLK), .RN(n1), .Q(\MEM[3][7] ) );
  DFFRQX2M \MEM_reg[3][6]  ( .D(n22), .CK(W_CLK), .RN(n1), .Q(\MEM[3][6] ) );
  DFFRQX2M \MEM_reg[3][5]  ( .D(n21), .CK(W_CLK), .RN(W_RST), .Q(\MEM[3][5] )
         );
  DFFRQX2M \MEM_reg[3][4]  ( .D(n20), .CK(W_CLK), .RN(W_RST), .Q(\MEM[3][4] )
         );
  DFFRQX2M \MEM_reg[3][3]  ( .D(n19), .CK(W_CLK), .RN(W_RST), .Q(\MEM[3][3] )
         );
  DFFRQX2M \MEM_reg[3][2]  ( .D(n18), .CK(W_CLK), .RN(W_RST), .Q(\MEM[3][2] )
         );
  DFFRQX2M \MEM_reg[3][1]  ( .D(n17), .CK(W_CLK), .RN(W_RST), .Q(\MEM[3][1] )
         );
  DFFRQX2M \MEM_reg[3][0]  ( .D(n16), .CK(W_CLK), .RN(W_RST), .Q(\MEM[3][0] )
         );
  DFFRQX2M \MEM_reg[2][7]  ( .D(n31), .CK(W_CLK), .RN(n1), .Q(\MEM[2][7] ) );
  DFFRQX2M \MEM_reg[2][6]  ( .D(n30), .CK(W_CLK), .RN(n1), .Q(\MEM[2][6] ) );
  DFFRQX2M \MEM_reg[2][5]  ( .D(n29), .CK(W_CLK), .RN(n1), .Q(\MEM[2][5] ) );
  DFFRQX2M \MEM_reg[2][4]  ( .D(n28), .CK(W_CLK), .RN(n1), .Q(\MEM[2][4] ) );
  DFFRQX2M \MEM_reg[2][3]  ( .D(n27), .CK(W_CLK), .RN(n1), .Q(\MEM[2][3] ) );
  DFFRQX2M \MEM_reg[2][2]  ( .D(n26), .CK(W_CLK), .RN(n1), .Q(\MEM[2][2] ) );
  DFFRQX2M \MEM_reg[2][1]  ( .D(n25), .CK(W_CLK), .RN(n1), .Q(\MEM[2][1] ) );
  DFFRQX2M \MEM_reg[2][0]  ( .D(n24), .CK(W_CLK), .RN(n1), .Q(\MEM[2][0] ) );
  DFFRQX2M \MEM_reg[0][7]  ( .D(n47), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][7] )
         );
  DFFRQX2M \MEM_reg[0][6]  ( .D(n46), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][6] )
         );
  DFFRQX2M \MEM_reg[0][5]  ( .D(n45), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][5] )
         );
  DFFRQX2M \MEM_reg[0][4]  ( .D(n44), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][4] )
         );
  DFFRQX2M \MEM_reg[0][3]  ( .D(n43), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][3] )
         );
  DFFRQX2M \MEM_reg[0][2]  ( .D(n42), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][2] )
         );
  DFFRQX2M \MEM_reg[0][1]  ( .D(n41), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][1] )
         );
  DFFRQX2M \MEM_reg[0][0]  ( .D(n40), .CK(W_CLK), .RN(W_RST), .Q(\MEM[0][0] )
         );
  INVX2M U2 ( .A(n2), .Y(n1) );
  BUFX2M U3 ( .A(n3), .Y(n2) );
  NOR2BX2M U4 ( .AN(W_INC), .B(FULL), .Y(n12) );
  INVX2M U5 ( .A(W_RST), .Y(n3) );
  NAND3X2M U6 ( .A(n4), .B(n5), .C(n12), .Y(n15) );
  NAND3X2M U7 ( .A(n12), .B(n4), .C(w_addr[1]), .Y(n13) );
  NAND3X2M U8 ( .A(n12), .B(n5), .C(w_addr[0]), .Y(n14) );
  NAND3X2M U9 ( .A(w_addr[0]), .B(n12), .C(w_addr[1]), .Y(n11) );
  OAI2BB2X1M U10 ( .B0(n11), .B1(n50), .A0N(\MEM[3][0] ), .A1N(n11), .Y(n16)
         );
  OAI2BB2X1M U11 ( .B0(n11), .B1(n49), .A0N(\MEM[3][1] ), .A1N(n11), .Y(n17)
         );
  OAI2BB2X1M U12 ( .B0(n11), .B1(n48), .A0N(\MEM[3][2] ), .A1N(n11), .Y(n18)
         );
  OAI2BB2X1M U13 ( .B0(n11), .B1(n10), .A0N(\MEM[3][3] ), .A1N(n11), .Y(n19)
         );
  OAI2BB2X1M U14 ( .B0(n11), .B1(n9), .A0N(\MEM[3][4] ), .A1N(n11), .Y(n20) );
  OAI2BB2X1M U15 ( .B0(n11), .B1(n8), .A0N(\MEM[3][5] ), .A1N(n11), .Y(n21) );
  OAI2BB2X1M U16 ( .B0(n11), .B1(n7), .A0N(\MEM[3][6] ), .A1N(n11), .Y(n22) );
  OAI2BB2X1M U17 ( .B0(n11), .B1(n6), .A0N(\MEM[3][7] ), .A1N(n11), .Y(n23) );
  OAI2BB2X1M U18 ( .B0(n50), .B1(n13), .A0N(\MEM[2][0] ), .A1N(n13), .Y(n24)
         );
  OAI2BB2X1M U19 ( .B0(n49), .B1(n13), .A0N(\MEM[2][1] ), .A1N(n13), .Y(n25)
         );
  OAI2BB2X1M U20 ( .B0(n48), .B1(n13), .A0N(\MEM[2][2] ), .A1N(n13), .Y(n26)
         );
  OAI2BB2X1M U21 ( .B0(n10), .B1(n13), .A0N(\MEM[2][3] ), .A1N(n13), .Y(n27)
         );
  OAI2BB2X1M U22 ( .B0(n9), .B1(n13), .A0N(\MEM[2][4] ), .A1N(n13), .Y(n28) );
  OAI2BB2X1M U23 ( .B0(n8), .B1(n13), .A0N(\MEM[2][5] ), .A1N(n13), .Y(n29) );
  OAI2BB2X1M U24 ( .B0(n7), .B1(n13), .A0N(\MEM[2][6] ), .A1N(n13), .Y(n30) );
  OAI2BB2X1M U25 ( .B0(n6), .B1(n13), .A0N(\MEM[2][7] ), .A1N(n13), .Y(n31) );
  OAI2BB2X1M U26 ( .B0(n50), .B1(n14), .A0N(\MEM[1][0] ), .A1N(n14), .Y(n32)
         );
  OAI2BB2X1M U27 ( .B0(n49), .B1(n14), .A0N(\MEM[1][1] ), .A1N(n14), .Y(n33)
         );
  OAI2BB2X1M U28 ( .B0(n48), .B1(n14), .A0N(\MEM[1][2] ), .A1N(n14), .Y(n34)
         );
  OAI2BB2X1M U29 ( .B0(n10), .B1(n14), .A0N(\MEM[1][3] ), .A1N(n14), .Y(n35)
         );
  OAI2BB2X1M U30 ( .B0(n9), .B1(n14), .A0N(\MEM[1][4] ), .A1N(n14), .Y(n36) );
  OAI2BB2X1M U31 ( .B0(n8), .B1(n14), .A0N(\MEM[1][5] ), .A1N(n14), .Y(n37) );
  OAI2BB2X1M U32 ( .B0(n7), .B1(n14), .A0N(\MEM[1][6] ), .A1N(n14), .Y(n38) );
  OAI2BB2X1M U33 ( .B0(n6), .B1(n14), .A0N(\MEM[1][7] ), .A1N(n14), .Y(n39) );
  OAI2BB2X1M U34 ( .B0(n50), .B1(n15), .A0N(\MEM[0][0] ), .A1N(n15), .Y(n40)
         );
  OAI2BB2X1M U35 ( .B0(n49), .B1(n15), .A0N(\MEM[0][1] ), .A1N(n15), .Y(n41)
         );
  OAI2BB2X1M U36 ( .B0(n48), .B1(n15), .A0N(\MEM[0][2] ), .A1N(n15), .Y(n42)
         );
  OAI2BB2X1M U37 ( .B0(n10), .B1(n15), .A0N(\MEM[0][3] ), .A1N(n15), .Y(n43)
         );
  OAI2BB2X1M U38 ( .B0(n9), .B1(n15), .A0N(\MEM[0][4] ), .A1N(n15), .Y(n44) );
  OAI2BB2X1M U39 ( .B0(n8), .B1(n15), .A0N(\MEM[0][5] ), .A1N(n15), .Y(n45) );
  OAI2BB2X1M U40 ( .B0(n7), .B1(n15), .A0N(\MEM[0][6] ), .A1N(n15), .Y(n46) );
  OAI2BB2X1M U41 ( .B0(n6), .B1(n15), .A0N(\MEM[0][7] ), .A1N(n15), .Y(n47) );
  INVX2M U42 ( .A(W_DATA[0]), .Y(n50) );
  INVX2M U43 ( .A(w_addr[1]), .Y(n5) );
  INVX2M U44 ( .A(w_addr[0]), .Y(n4) );
  INVX2M U45 ( .A(W_DATA[1]), .Y(n49) );
  INVX2M U46 ( .A(W_DATA[2]), .Y(n48) );
  INVX2M U47 ( .A(W_DATA[3]), .Y(n10) );
  INVX2M U48 ( .A(W_DATA[4]), .Y(n9) );
  INVX2M U49 ( .A(W_DATA[5]), .Y(n8) );
  INVX2M U50 ( .A(W_DATA[6]), .Y(n7) );
  INVX2M U51 ( .A(W_DATA[7]), .Y(n6) );
  MX4X1M U52 ( .A(\MEM[0][7] ), .B(\MEM[1][7] ), .C(\MEM[2][7] ), .D(
        \MEM[3][7] ), .S0(N6), .S1(N7), .Y(R_DATA[7]) );
  MX4X1M U53 ( .A(\MEM[0][6] ), .B(\MEM[1][6] ), .C(\MEM[2][6] ), .D(
        \MEM[3][6] ), .S0(N6), .S1(N7), .Y(R_DATA[6]) );
  MX4X1M U54 ( .A(\MEM[0][2] ), .B(\MEM[1][2] ), .C(\MEM[2][2] ), .D(
        \MEM[3][2] ), .S0(N6), .S1(N7), .Y(R_DATA[2]) );
  MX4X1M U55 ( .A(\MEM[0][3] ), .B(\MEM[1][3] ), .C(\MEM[2][3] ), .D(
        \MEM[3][3] ), .S0(N6), .S1(N7), .Y(R_DATA[3]) );
  MX4X1M U56 ( .A(\MEM[0][4] ), .B(\MEM[1][4] ), .C(\MEM[2][4] ), .D(
        \MEM[3][4] ), .S0(N6), .S1(N7), .Y(R_DATA[4]) );
  MX4X1M U57 ( .A(\MEM[0][0] ), .B(\MEM[1][0] ), .C(\MEM[2][0] ), .D(
        \MEM[3][0] ), .S0(N6), .S1(N7), .Y(R_DATA[0]) );
  MX4X1M U58 ( .A(\MEM[0][5] ), .B(\MEM[1][5] ), .C(\MEM[2][5] ), .D(
        \MEM[3][5] ), .S0(N6), .S1(N7), .Y(R_DATA[5]) );
  MX4X1M U59 ( .A(\MEM[0][1] ), .B(\MEM[1][1] ), .C(\MEM[2][1] ), .D(
        \MEM[3][1] ), .S0(N6), .S1(N7), .Y(R_DATA[1]) );
endmodule


module binary_gray_conv_WIDTH3_0 ( binary, gray );
  input [2:0] binary;
  output [2:0] gray;


  CLKXOR2X2M U1 ( .A(binary[1]), .B(binary[0]), .Y(gray[0]) );
  CLKXOR2X2M U2 ( .A(binary[2]), .B(binary[1]), .Y(gray[1]) );
  BUFX2M U3 ( .A(binary[2]), .Y(gray[2]) );
endmodule


module FIFO_RD_ADDR_WIDTH2 ( R_CLK, R_RST, R_INC, rq2_wptr, EMPTY, r_addr, 
        gray_rptr );
  input [2:0] rq2_wptr;
  output [1:0] r_addr;
  output [2:0] gray_rptr;
  input R_CLK, R_RST, R_INC;
  output EMPTY;
  wire   \r_ptr[2] , n2, n3, n4, n5, n6, n7, n8, n9, n10, n1;
  wire   [2:0] comb_gray_rptr;

  binary_gray_conv_WIDTH3_0 wr_conv ( .binary({\r_ptr[2] , r_addr}), .gray(
        comb_gray_rptr) );
  DFFRQX2M \r_ptr_reg[2]  ( .D(n8), .CK(R_CLK), .RN(R_RST), .Q(\r_ptr[2] ) );
  DFFRQX2M \r_ptr_reg[1]  ( .D(n9), .CK(R_CLK), .RN(R_RST), .Q(r_addr[1]) );
  DFFRQX2M \r_ptr_reg[0]  ( .D(n10), .CK(R_CLK), .RN(R_RST), .Q(r_addr[0]) );
  DFFRQX2M \gray_rptr_reg[2]  ( .D(comb_gray_rptr[2]), .CK(R_CLK), .RN(R_RST), 
        .Q(gray_rptr[2]) );
  DFFRQX2M \gray_rptr_reg[1]  ( .D(comb_gray_rptr[1]), .CK(R_CLK), .RN(R_RST), 
        .Q(gray_rptr[1]) );
  DFFRQX2M \gray_rptr_reg[0]  ( .D(comb_gray_rptr[0]), .CK(R_CLK), .RN(R_RST), 
        .Q(gray_rptr[0]) );
  INVX2M U3 ( .A(n4), .Y(EMPTY) );
  NOR2BX2M U4 ( .AN(r_addr[0]), .B(n3), .Y(n2) );
  NAND3X2M U5 ( .A(n5), .B(n6), .C(n7), .Y(n4) );
  XNOR2X2M U6 ( .A(rq2_wptr[2]), .B(comb_gray_rptr[2]), .Y(n5) );
  XNOR2X2M U7 ( .A(rq2_wptr[1]), .B(comb_gray_rptr[1]), .Y(n7) );
  XNOR2X2M U8 ( .A(rq2_wptr[0]), .B(comb_gray_rptr[0]), .Y(n6) );
  NAND2X2M U9 ( .A(R_INC), .B(n4), .Y(n3) );
  XNOR2X2M U10 ( .A(\r_ptr[2] ), .B(n1), .Y(n8) );
  NAND2X2M U11 ( .A(n2), .B(r_addr[1]), .Y(n1) );
  XNOR2X2M U12 ( .A(r_addr[0]), .B(n3), .Y(n10) );
  CLKXOR2X2M U13 ( .A(r_addr[1]), .B(n2), .Y(n9) );
endmodule


module binary_gray_conv_WIDTH3_1 ( binary, gray );
  input [2:0] binary;
  output [2:0] gray;


  CLKXOR2X2M U1 ( .A(binary[2]), .B(binary[1]), .Y(gray[1]) );
  CLKXOR2X2M U2 ( .A(binary[1]), .B(binary[0]), .Y(gray[0]) );
  BUFX2M U3 ( .A(binary[2]), .Y(gray[2]) );
endmodule


module FIFO_WR_ADDR_WIDTH2 ( W_CLK, W_RST, W_INC, wq2_rptr, FULL, w_addr, 
        gray_wptr );
  input [2:0] wq2_rptr;
  output [1:0] w_addr;
  output [2:0] gray_wptr;
  input W_CLK, W_RST, W_INC;
  output FULL;
  wire   \w_ptr[2] , n2, n3, n4, n5, n6, n7, n8, n9, n10, n1;
  wire   [2:0] comb_gray_wptr;

  binary_gray_conv_WIDTH3_1 wr_conv ( .binary({\w_ptr[2] , w_addr}), .gray(
        comb_gray_wptr) );
  DFFRQX2M \w_ptr_reg[2]  ( .D(n8), .CK(W_CLK), .RN(W_RST), .Q(\w_ptr[2] ) );
  DFFRQX2M \w_ptr_reg[0]  ( .D(n10), .CK(W_CLK), .RN(W_RST), .Q(w_addr[0]) );
  DFFRQX2M \w_ptr_reg[1]  ( .D(n9), .CK(W_CLK), .RN(W_RST), .Q(w_addr[1]) );
  DFFRQX2M \gray_wptr_reg[2]  ( .D(comb_gray_wptr[2]), .CK(W_CLK), .RN(W_RST), 
        .Q(gray_wptr[2]) );
  DFFRQX2M \gray_wptr_reg[1]  ( .D(comb_gray_wptr[1]), .CK(W_CLK), .RN(W_RST), 
        .Q(gray_wptr[1]) );
  DFFRQX2M \gray_wptr_reg[0]  ( .D(comb_gray_wptr[0]), .CK(W_CLK), .RN(W_RST), 
        .Q(gray_wptr[0]) );
  NAND2X2M U3 ( .A(W_INC), .B(n4), .Y(n3) );
  INVX2M U4 ( .A(n4), .Y(FULL) );
  XNOR2X2M U5 ( .A(w_addr[0]), .B(n3), .Y(n10) );
  NOR2BX2M U6 ( .AN(w_addr[0]), .B(n3), .Y(n2) );
  NAND3X2M U7 ( .A(n5), .B(n6), .C(n7), .Y(n4) );
  CLKXOR2X2M U8 ( .A(wq2_rptr[2]), .B(comb_gray_wptr[2]), .Y(n6) );
  XNOR2X2M U9 ( .A(wq2_rptr[0]), .B(comb_gray_wptr[0]), .Y(n7) );
  CLKXOR2X2M U10 ( .A(wq2_rptr[1]), .B(comb_gray_wptr[1]), .Y(n5) );
  CLKXOR2X2M U11 ( .A(w_addr[1]), .B(n2), .Y(n9) );
  XNOR2X2M U12 ( .A(\w_ptr[2] ), .B(n1), .Y(n8) );
  NAND2X2M U13 ( .A(n2), .B(w_addr[1]), .Y(n1) );
endmodule


module FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_0 ( CLK, RST, unsync_bus, 
        sync_bus );
  input [2:0] unsync_bus;
  output [2:0] sync_bus;
  input CLK, RST;
  wire   \sync[0][1] , \sync[1][1] , \sync[2][1] ;

  DFFRQX2M \sync_reg[0][0]  ( .D(\sync[0][1] ), .CK(CLK), .RN(RST), .Q(
        sync_bus[0]) );
  DFFRQX2M \sync_reg[1][0]  ( .D(\sync[1][1] ), .CK(CLK), .RN(RST), .Q(
        sync_bus[1]) );
  DFFRQX2M \sync_reg[2][0]  ( .D(\sync[2][1] ), .CK(CLK), .RN(RST), .Q(
        sync_bus[2]) );
  DFFRQX2M \sync_reg[0][1]  ( .D(unsync_bus[0]), .CK(CLK), .RN(RST), .Q(
        \sync[0][1] ) );
  DFFRQX2M \sync_reg[1][1]  ( .D(unsync_bus[1]), .CK(CLK), .RN(RST), .Q(
        \sync[1][1] ) );
  DFFRQX2M \sync_reg[2][1]  ( .D(unsync_bus[2]), .CK(CLK), .RN(RST), .Q(
        \sync[2][1] ) );
endmodule


module FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_1 ( CLK, RST, unsync_bus, 
        sync_bus );
  input [2:0] unsync_bus;
  output [2:0] sync_bus;
  input CLK, RST;
  wire   \sync[0][1] , \sync[1][1] , \sync[2][1] ;

  DFFRQX2M \sync_reg[0][0]  ( .D(\sync[0][1] ), .CK(CLK), .RN(RST), .Q(
        sync_bus[0]) );
  DFFRQX2M \sync_reg[1][0]  ( .D(\sync[1][1] ), .CK(CLK), .RN(RST), .Q(
        sync_bus[1]) );
  DFFRQX2M \sync_reg[2][0]  ( .D(\sync[2][1] ), .CK(CLK), .RN(RST), .Q(
        sync_bus[2]) );
  DFFRQX2M \sync_reg[0][1]  ( .D(unsync_bus[0]), .CK(CLK), .RN(RST), .Q(
        \sync[0][1] ) );
  DFFRQX2M \sync_reg[1][1]  ( .D(unsync_bus[1]), .CK(CLK), .RN(RST), .Q(
        \sync[1][1] ) );
  DFFRQX2M \sync_reg[2][1]  ( .D(unsync_bus[2]), .CK(CLK), .RN(RST), .Q(
        \sync[2][1] ) );
endmodule


module ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH4_NUM_STAGES2 ( W_CLK, W_RST, W_INC, 
        R_CLK, R_RST, R_INC, WR_DATA, EMPTY, FULL, RD_DATA );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC;
  output EMPTY, FULL;
  wire   n1, n2;
  wire   [1:0] w_addr;
  wire   [1:0] r_addr;
  wire   [2:0] rq2_wptr;
  wire   [2:0] gray_rptr;
  wire   [2:0] wq2_rptr;
  wire   [2:0] gray_wptr;

  FIFO_MEM_CNTRL_FIFO_DEPTH4_DATA_WIDTH8 mem ( .W_CLK(W_CLK), .W_RST(n1), 
        .W_INC(W_INC), .FULL(FULL), .W_DATA(WR_DATA), .w_addr(w_addr), 
        .r_addr(r_addr), .R_DATA(RD_DATA) );
  FIFO_RD_ADDR_WIDTH2 read ( .R_CLK(R_CLK), .R_RST(R_RST), .R_INC(R_INC), 
        .rq2_wptr(rq2_wptr), .EMPTY(EMPTY), .r_addr(r_addr), .gray_rptr(
        gray_rptr) );
  FIFO_WR_ADDR_WIDTH2 write ( .W_CLK(W_CLK), .W_RST(n1), .W_INC(W_INC), 
        .wq2_rptr(wq2_rptr), .FULL(FULL), .w_addr(w_addr), .gray_wptr(
        gray_wptr) );
  FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_0 sync_read ( .CLK(R_CLK), .RST(R_RST), 
        .unsync_bus(gray_wptr), .sync_bus(rq2_wptr) );
  FIFO_DATA_SYNC_NUM_STAGES2_BUS_WIDTH3_1 sync_write ( .CLK(W_CLK), .RST(n1), 
        .unsync_bus(gray_rptr), .sync_bus(wq2_rptr) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(W_RST), .Y(n2) );
endmodule


module PULSE_GEN ( CLK, RST, LVL_SIG, PULSE_SIG );
  input CLK, RST, LVL_SIG;
  output PULSE_SIG;
  wire   out_flop_sig;

  DFFRQX2M out_flop_sig_reg ( .D(LVL_SIG), .CK(CLK), .RN(RST), .Q(out_flop_sig) );
  NOR2BX2M U3 ( .AN(LVL_SIG), .B(out_flop_sig), .Y(PULSE_SIG) );
endmodule


module DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 ( CLK, RST, bus_enable, unsync_bus, 
        enable_pulse, sync_bus );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input CLK, RST, bus_enable;
  output enable_pulse;
  wire   enable, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10;
  wire   [1:0] sync;

  DFFRQX2M enable_reg ( .D(sync[0]), .CK(CLK), .RN(RST), .Q(enable) );
  DFFRQX2M \sync_reg[0]  ( .D(sync[1]), .CK(CLK), .RN(RST), .Q(sync[0]) );
  DFFRQX2M \sync_bus_reg[7]  ( .D(n9), .CK(CLK), .RN(RST), .Q(sync_bus[7]) );
  DFFRQX2M \sync_bus_reg[5]  ( .D(n7), .CK(CLK), .RN(RST), .Q(sync_bus[5]) );
  DFFRQX2M \sync_bus_reg[4]  ( .D(n6), .CK(CLK), .RN(RST), .Q(sync_bus[4]) );
  DFFRQX2M \sync_bus_reg[6]  ( .D(n8), .CK(CLK), .RN(RST), .Q(sync_bus[6]) );
  DFFRQX2M enable_pulse_reg ( .D(n10), .CK(CLK), .RN(RST), .Q(enable_pulse) );
  DFFRQX2M \sync_bus_reg[3]  ( .D(n5), .CK(CLK), .RN(RST), .Q(sync_bus[3]) );
  DFFRQX2M \sync_bus_reg[1]  ( .D(n3), .CK(CLK), .RN(RST), .Q(sync_bus[1]) );
  DFFRQX2M \sync_bus_reg[2]  ( .D(n4), .CK(CLK), .RN(RST), .Q(sync_bus[2]) );
  DFFRQX2M \sync_bus_reg[0]  ( .D(n2), .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  DFFRQX2M \sync_reg[1]  ( .D(bus_enable), .CK(CLK), .RN(RST), .Q(sync[1]) );
  INVX2M U3 ( .A(n1), .Y(n10) );
  NAND2BX2M U4 ( .AN(enable), .B(sync[0]), .Y(n1) );
  AO22X1M U5 ( .A0(unsync_bus[0]), .A1(n10), .B0(sync_bus[0]), .B1(n1), .Y(n2)
         );
  AO22X1M U6 ( .A0(unsync_bus[1]), .A1(n10), .B0(sync_bus[1]), .B1(n1), .Y(n3)
         );
  AO22X1M U7 ( .A0(unsync_bus[2]), .A1(n10), .B0(sync_bus[2]), .B1(n1), .Y(n4)
         );
  AO22X1M U8 ( .A0(unsync_bus[3]), .A1(n10), .B0(sync_bus[3]), .B1(n1), .Y(n5)
         );
  AO22X1M U9 ( .A0(unsync_bus[4]), .A1(n10), .B0(sync_bus[4]), .B1(n1), .Y(n6)
         );
  AO22X1M U10 ( .A0(unsync_bus[5]), .A1(n10), .B0(sync_bus[5]), .B1(n1), .Y(n7) );
  AO22X1M U11 ( .A0(unsync_bus[6]), .A1(n10), .B0(sync_bus[6]), .B1(n1), .Y(n8) );
  AO22X1M U12 ( .A0(unsync_bus[7]), .A1(n10), .B0(sync_bus[7]), .B1(n1), .Y(n9) );
endmodule


module serializer_DATA_WIDTH8 ( CLK, RST, P_DATA, ser_en, Data_Valid, busy, 
        ser_done, ser_data );
  input [7:0] P_DATA;
  input CLK, RST, ser_en, Data_Valid, busy;
  output ser_done, ser_data;
  wire   N1, N2, \counter[3] , N12, N14, N15, N17, n1, n2, n6, n7, n9, n10,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n3, n4, n5, n8, n11, n12,
         n22, n23, n24;
  wire   [7:0] Data;

  DFFRQX2M \Data_reg[5]  ( .D(n18), .CK(CLK), .RN(RST), .Q(Data[5]) );
  DFFRQX2M \Data_reg[1]  ( .D(n14), .CK(CLK), .RN(RST), .Q(Data[1]) );
  DFFRQX2M \Data_reg[7]  ( .D(n20), .CK(CLK), .RN(RST), .Q(Data[7]) );
  DFFRQX2M \Data_reg[3]  ( .D(n16), .CK(CLK), .RN(RST), .Q(Data[3]) );
  DFFRQX2M \Data_reg[6]  ( .D(n19), .CK(CLK), .RN(RST), .Q(Data[6]) );
  DFFRQX2M \Data_reg[2]  ( .D(n15), .CK(CLK), .RN(RST), .Q(Data[2]) );
  DFFRQX2M \Data_reg[4]  ( .D(n17), .CK(CLK), .RN(RST), .Q(Data[4]) );
  DFFRQX2M \Data_reg[0]  ( .D(n13), .CK(CLK), .RN(RST), .Q(Data[0]) );
  DFFRQX2M \counter_reg[3]  ( .D(N15), .CK(CLK), .RN(RST), .Q(\counter[3] ) );
  DFFRQX2M \counter_reg[1]  ( .D(n8), .CK(CLK), .RN(RST), .Q(N2) );
  DFFRQX2M \counter_reg[0]  ( .D(N12), .CK(CLK), .RN(RST), .Q(N1) );
  DFFRX1M \counter_reg[2]  ( .D(N14), .CK(CLK), .RN(RST), .Q(n23), .QN(n21) );
  INVX2M U3 ( .A(n2), .Y(n12) );
  INVX2M U4 ( .A(n1), .Y(n11) );
  NAND2X2M U5 ( .A(n11), .B(n7), .Y(n6) );
  NAND2BX2M U6 ( .AN(busy), .B(Data_Valid), .Y(n2) );
  AO22X1M U7 ( .A0(Data[0]), .A1(n2), .B0(P_DATA[0]), .B1(n12), .Y(n13) );
  AO22X1M U8 ( .A0(Data[1]), .A1(n2), .B0(P_DATA[1]), .B1(n12), .Y(n14) );
  AO22X1M U9 ( .A0(Data[2]), .A1(n2), .B0(P_DATA[2]), .B1(n12), .Y(n15) );
  AO22X1M U10 ( .A0(Data[3]), .A1(n2), .B0(P_DATA[3]), .B1(n12), .Y(n16) );
  AO22X1M U11 ( .A0(Data[4]), .A1(n2), .B0(P_DATA[4]), .B1(n12), .Y(n17) );
  AO22X1M U12 ( .A0(Data[5]), .A1(n2), .B0(P_DATA[5]), .B1(n12), .Y(n18) );
  AO22X1M U13 ( .A0(Data[6]), .A1(n2), .B0(P_DATA[6]), .B1(n12), .Y(n19) );
  AO22X1M U14 ( .A0(Data[7]), .A1(n2), .B0(P_DATA[7]), .B1(n12), .Y(n20) );
  OAI32X1M U15 ( .A0(n1), .A1(n7), .A2(n23), .B0(n21), .B1(n6), .Y(N14) );
  NOR3X2M U16 ( .A(\counter[3] ), .B(n21), .C(n7), .Y(ser_done) );
  NAND2X2M U17 ( .A(N2), .B(N1), .Y(n7) );
  NAND2X2M U18 ( .A(ser_en), .B(n10), .Y(n1) );
  NAND4X2M U19 ( .A(n21), .B(\counter[3] ), .C(n22), .D(n24), .Y(n10) );
  INVX2M U20 ( .A(N2), .Y(n24) );
  MX4X1M U21 ( .A(Data[0]), .B(Data[1]), .C(Data[2]), .D(Data[3]), .S0(N1), 
        .S1(N2), .Y(n5) );
  MX4X1M U22 ( .A(Data[4]), .B(Data[5]), .C(Data[6]), .D(Data[7]), .S0(N1), 
        .S1(N2), .Y(n4) );
  NOR2X2M U23 ( .A(N1), .B(n1), .Y(N12) );
  NOR2BX2M U24 ( .AN(N17), .B(n1), .Y(ser_data) );
  MX2X2M U25 ( .A(n5), .B(n4), .S0(n23), .Y(N17) );
  INVX2M U26 ( .A(N1), .Y(n22) );
  AO22X1M U27 ( .A0(n11), .A1(ser_done), .B0(\counter[3] ), .B1(n3), .Y(N15)
         );
  OAI2BB1X2M U28 ( .A0N(n11), .A1N(n21), .B0(n6), .Y(n3) );
  INVX2M U29 ( .A(n9), .Y(n8) );
  OAI211X2M U30 ( .A0(N1), .A1(N2), .B0(n11), .C0(n7), .Y(n9) );
endmodule


module Tx_FSM ( CLK, RST, Data_Valid, PAR_EN, ser_done, ser_en, mux_sel, busy
 );
  output [1:0] mux_sel;
  input CLK, RST, Data_Valid, PAR_EN, ser_done;
  output ser_en, busy;
  wire   busy_c, n4, n5, n6, n7, n8, n2, n3;
  wire   [2:0] cs;
  wire   [2:0] ns;

  DFFRQX2M busy_reg ( .D(busy_c), .CK(CLK), .RN(RST), .Q(busy) );
  DFFRQX2M \cs_reg[0]  ( .D(ns[0]), .CK(CLK), .RN(RST), .Q(cs[0]) );
  DFFRQX2M \cs_reg[1]  ( .D(ns[1]), .CK(CLK), .RN(RST), .Q(cs[1]) );
  DFFRQX2M \cs_reg[2]  ( .D(ns[2]), .CK(CLK), .RN(RST), .Q(cs[2]) );
  NAND2X2M U3 ( .A(mux_sel[1]), .B(n6), .Y(n4) );
  INVX2M U4 ( .A(n8), .Y(mux_sel[0]) );
  XNOR2X2M U5 ( .A(cs[0]), .B(cs[1]), .Y(n6) );
  NOR2X2M U6 ( .A(n2), .B(cs[2]), .Y(n8) );
  NOR2X2M U7 ( .A(n3), .B(cs[2]), .Y(mux_sel[1]) );
  OAI22X1M U8 ( .A0(ser_done), .A1(mux_sel[0]), .B0(cs[1]), .B1(n7), .Y(ns[0])
         );
  AOI2B1X1M U9 ( .A1N(cs[2]), .A0(Data_Valid), .B0(n8), .Y(n7) );
  INVX2M U10 ( .A(n4), .Y(ser_en) );
  OAI21X2M U11 ( .A0(cs[2]), .A1(n6), .B0(n4), .Y(ns[1]) );
  OAI21X2M U12 ( .A0(cs[0]), .A1(n3), .B0(mux_sel[0]), .Y(busy_c) );
  NOR2BX2M U13 ( .AN(mux_sel[1]), .B(n5), .Y(ns[2]) );
  AOI2B1X1M U14 ( .A1N(PAR_EN), .A0(ser_done), .B0(n2), .Y(n5) );
  INVX2M U15 ( .A(cs[1]), .Y(n3) );
  INVX2M U16 ( .A(cs[0]), .Y(n2) );
endmodule


module parity_calc_DATA_WIDTH8 ( CLK, RST, P_DATA, Data_Valid, PAR_TYP, busy, 
        par_bit );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, PAR_TYP, busy;
  output par_bit;
  wire   n1, n2, n3, n4, n5, n6, n7;

  DFFRQX2M par_bit_reg ( .D(n7), .CK(CLK), .RN(RST), .Q(par_bit) );
  XNOR2X2M U2 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n5) );
  XOR3XLM U3 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n6), .Y(n3) );
  CLKXOR2X2M U4 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n6) );
  OAI2BB2X1M U5 ( .B0(n1), .B1(n2), .A0N(par_bit), .A1N(n2), .Y(n7) );
  NAND2BX2M U6 ( .AN(busy), .B(Data_Valid), .Y(n2) );
  XOR3XLM U7 ( .A(n3), .B(PAR_TYP), .C(n4), .Y(n1) );
  XOR3XLM U8 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n5), .Y(n4) );
endmodule


module mux_SEL_WIDTH2 ( CLK, RST, mux_sel, in, out );
  input [1:0] mux_sel;
  input [3:0] in;
  input CLK, RST;
  output out;
  wire   N0, N1, mux_out;
  assign N0 = mux_sel[0];
  assign N1 = mux_sel[1];

  DFFRQX2M out_reg ( .D(mux_out), .CK(CLK), .RN(RST), .Q(out) );
  MX4X1M U3 ( .A(in[0]), .B(in[2]), .C(in[1]), .D(in[3]), .S0(N1), .S1(N0), 
        .Y(mux_out) );
endmodule


module UART_Tx_DATA_WIDTH8 ( CLK, RST, Data_Valid, P_DATA, PAR_EN, PAR_TYP, 
        TX_OUT, busy );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, PAR_EN, PAR_TYP;
  output TX_OUT, busy;
  wire   ser_en, ser_done, n1, n2;
  wire   [1:0] mux_sel;
  wire   [3:2] mux_in;

  serializer_DATA_WIDTH8 tx_serializer ( .CLK(CLK), .RST(n1), .P_DATA(P_DATA), 
        .ser_en(ser_en), .Data_Valid(Data_Valid), .busy(busy), .ser_done(
        ser_done), .ser_data(mux_in[2]) );
  Tx_FSM tx_fsm ( .CLK(CLK), .RST(n1), .Data_Valid(Data_Valid), .PAR_EN(PAR_EN), .ser_done(ser_done), .ser_en(ser_en), .mux_sel(mux_sel), .busy(busy) );
  parity_calc_DATA_WIDTH8 parity ( .CLK(CLK), .RST(n1), .P_DATA(P_DATA), 
        .Data_Valid(Data_Valid), .PAR_TYP(PAR_TYP), .busy(busy), .par_bit(
        mux_in[3]) );
  mux_SEL_WIDTH2 MUX ( .CLK(CLK), .RST(n1), .mux_sel(mux_sel), .in({mux_in, 
        1'b1, 1'b0}), .out(TX_OUT) );
  INVX2M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(RST), .Y(n2) );
endmodule


module Rx_FSM_DATA_WIDTH8 ( CLK, RST, RX_IN, PAR_EN, Parity_Error, Stop_Error, 
        strt_glitch, bit_cnt, edge_cnt, Prescale, deser_en, par_chk_en, 
        strt_chk_en, stp_chk_en, data_valid, enable, dat_samp_en );
  input [3:0] bit_cnt;
  input [5:0] edge_cnt;
  input [5:0] Prescale;
  input CLK, RST, RX_IN, PAR_EN, Parity_Error, Stop_Error, strt_glitch;
  output deser_en, par_chk_en, strt_chk_en, stp_chk_en, data_valid, enable,
         dat_samp_en;
  wire   N40, N41, N42, N43, N44, N45, N46, N47, data_valid_c, N115, N116,
         N117, N118, N119, N120, N122, n30, n31, n32, n33, n34, n35, n36, n37,
         n38, n39, n40, n41, \r99/carry[5] , \r99/carry[4] , \r99/carry[3] ,
         n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n42;
  wire   [2:0] cs;
  wire   [2:0] ns;
  assign N115 = Prescale[0];

  DFFRQX2M \cs_reg[0]  ( .D(ns[0]), .CK(CLK), .RN(RST), .Q(cs[0]) );
  DFFRQX2M \cs_reg[1]  ( .D(ns[1]), .CK(CLK), .RN(RST), .Q(cs[1]) );
  DFFRQX2M \cs_reg[2]  ( .D(ns[2]), .CK(CLK), .RN(RST), .Q(cs[2]) );
  DFFRQX2M data_valid_reg ( .D(data_valid_c), .CK(CLK), .RN(RST), .Q(
        data_valid) );
  NOR2X2M U3 ( .A(Prescale[5]), .B(\r99/carry[5] ), .Y(n1) );
  INVX2M U4 ( .A(deser_en), .Y(n28) );
  INVX2M U5 ( .A(N47), .Y(n27) );
  NOR2X2M U6 ( .A(n30), .B(n24), .Y(stp_chk_en) );
  NOR2X2M U7 ( .A(n30), .B(n27), .Y(n40) );
  INVX2M U8 ( .A(strt_glitch), .Y(n25) );
  INVX2M U9 ( .A(N122), .Y(n24) );
  NOR2X2M U10 ( .A(n31), .B(n29), .Y(deser_en) );
  OAI211X2M U11 ( .A0(n37), .A1(n28), .B0(n38), .C0(n39), .Y(ns[0]) );
  NOR4X1M U12 ( .A(n41), .B(n27), .C(bit_cnt[2]), .D(bit_cnt[1]), .Y(n37) );
  OR4X1M U13 ( .A(cs[2]), .B(RX_IN), .C(cs[0]), .D(cs[1]), .Y(n38) );
  AOI32X1M U14 ( .A0(n42), .A1(n26), .A2(n40), .B0(strt_chk_en), .B1(n25), .Y(
        n39) );
  INVX2M U15 ( .A(RX_IN), .Y(n42) );
  OAI211X2M U16 ( .A0(N47), .A1(n30), .B0(n32), .C0(n33), .Y(ns[2]) );
  OR4X1M U17 ( .A(Parity_Error), .B(n27), .C(n31), .D(cs[0]), .Y(n32) );
  NAND4X2M U18 ( .A(bit_cnt[3]), .B(bit_cnt[0]), .C(deser_en), .D(n34), .Y(n33) );
  NOR4X1M U19 ( .A(bit_cnt[2]), .B(bit_cnt[1]), .C(PAR_EN), .D(n27), .Y(n34)
         );
  AND2X2M U20 ( .A(enable), .B(N122), .Y(dat_samp_en) );
  OAI211X2M U21 ( .A0(cs[2]), .A1(n29), .B0(n30), .C0(n31), .Y(enable) );
  OAI221XLM U22 ( .A0(cs[2]), .A1(n35), .B0(N47), .B1(n30), .C0(n28), .Y(ns[1]) );
  AOI32XLM U23 ( .A0(cs[0]), .A1(n25), .A2(N47), .B0(cs[1]), .B1(n36), .Y(n35)
         );
  NAND2XLM U24 ( .A(Parity_Error), .B(N47), .Y(n36) );
  NAND3X2M U25 ( .A(cs[1]), .B(n29), .C(cs[2]), .Y(n30) );
  NOR4X1M U26 ( .A(Stop_Error), .B(Parity_Error), .C(n30), .D(n27), .Y(
        data_valid_c) );
  INVX2M U27 ( .A(cs[0]), .Y(n29) );
  NOR3X2M U28 ( .A(n31), .B(cs[0]), .C(n24), .Y(par_chk_en) );
  NAND2BX2M U29 ( .AN(cs[2]), .B(cs[1]), .Y(n31) );
  NOR3X2M U30 ( .A(cs[1]), .B(cs[2]), .C(n29), .Y(strt_chk_en) );
  NAND2X2M U31 ( .A(bit_cnt[3]), .B(bit_cnt[0]), .Y(n41) );
  INVX2M U32 ( .A(Stop_Error), .Y(n26) );
  OR2X2M U33 ( .A(Prescale[1]), .B(N115), .Y(n2) );
  INVX2M U34 ( .A(Prescale[1]), .Y(N116) );
  XNOR2X1M U35 ( .A(\r99/carry[5] ), .B(Prescale[5]), .Y(N120) );
  OR2X1M U36 ( .A(Prescale[4]), .B(\r99/carry[4] ), .Y(\r99/carry[5] ) );
  XNOR2X1M U37 ( .A(\r99/carry[4] ), .B(Prescale[4]), .Y(N119) );
  OR2X1M U38 ( .A(Prescale[3]), .B(\r99/carry[3] ), .Y(\r99/carry[4] ) );
  XNOR2X1M U39 ( .A(\r99/carry[3] ), .B(Prescale[3]), .Y(N118) );
  OR2X1M U40 ( .A(Prescale[2]), .B(Prescale[1]), .Y(\r99/carry[3] ) );
  XNOR2X1M U41 ( .A(Prescale[1]), .B(Prescale[2]), .Y(N117) );
  CLKINVX1M U42 ( .A(N115), .Y(N40) );
  OAI2BB1X1M U43 ( .A0N(N115), .A1N(Prescale[1]), .B0(n2), .Y(N41) );
  OR2X1M U44 ( .A(n2), .B(Prescale[2]), .Y(n3) );
  OAI2BB1X1M U45 ( .A0N(n2), .A1N(Prescale[2]), .B0(n3), .Y(N42) );
  OR2X1M U46 ( .A(n3), .B(Prescale[3]), .Y(n4) );
  OAI2BB1X1M U47 ( .A0N(n3), .A1N(Prescale[3]), .B0(n4), .Y(N43) );
  OR2X1M U48 ( .A(n4), .B(Prescale[4]), .Y(n5) );
  OAI2BB1X1M U49 ( .A0N(n4), .A1N(Prescale[4]), .B0(n5), .Y(N44) );
  NOR2X1M U50 ( .A(n5), .B(Prescale[5]), .Y(N46) );
  AO21XLM U51 ( .A0(n5), .A1(Prescale[5]), .B0(N46), .Y(N45) );
  NOR2BX1M U52 ( .AN(N40), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U53 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N41), .B1(n6), .Y(n10) );
  XNOR2X1M U54 ( .A(N45), .B(edge_cnt[5]), .Y(n9) );
  NOR2BX1M U55 ( .AN(edge_cnt[0]), .B(N40), .Y(n7) );
  OAI2B2X1M U56 ( .A1N(N41), .A0(n7), .B0(edge_cnt[1]), .B1(n7), .Y(n8) );
  NAND4BX1M U57 ( .AN(N46), .B(n10), .C(n9), .D(n8), .Y(n14) );
  CLKXOR2X2M U58 ( .A(N44), .B(edge_cnt[4]), .Y(n13) );
  CLKXOR2X2M U59 ( .A(N42), .B(edge_cnt[2]), .Y(n12) );
  CLKXOR2X2M U60 ( .A(N43), .B(edge_cnt[3]), .Y(n11) );
  NOR4X1M U61 ( .A(n14), .B(n13), .C(n12), .D(n11), .Y(N47) );
  NOR2BX1M U62 ( .AN(N115), .B(edge_cnt[0]), .Y(n15) );
  OAI2B2X1M U63 ( .A1N(edge_cnt[1]), .A0(n15), .B0(N116), .B1(n15), .Y(n19) );
  XNOR2X1M U64 ( .A(N120), .B(edge_cnt[5]), .Y(n18) );
  NOR2BX1M U65 ( .AN(edge_cnt[0]), .B(N115), .Y(n16) );
  OAI2B2X1M U66 ( .A1N(N116), .A0(n16), .B0(edge_cnt[1]), .B1(n16), .Y(n17) );
  NAND4BX1M U67 ( .AN(n1), .B(n19), .C(n18), .D(n17), .Y(n23) );
  CLKXOR2X2M U68 ( .A(N119), .B(edge_cnt[4]), .Y(n22) );
  CLKXOR2X2M U69 ( .A(N117), .B(edge_cnt[2]), .Y(n21) );
  CLKXOR2X2M U70 ( .A(N118), .B(edge_cnt[3]), .Y(n20) );
  NOR4X1M U71 ( .A(n23), .B(n22), .C(n21), .D(n20), .Y(N122) );
endmodule


module edge_bit_counter_DATA_WIDTH8 ( CLK, RST, enable, PAR_EN, Prescale, 
        bit_cnt, edge_cnt );
  input [5:0] Prescale;
  output [3:0] bit_cnt;
  output [5:0] edge_cnt;
  input CLK, RST, enable, PAR_EN;
  wire   N4, N5, N6, N7, N8, N9, N10, count_max, N19, N20, N21, N22, N28, N29,
         N30, N31, N32, N33, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, \add_24/carry[5] , \add_24/carry[4] ,
         \add_24/carry[3] , \add_24/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n24, n25, n26, n27, n28, n29, n30, n31, n32, n33;

  DFFRQX2M \bit_cnt_reg[3]  ( .D(n23), .CK(CLK), .RN(RST), .Q(bit_cnt[3]) );
  DFFRQX2M \bit_cnt_reg[2]  ( .D(n20), .CK(CLK), .RN(RST), .Q(bit_cnt[2]) );
  DFFRQX2M \bit_cnt_reg[1]  ( .D(n21), .CK(CLK), .RN(RST), .Q(bit_cnt[1]) );
  DFFRQX2M \edge_cnt_reg[5]  ( .D(N33), .CK(CLK), .RN(RST), .Q(edge_cnt[5]) );
  DFFRQX2M \edge_cnt_reg[3]  ( .D(N31), .CK(CLK), .RN(RST), .Q(edge_cnt[3]) );
  DFFRQX2M \edge_cnt_reg[2]  ( .D(N30), .CK(CLK), .RN(RST), .Q(edge_cnt[2]) );
  DFFRQX2M \edge_cnt_reg[4]  ( .D(N32), .CK(CLK), .RN(RST), .Q(edge_cnt[4]) );
  DFFRQX2M \edge_cnt_reg[1]  ( .D(N29), .CK(CLK), .RN(RST), .Q(edge_cnt[1]) );
  DFFRQX2M \edge_cnt_reg[0]  ( .D(N28), .CK(CLK), .RN(RST), .Q(edge_cnt[0]) );
  DFFSX1M \bit_cnt_reg[0]  ( .D(n22), .CK(CLK), .SN(RST), .Q(bit_cnt[0]), .QN(
        n33) );
  NAND2BX2M U3 ( .AN(count_max), .B(enable), .Y(n15) );
  INVX2M U4 ( .A(n14), .Y(n31) );
  NOR2BX2M U5 ( .AN(N19), .B(n15), .Y(N29) );
  NOR2BX2M U6 ( .AN(N20), .B(n15), .Y(N30) );
  NOR2BX2M U7 ( .AN(N21), .B(n15), .Y(N31) );
  NOR2BX2M U8 ( .AN(N22), .B(n15), .Y(N32) );
  NAND3X2M U9 ( .A(count_max), .B(n18), .C(enable), .Y(n14) );
  NAND4BX1M U10 ( .AN(bit_cnt[2]), .B(n19), .C(bit_cnt[1]), .D(bit_cnt[3]), 
        .Y(n18) );
  CLKXOR2X2M U11 ( .A(PAR_EN), .B(n33), .Y(n19) );
  OAI32X1M U12 ( .A0(n16), .A1(bit_cnt[3]), .A2(n12), .B0(n17), .B1(n32), .Y(
        n23) );
  INVX2M U13 ( .A(bit_cnt[3]), .Y(n32) );
  AOI21X2M U14 ( .A0(n31), .A1(n16), .B0(n13), .Y(n17) );
  NAND2X2M U15 ( .A(bit_cnt[2]), .B(bit_cnt[1]), .Y(n16) );
  OAI222X1M U16 ( .A0(bit_cnt[0]), .A1(n14), .B0(n31), .B1(n30), .C0(n33), 
        .C1(n15), .Y(n22) );
  INVX2M U17 ( .A(n15), .Y(n30) );
  OAI21X2M U18 ( .A0(bit_cnt[0]), .A1(n14), .B0(n15), .Y(n13) );
  NOR2BX2M U19 ( .AN(enable), .B(n9), .Y(n20) );
  AOI21X2M U20 ( .A0(bit_cnt[2]), .A1(n10), .B0(n11), .Y(n9) );
  AOI211X2M U21 ( .A0(bit_cnt[3]), .A1(PAR_EN), .B0(n10), .C0(bit_cnt[2]), .Y(
        n11) );
  NAND3X2M U22 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .C(count_max), .Y(n10) );
  OAI2BB2X1M U23 ( .B0(bit_cnt[1]), .B1(n12), .A0N(n13), .A1N(bit_cnt[1]), .Y(
        n21) );
  NAND2X2M U24 ( .A(n31), .B(bit_cnt[0]), .Y(n12) );
  NOR2X2M U25 ( .A(n1), .B(n15), .Y(N33) );
  XNOR2X2M U26 ( .A(\add_24/carry[5] ), .B(edge_cnt[5]), .Y(n1) );
  NOR2X2M U27 ( .A(edge_cnt[0]), .B(n15), .Y(N28) );
  ADDHX1M U28 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_24/carry[2] ), .S(
        N19) );
  ADDHX1M U29 ( .A(edge_cnt[2]), .B(\add_24/carry[2] ), .CO(\add_24/carry[3] ), 
        .S(N20) );
  ADDHX1M U30 ( .A(edge_cnt[3]), .B(\add_24/carry[3] ), .CO(\add_24/carry[4] ), 
        .S(N21) );
  ADDHX1M U31 ( .A(edge_cnt[4]), .B(\add_24/carry[4] ), .CO(\add_24/carry[5] ), 
        .S(N22) );
  OR2X2M U32 ( .A(Prescale[1]), .B(Prescale[0]), .Y(n2) );
  CLKINVX1M U33 ( .A(Prescale[0]), .Y(N4) );
  OAI2BB1X1M U34 ( .A0N(Prescale[0]), .A1N(Prescale[1]), .B0(n2), .Y(N5) );
  OR2X1M U35 ( .A(n2), .B(Prescale[2]), .Y(n3) );
  OAI2BB1X1M U36 ( .A0N(n2), .A1N(Prescale[2]), .B0(n3), .Y(N6) );
  OR2X1M U37 ( .A(n3), .B(Prescale[3]), .Y(n4) );
  OAI2BB1X1M U38 ( .A0N(n3), .A1N(Prescale[3]), .B0(n4), .Y(N7) );
  OR2X1M U39 ( .A(n4), .B(Prescale[4]), .Y(n5) );
  OAI2BB1X1M U40 ( .A0N(n4), .A1N(Prescale[4]), .B0(n5), .Y(N8) );
  NOR2X1M U41 ( .A(n5), .B(Prescale[5]), .Y(N10) );
  AO21XLM U42 ( .A0(n5), .A1(Prescale[5]), .B0(N10), .Y(N9) );
  NOR2BX1M U43 ( .AN(N4), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U44 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N5), .B1(n6), .Y(n25) );
  XNOR2X1M U45 ( .A(N9), .B(edge_cnt[5]), .Y(n24) );
  NOR2BX1M U46 ( .AN(edge_cnt[0]), .B(N4), .Y(n7) );
  OAI2B2X1M U47 ( .A1N(N5), .A0(n7), .B0(edge_cnt[1]), .B1(n7), .Y(n8) );
  NAND4BX1M U48 ( .AN(N10), .B(n25), .C(n24), .D(n8), .Y(n29) );
  CLKXOR2X2M U49 ( .A(N8), .B(edge_cnt[4]), .Y(n28) );
  CLKXOR2X2M U50 ( .A(N6), .B(edge_cnt[2]), .Y(n27) );
  CLKXOR2X2M U51 ( .A(N7), .B(edge_cnt[3]), .Y(n26) );
  NOR4X1M U52 ( .A(n29), .B(n28), .C(n27), .D(n26), .Y(count_max) );
endmodule


module data_sampling ( CLK, RST, RX_IN, edge_cnt, Prescale, dat_samp_en, 
        sampled_bit );
  input [5:0] edge_cnt;
  input [5:0] Prescale;
  input CLK, RST, RX_IN, dat_samp_en;
  output sampled_bit;
  wire   n15, n16, n17, \add_13/carry[5] , \add_13/carry[4] ,
         \add_13/carry[3] , \add_13/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n11, n12, n13, n14, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46;
  wire   [5:0] half_edges;
  wire   [5:0] half_edges_p1;
  wire   [5:0] half_edges_n1;
  wire   [2:0] register;

  DFFRQX2M \register_reg[2]  ( .D(n17), .CK(CLK), .RN(RST), .Q(register[2]) );
  DFFRQX2M \register_reg[0]  ( .D(n15), .CK(CLK), .RN(RST), .Q(register[0]) );
  DFFRQX2M \register_reg[1]  ( .D(n16), .CK(CLK), .RN(RST), .Q(register[1]) );
  INVX2M U3 ( .A(half_edges[3]), .Y(n8) );
  OR2X2M U4 ( .A(half_edges[1]), .B(half_edges[0]), .Y(n4) );
  ADDHX1M U5 ( .A(half_edges[3]), .B(\add_13/carry[3] ), .CO(\add_13/carry[4] ), .S(half_edges_p1[3]) );
  ADDHX1M U6 ( .A(half_edges[1]), .B(half_edges[0]), .CO(\add_13/carry[2] ), 
        .S(half_edges_p1[1]) );
  ADDHX1M U7 ( .A(half_edges[2]), .B(\add_13/carry[2] ), .CO(\add_13/carry[3] ), .S(half_edges_p1[2]) );
  ADDHX1M U8 ( .A(half_edges[4]), .B(\add_13/carry[4] ), .CO(\add_13/carry[5] ), .S(half_edges_p1[4]) );
  OR2X2M U9 ( .A(Prescale[2]), .B(Prescale[1]), .Y(n1) );
  CLKINVX1M U10 ( .A(Prescale[1]), .Y(half_edges[0]) );
  OAI2BB1X1M U11 ( .A0N(Prescale[1]), .A1N(Prescale[2]), .B0(n1), .Y(
        half_edges[1]) );
  OR2X1M U12 ( .A(n1), .B(Prescale[3]), .Y(n2) );
  OAI2BB1X1M U13 ( .A0N(n1), .A1N(Prescale[3]), .B0(n2), .Y(half_edges[2]) );
  XNOR2X1M U14 ( .A(Prescale[4]), .B(n2), .Y(half_edges[3]) );
  NOR3X1M U15 ( .A(Prescale[4]), .B(Prescale[5]), .C(n2), .Y(half_edges[5]) );
  OAI21X1M U16 ( .A0(Prescale[4]), .A1(n2), .B0(Prescale[5]), .Y(n3) );
  NAND2BX1M U17 ( .AN(half_edges[5]), .B(n3), .Y(half_edges[4]) );
  CLKXOR2X2M U18 ( .A(\add_13/carry[5] ), .B(half_edges[5]), .Y(
        half_edges_p1[5]) );
  OAI2BB1X1M U19 ( .A0N(half_edges[0]), .A1N(half_edges[1]), .B0(n4), .Y(
        half_edges_n1[1]) );
  NOR2X1M U20 ( .A(n4), .B(half_edges[2]), .Y(n5) );
  AO21XLM U21 ( .A0(n4), .A1(half_edges[2]), .B0(n5), .Y(half_edges_n1[2]) );
  CLKNAND2X2M U22 ( .A(n5), .B(n8), .Y(n6) );
  OAI21X1M U23 ( .A0(n5), .A1(n8), .B0(n6), .Y(half_edges_n1[3]) );
  XNOR2X1M U24 ( .A(half_edges[4]), .B(n6), .Y(half_edges_n1[4]) );
  NOR2X1M U25 ( .A(half_edges[4]), .B(n6), .Y(n7) );
  CLKXOR2X2M U26 ( .A(half_edges[5]), .B(n7), .Y(half_edges_n1[5]) );
  NOR2BX1M U27 ( .AN(dat_samp_en), .B(n9), .Y(sampled_bit) );
  AOI21X1M U28 ( .A0(register[1]), .A1(register[0]), .B0(n10), .Y(n9) );
  AOI21X1M U29 ( .A0(n11), .A1(n12), .B0(n13), .Y(n10) );
  MXI2X1M U30 ( .A(n13), .B(n14), .S0(n18), .Y(n17) );
  NOR4X1M U31 ( .A(n19), .B(n20), .C(n21), .D(n22), .Y(n18) );
  NOR4X1M U32 ( .A(n23), .B(n24), .C(n25), .D(n26), .Y(n22) );
  CLKNAND2X2M U33 ( .A(n27), .B(n28), .Y(n20) );
  CLKXOR2X2M U34 ( .A(n29), .B(Prescale[1]), .Y(n28) );
  CLKXOR2X2M U35 ( .A(n30), .B(half_edges_p1[1]), .Y(n27) );
  NAND4X1M U36 ( .A(n31), .B(n32), .C(n33), .D(n34), .Y(n19) );
  XNOR2X1M U37 ( .A(edge_cnt[2]), .B(half_edges_p1[2]), .Y(n34) );
  XNOR2X1M U38 ( .A(edge_cnt[3]), .B(half_edges_p1[3]), .Y(n33) );
  XNOR2X1M U39 ( .A(edge_cnt[4]), .B(half_edges_p1[4]), .Y(n32) );
  XNOR2X1M U40 ( .A(edge_cnt[5]), .B(half_edges_p1[5]), .Y(n31) );
  CLKINVX1M U41 ( .A(register[2]), .Y(n13) );
  MXI2X1M U42 ( .A(n11), .B(n14), .S0(n35), .Y(n16) );
  NOR4X1M U43 ( .A(n36), .B(n24), .C(n21), .D(n23), .Y(n35) );
  CLKXOR2X2M U44 ( .A(edge_cnt[4]), .B(half_edges[4]), .Y(n23) );
  CLKXOR2X2M U45 ( .A(edge_cnt[3]), .B(half_edges[3]), .Y(n24) );
  OR2X1M U46 ( .A(n26), .B(n25), .Y(n36) );
  NAND3X1M U47 ( .A(n37), .B(n38), .C(n39), .Y(n25) );
  CLKXOR2X2M U48 ( .A(n30), .B(half_edges[1]), .Y(n39) );
  CLKINVX1M U49 ( .A(edge_cnt[1]), .Y(n30) );
  XNOR2X1M U50 ( .A(edge_cnt[5]), .B(half_edges[5]), .Y(n38) );
  CLKXOR2X2M U51 ( .A(n29), .B(half_edges[0]), .Y(n37) );
  CLKINVX1M U52 ( .A(edge_cnt[0]), .Y(n29) );
  CLKXOR2X2M U53 ( .A(edge_cnt[2]), .B(half_edges[2]), .Y(n26) );
  CLKINVX1M U54 ( .A(register[1]), .Y(n11) );
  MXI2X1M U55 ( .A(n12), .B(n14), .S0(n21), .Y(n15) );
  AND4X1M U56 ( .A(n40), .B(n41), .C(n42), .D(n43), .Y(n21) );
  NOR3X1M U57 ( .A(n44), .B(n45), .C(n46), .Y(n43) );
  CLKXOR2X2M U58 ( .A(half_edges_n1[4]), .B(edge_cnt[4]), .Y(n46) );
  CLKXOR2X2M U59 ( .A(half_edges_n1[1]), .B(edge_cnt[1]), .Y(n45) );
  CLKXOR2X2M U60 ( .A(Prescale[1]), .B(edge_cnt[0]), .Y(n44) );
  XNOR2X1M U61 ( .A(edge_cnt[2]), .B(half_edges_n1[2]), .Y(n42) );
  XNOR2X1M U62 ( .A(edge_cnt[3]), .B(half_edges_n1[3]), .Y(n41) );
  XNOR2X1M U63 ( .A(edge_cnt[5]), .B(half_edges_n1[5]), .Y(n40) );
  CLKINVX1M U64 ( .A(RX_IN), .Y(n14) );
  CLKINVX1M U65 ( .A(register[0]), .Y(n12) );
endmodule


module deserializer_DATA_WIDTH8 ( CLK, RST, deser_en, edge_cnt, Prescale, 
        sampled_bit, P_DATA );
  input [5:0] edge_cnt;
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input CLK, RST, deser_en, sampled_bit;
  wire   N1, N2, N3, N4, N5, N6, N8, n1, n10, n11, n12, n13, n14, n15, n16,
         n17, \sub_17/carry[5] , \sub_17/carry[4] , \sub_17/carry[3] , n2, n3,
         n4, n5, n6, n7, n8, n9, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27;
  assign N1 = Prescale[0];

  DFFRQX2M \P_DATA_reg[0]  ( .D(n10), .CK(CLK), .RN(RST), .Q(P_DATA[0]) );
  DFFRQX2M \P_DATA_reg[5]  ( .D(n15), .CK(CLK), .RN(RST), .Q(P_DATA[5]) );
  DFFRQX2M \P_DATA_reg[1]  ( .D(n11), .CK(CLK), .RN(RST), .Q(P_DATA[1]) );
  DFFRQX2M \P_DATA_reg[4]  ( .D(n14), .CK(CLK), .RN(RST), .Q(P_DATA[4]) );
  DFFRQX2M \P_DATA_reg[7]  ( .D(n17), .CK(CLK), .RN(RST), .Q(P_DATA[7]) );
  DFFRQX2M \P_DATA_reg[3]  ( .D(n13), .CK(CLK), .RN(RST), .Q(P_DATA[3]) );
  DFFRQX2M \P_DATA_reg[6]  ( .D(n16), .CK(CLK), .RN(RST), .Q(P_DATA[6]) );
  DFFRQX2M \P_DATA_reg[2]  ( .D(n12), .CK(CLK), .RN(RST), .Q(P_DATA[2]) );
  NOR2X2M U3 ( .A(Prescale[5]), .B(\sub_17/carry[5] ), .Y(n2) );
  OAI2BB2X1M U4 ( .B0(n20), .B1(n21), .A0N(sampled_bit), .A1N(n20), .Y(n17) );
  OAI22X1M U5 ( .A0(n20), .A1(n27), .B0(n1), .B1(n26), .Y(n11) );
  OAI22X1M U6 ( .A0(n20), .A1(n26), .B0(n1), .B1(n25), .Y(n12) );
  OAI22X1M U7 ( .A0(n20), .A1(n25), .B0(n1), .B1(n24), .Y(n13) );
  OAI22X1M U8 ( .A0(n20), .A1(n24), .B0(n1), .B1(n23), .Y(n14) );
  OAI22X1M U9 ( .A0(n20), .A1(n23), .B0(n1), .B1(n22), .Y(n15) );
  OAI22X1M U10 ( .A0(n20), .A1(n22), .B0(n1), .B1(n21), .Y(n16) );
  INVX2M U11 ( .A(n1), .Y(n20) );
  NAND2X2M U12 ( .A(deser_en), .B(N8), .Y(n1) );
  OAI2BB2X1M U13 ( .B0(n1), .B1(n27), .A0N(P_DATA[0]), .A1N(n1), .Y(n10) );
  INVX2M U14 ( .A(P_DATA[2]), .Y(n26) );
  INVX2M U15 ( .A(P_DATA[6]), .Y(n22) );
  INVX2M U16 ( .A(P_DATA[7]), .Y(n21) );
  INVX2M U17 ( .A(P_DATA[3]), .Y(n25) );
  INVX2M U18 ( .A(P_DATA[1]), .Y(n27) );
  INVX2M U19 ( .A(P_DATA[4]), .Y(n24) );
  INVX2M U20 ( .A(P_DATA[5]), .Y(n23) );
  INVX2M U21 ( .A(Prescale[1]), .Y(N2) );
  XNOR2X1M U22 ( .A(\sub_17/carry[5] ), .B(Prescale[5]), .Y(N6) );
  OR2X1M U23 ( .A(Prescale[4]), .B(\sub_17/carry[4] ), .Y(\sub_17/carry[5] )
         );
  XNOR2X1M U24 ( .A(\sub_17/carry[4] ), .B(Prescale[4]), .Y(N5) );
  OR2X1M U25 ( .A(Prescale[3]), .B(\sub_17/carry[3] ), .Y(\sub_17/carry[4] )
         );
  XNOR2X1M U26 ( .A(\sub_17/carry[3] ), .B(Prescale[3]), .Y(N4) );
  OR2X1M U27 ( .A(Prescale[2]), .B(Prescale[1]), .Y(\sub_17/carry[3] ) );
  XNOR2X1M U28 ( .A(Prescale[1]), .B(Prescale[2]), .Y(N3) );
  NOR2BX1M U29 ( .AN(N1), .B(edge_cnt[0]), .Y(n3) );
  OAI2B2X1M U30 ( .A1N(edge_cnt[1]), .A0(n3), .B0(N2), .B1(n3), .Y(n7) );
  XNOR2X1M U31 ( .A(N6), .B(edge_cnt[5]), .Y(n6) );
  NOR2BX1M U32 ( .AN(edge_cnt[0]), .B(N1), .Y(n4) );
  OAI2B2X1M U33 ( .A1N(N2), .A0(n4), .B0(edge_cnt[1]), .B1(n4), .Y(n5) );
  NAND4BX1M U34 ( .AN(n2), .B(n7), .C(n6), .D(n5), .Y(n19) );
  CLKXOR2X2M U35 ( .A(N5), .B(edge_cnt[4]), .Y(n18) );
  CLKXOR2X2M U36 ( .A(N3), .B(edge_cnt[2]), .Y(n9) );
  CLKXOR2X2M U37 ( .A(N4), .B(edge_cnt[3]), .Y(n8) );
  NOR4X1M U38 ( .A(n19), .B(n18), .C(n9), .D(n8), .Y(N8) );
endmodule


module stop_check ( CLK, RST, stp_chk_en, sampled_bit, Stop_Error );
  input CLK, RST, stp_chk_en, sampled_bit;
  output Stop_Error;
  wire   stp_err;

  DFFRQX2M Stop_Error_reg ( .D(stp_err), .CK(CLK), .RN(RST), .Q(Stop_Error) );
  NOR2BX2M U3 ( .AN(stp_chk_en), .B(sampled_bit), .Y(stp_err) );
endmodule


module start_check ( strt_chk_en, sampled_bit, strt_glitch );
  input strt_chk_en, sampled_bit;
  output strt_glitch;


  AND2X2M U2 ( .A(strt_chk_en), .B(sampled_bit), .Y(strt_glitch) );
endmodule


module parity_check_DATA_WIDTH8 ( CLK, RST, par_chk_en, sampled_bit, P_DATA, 
        PAR_TYP, Parity_Error );
  input [7:0] P_DATA;
  input CLK, RST, par_chk_en, sampled_bit, PAR_TYP;
  output Parity_Error;
  wire   par_err, n1, n2, n3, n4, n5, n6;

  DFFRQX2M Parity_Error_reg ( .D(par_err), .CK(CLK), .RN(RST), .Q(Parity_Error) );
  XNOR2X2M U3 ( .A(sampled_bit), .B(PAR_TYP), .Y(n4) );
  NOR2BX2M U4 ( .AN(par_chk_en), .B(n1), .Y(par_err) );
  XOR3XLM U5 ( .A(n2), .B(n3), .C(n4), .Y(n1) );
  XOR3XLM U6 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n5), .Y(n3) );
  XNOR2X2M U7 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n5) );
  XOR3XLM U8 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n6), .Y(n2) );
  XNOR2X2M U9 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n6) );
endmodule


module UART_Rx_DATA_WIDTH8 ( CLK, RST, RX_IN, PAR_EN, PAR_TYP, Prescale, 
        P_DATA, Parity_Error, Stop_Error, data_valid );
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input CLK, RST, RX_IN, PAR_EN, PAR_TYP;
  output Parity_Error, Stop_Error, data_valid;
  wire   strt_glitch, deser_en, par_chk_en, strt_chk_en, stp_chk_en, enable,
         dat_samp_en, sampled_bit, n1, n2;
  wire   [3:0] bit_cnt;
  wire   [5:0] edge_cnt;

  Rx_FSM_DATA_WIDTH8 rx_fsm ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), .PAR_EN(
        PAR_EN), .Parity_Error(Parity_Error), .Stop_Error(Stop_Error), 
        .strt_glitch(strt_glitch), .bit_cnt(bit_cnt), .edge_cnt(edge_cnt), 
        .Prescale(Prescale), .deser_en(deser_en), .par_chk_en(par_chk_en), 
        .strt_chk_en(strt_chk_en), .stp_chk_en(stp_chk_en), .data_valid(
        data_valid), .enable(enable), .dat_samp_en(dat_samp_en) );
  edge_bit_counter_DATA_WIDTH8 edge_count ( .CLK(CLK), .RST(n1), .enable(
        enable), .PAR_EN(PAR_EN), .Prescale(Prescale), .bit_cnt(bit_cnt), 
        .edge_cnt(edge_cnt) );
  data_sampling dat_samp ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), .edge_cnt(
        edge_cnt), .Prescale(Prescale), .dat_samp_en(dat_samp_en), 
        .sampled_bit(sampled_bit) );
  deserializer_DATA_WIDTH8 deser ( .CLK(CLK), .RST(n1), .deser_en(deser_en), 
        .edge_cnt(edge_cnt), .Prescale(Prescale), .sampled_bit(sampled_bit), 
        .P_DATA(P_DATA) );
  stop_check stp_chk ( .CLK(CLK), .RST(n1), .stp_chk_en(stp_chk_en), 
        .sampled_bit(sampled_bit), .Stop_Error(Stop_Error) );
  start_check strt_chk ( .strt_chk_en(strt_chk_en), .sampled_bit(sampled_bit), 
        .strt_glitch(strt_glitch) );
  parity_check_DATA_WIDTH8 parity_chk ( .CLK(CLK), .RST(n1), .par_chk_en(
        par_chk_en), .sampled_bit(sampled_bit), .P_DATA(P_DATA), .PAR_TYP(
        PAR_TYP), .Parity_Error(Parity_Error) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module UART_TOP_DATA_WIDTH8 ( RST, TX_CLK, TX_IN_P, TX_IN_V, RX_CLK, RX_IN_S, 
        UART_CONFIG, TX_OUT_S, TX_OUT_V, RX_OUT_P, RX_OUT_V, Parity_Error, 
        Stop_Error );
  input [7:0] TX_IN_P;
  input [7:0] UART_CONFIG;
  output [7:0] RX_OUT_P;
  input RST, TX_CLK, TX_IN_V, RX_CLK, RX_IN_S;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, Parity_Error, Stop_Error;
  wire   n1, n2;

  UART_Tx_DATA_WIDTH8 TX ( .CLK(TX_CLK), .RST(n1), .Data_Valid(TX_IN_V), 
        .P_DATA(TX_IN_P), .PAR_EN(UART_CONFIG[0]), .PAR_TYP(UART_CONFIG[1]), 
        .TX_OUT(TX_OUT_S), .busy(TX_OUT_V) );
  UART_Rx_DATA_WIDTH8 RX ( .CLK(RX_CLK), .RST(n1), .RX_IN(RX_IN_S), .PAR_EN(
        UART_CONFIG[0]), .PAR_TYP(UART_CONFIG[1]), .Prescale(UART_CONFIG[7:2]), 
        .P_DATA(RX_OUT_P), .Parity_Error(Parity_Error), .Stop_Error(Stop_Error), .data_valid(RX_OUT_V) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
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

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module clk_div_DIV_RATIO8_0 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, clk_div, flag, N9, N18, N19, N20, N21, N22, N23, N24, N25, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70;
  wire   [7:0] half_toggle;
  wire   [7:0] half_toggle_p1;
  wire   [7:0] div_ratio;
  wire   [7:0] counter;

  clk_div_DIV_RATIO8_0_DW01_inc_0 add_58 ( .A(counter), .SUM({N25, N24, N23, 
        N22, N21, N20, N19, N18}) );
  clk_div_DIV_RATIO8_0_DW01_inc_1 add_21 ( .A(half_toggle), .SUM(
        half_toggle_p1) );
  DFFRQX2M clk_div_reg ( .D(n24), .CK(i_ref_clk), .RN(i_rst_n), .Q(clk_div) );
  DFFRQX2M \div_ratio_reg[1]  ( .D(i_div_ratio[1]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[1]) );
  DFFRQX2M flag_reg ( .D(n25), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M \div_ratio_reg[7]  ( .D(i_div_ratio[7]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[7]) );
  DFFRQX2M \div_ratio_reg[6]  ( .D(i_div_ratio[6]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[6]) );
  DFFRQX2M \div_ratio_reg[5]  ( .D(i_div_ratio[5]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[5]) );
  DFFRQX2M \div_ratio_reg[4]  ( .D(i_div_ratio[4]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[4]) );
  DFFRQX2M \div_ratio_reg[3]  ( .D(i_div_ratio[3]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[3]) );
  DFFRQX2M \div_ratio_reg[2]  ( .D(i_div_ratio[2]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[2]) );
  DFFRQX2M \div_ratio_reg[0]  ( .D(i_div_ratio[0]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[0]) );
  DFFRQX2M \counter_reg[7]  ( .D(n26), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]) );
  DFFRQX2M \counter_reg[0]  ( .D(n33), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]) );
  DFFRQX2M \counter_reg[6]  ( .D(n27), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]) );
  DFFRQX2M \counter_reg[5]  ( .D(n28), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]) );
  DFFRQX2M \counter_reg[4]  ( .D(n29), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]) );
  DFFRQX2M \counter_reg[3]  ( .D(n30), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]) );
  DFFRQX2M \counter_reg[2]  ( .D(n31), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[1]  ( .D(n32), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  MX2X2M U3 ( .A(i_ref_clk), .B(clk_div), .S0(N0), .Y(o_div_clk) );
  INVX2M U4 ( .A(n37), .Y(N0) );
  OR2X2M U5 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  CLKINVX1M U6 ( .A(i_div_ratio[1]), .Y(half_toggle[0]) );
  OAI2BB1X1M U7 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(
        half_toggle[1]) );
  OR2X1M U8 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U9 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(half_toggle[2])
         );
  OR2X1M U10 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  OAI2BB1X1M U11 ( .A0N(n2), .A1N(i_div_ratio[4]), .B0(n3), .Y(half_toggle[3])
         );
  OR2X1M U12 ( .A(n3), .B(i_div_ratio[5]), .Y(n4) );
  OAI2BB1X1M U13 ( .A0N(n3), .A1N(i_div_ratio[5]), .B0(n4), .Y(half_toggle[4])
         );
  XNOR2X1M U14 ( .A(i_div_ratio[6]), .B(n4), .Y(half_toggle[5]) );
  NOR3X1M U15 ( .A(i_div_ratio[6]), .B(i_div_ratio[7]), .C(n4), .Y(
        half_toggle[7]) );
  OAI21X1M U16 ( .A0(i_div_ratio[6]), .A1(n4), .B0(i_div_ratio[7]), .Y(n5) );
  NAND2BX1M U17 ( .AN(half_toggle[7]), .B(n5), .Y(half_toggle[6]) );
  NOR2BX1M U18 ( .AN(i_div_ratio[0]), .B(div_ratio[0]), .Y(n6) );
  OAI2B2X1M U19 ( .A1N(div_ratio[1]), .A0(n6), .B0(i_div_ratio[1]), .B1(n6), 
        .Y(n17) );
  NOR2BX1M U20 ( .AN(div_ratio[0]), .B(i_div_ratio[0]), .Y(n7) );
  OAI2B2X1M U21 ( .A1N(i_div_ratio[1]), .A0(n7), .B0(div_ratio[1]), .B1(n7), 
        .Y(n16) );
  CLKXOR2X2M U22 ( .A(i_div_ratio[2]), .B(div_ratio[2]), .Y(n9) );
  CLKXOR2X2M U23 ( .A(i_div_ratio[3]), .B(div_ratio[3]), .Y(n8) );
  NOR2X1M U24 ( .A(n9), .B(n8), .Y(n15) );
  CLKXOR2X2M U25 ( .A(i_div_ratio[4]), .B(div_ratio[4]), .Y(n13) );
  CLKXOR2X2M U26 ( .A(i_div_ratio[5]), .B(div_ratio[5]), .Y(n12) );
  CLKXOR2X2M U27 ( .A(i_div_ratio[6]), .B(div_ratio[6]), .Y(n11) );
  CLKXOR2X2M U28 ( .A(i_div_ratio[7]), .B(div_ratio[7]), .Y(n10) );
  NOR4X1M U29 ( .A(n13), .B(n12), .C(n11), .D(n10), .Y(n14) );
  NAND4X1M U30 ( .A(n17), .B(n16), .C(n15), .D(n14), .Y(N9) );
  OAI2BB2X1M U31 ( .B0(N0), .B1(n18), .A0N(N18), .A1N(n19), .Y(n33) );
  OAI2BB2X1M U32 ( .B0(N0), .B1(n20), .A0N(N19), .A1N(n19), .Y(n32) );
  OAI2BB2X1M U33 ( .B0(N0), .B1(n21), .A0N(N20), .A1N(n19), .Y(n31) );
  OAI2BB2X1M U34 ( .B0(N0), .B1(n22), .A0N(N21), .A1N(n19), .Y(n30) );
  OAI2BB2X1M U35 ( .B0(N0), .B1(n23), .A0N(N22), .A1N(n19), .Y(n29) );
  OAI2BB2X1M U36 ( .B0(N0), .B1(n34), .A0N(N23), .A1N(n19), .Y(n28) );
  OAI2BB2X1M U37 ( .B0(N0), .B1(n35), .A0N(N24), .A1N(n19), .Y(n27) );
  OAI2BB2X1M U38 ( .B0(N0), .B1(n36), .A0N(N25), .A1N(n19), .Y(n26) );
  NOR2X1M U39 ( .A(n37), .B(n38), .Y(n19) );
  MXI2X1M U40 ( .A(n39), .B(n40), .S0(flag), .Y(n25) );
  NOR2X1M U41 ( .A(n41), .B(n37), .Y(n40) );
  AOI21X1M U42 ( .A0(n42), .A1(n43), .B0(N9), .Y(n41) );
  NAND4X1M U43 ( .A(n42), .B(N0), .C(n43), .D(n44), .Y(n39) );
  MXI2X1M U44 ( .A(n45), .B(n46), .S0(clk_div), .Y(n24) );
  CLKNAND2X2M U45 ( .A(n46), .B(n44), .Y(n45) );
  AND2X1M U46 ( .A(n38), .B(N0), .Y(n46) );
  NAND3BX1M U47 ( .AN(n42), .B(n43), .C(n44), .Y(n38) );
  CLKINVX1M U48 ( .A(N9), .Y(n44) );
  NAND3BX1M U49 ( .AN(i_div_ratio[0]), .B(n47), .C(n48), .Y(n43) );
  MXI2X1M U50 ( .A(n49), .B(n50), .S0(flag), .Y(n42) );
  CLKNAND2X2M U51 ( .A(n48), .B(n47), .Y(n50) );
  AND4X1M U52 ( .A(n51), .B(n52), .C(n53), .D(n54), .Y(n47) );
  CLKXOR2X2M U53 ( .A(n22), .B(half_toggle[3]), .Y(n54) );
  CLKINVX1M U54 ( .A(counter[3]), .Y(n22) );
  CLKXOR2X2M U55 ( .A(n23), .B(half_toggle[4]), .Y(n53) );
  CLKINVX1M U56 ( .A(counter[4]), .Y(n23) );
  CLKXOR2X2M U57 ( .A(n34), .B(half_toggle[5]), .Y(n52) );
  CLKINVX1M U58 ( .A(counter[5]), .Y(n34) );
  CLKXOR2X2M U59 ( .A(n35), .B(half_toggle[6]), .Y(n51) );
  CLKINVX1M U60 ( .A(counter[6]), .Y(n35) );
  AND4X1M U61 ( .A(n55), .B(n56), .C(n57), .D(n58), .Y(n48) );
  CLKXOR2X2M U62 ( .A(n18), .B(half_toggle[0]), .Y(n58) );
  CLKINVX1M U63 ( .A(counter[0]), .Y(n18) );
  CLKXOR2X2M U64 ( .A(n20), .B(half_toggle[1]), .Y(n57) );
  CLKINVX1M U65 ( .A(counter[1]), .Y(n20) );
  CLKXOR2X2M U66 ( .A(n21), .B(half_toggle[2]), .Y(n56) );
  CLKINVX1M U67 ( .A(counter[2]), .Y(n21) );
  CLKXOR2X2M U68 ( .A(n36), .B(half_toggle[7]), .Y(n55) );
  CLKINVX1M U69 ( .A(counter[7]), .Y(n36) );
  CLKNAND2X2M U70 ( .A(n59), .B(n60), .Y(n49) );
  NOR4X1M U71 ( .A(n61), .B(n62), .C(n63), .D(n64), .Y(n60) );
  CLKXOR2X2M U72 ( .A(half_toggle_p1[3]), .B(counter[3]), .Y(n64) );
  CLKXOR2X2M U73 ( .A(half_toggle_p1[2]), .B(counter[2]), .Y(n63) );
  CLKXOR2X2M U74 ( .A(half_toggle_p1[1]), .B(counter[1]), .Y(n62) );
  CLKXOR2X2M U75 ( .A(half_toggle_p1[0]), .B(counter[0]), .Y(n61) );
  NOR4X1M U76 ( .A(n65), .B(n66), .C(n67), .D(n68), .Y(n59) );
  CLKXOR2X2M U77 ( .A(half_toggle_p1[7]), .B(counter[7]), .Y(n68) );
  CLKXOR2X2M U78 ( .A(half_toggle_p1[6]), .B(counter[6]), .Y(n67) );
  CLKXOR2X2M U79 ( .A(half_toggle_p1[5]), .B(counter[5]), .Y(n66) );
  CLKXOR2X2M U80 ( .A(half_toggle_p1[4]), .B(counter[4]), .Y(n65) );
  OAI2BB1X1M U81 ( .A0N(n69), .A1N(n70), .B0(i_clk_en), .Y(n37) );
  NOR4X1M U82 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n70) );
  NOR3X1M U83 ( .A(i_div_ratio[1]), .B(i_div_ratio[3]), .C(i_div_ratio[2]), 
        .Y(n69) );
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
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module clk_div_DIV_RATIO8_1 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, clk_div, flag, N9, N18, N19, N20, N21, N22, N23, N24, N25, n1, n2,
         n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80;
  wire   [7:0] half_toggle;
  wire   [7:0] half_toggle_p1;
  wire   [7:0] div_ratio;
  wire   [7:0] counter;

  clk_div_DIV_RATIO8_1_DW01_inc_0 add_58 ( .A(counter), .SUM({N25, N24, N23, 
        N22, N21, N20, N19, N18}) );
  clk_div_DIV_RATIO8_1_DW01_inc_1 add_21 ( .A(half_toggle), .SUM(
        half_toggle_p1) );
  DFFRQX2M clk_div_reg ( .D(n80), .CK(i_ref_clk), .RN(i_rst_n), .Q(clk_div) );
  DFFRQX2M \div_ratio_reg[1]  ( .D(i_div_ratio[1]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[1]) );
  DFFRQX2M flag_reg ( .D(n79), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M \div_ratio_reg[7]  ( .D(i_div_ratio[7]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[7]) );
  DFFRQX2M \div_ratio_reg[6]  ( .D(i_div_ratio[6]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[6]) );
  DFFRQX2M \div_ratio_reg[5]  ( .D(i_div_ratio[5]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[5]) );
  DFFRQX2M \div_ratio_reg[4]  ( .D(i_div_ratio[4]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[4]) );
  DFFRQX2M \div_ratio_reg[3]  ( .D(i_div_ratio[3]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[3]) );
  DFFRQX2M \div_ratio_reg[2]  ( .D(i_div_ratio[2]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[2]) );
  DFFRQX2M \div_ratio_reg[0]  ( .D(i_div_ratio[0]), .CK(i_ref_clk), .RN(
        i_rst_n), .Q(div_ratio[0]) );
  DFFRQX2M \counter_reg[7]  ( .D(n78), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]) );
  DFFRQX2M \counter_reg[0]  ( .D(n71), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]) );
  DFFRQX2M \counter_reg[6]  ( .D(n77), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]) );
  DFFRQX2M \counter_reg[5]  ( .D(n76), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]) );
  DFFRQX2M \counter_reg[4]  ( .D(n75), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]) );
  DFFRQX2M \counter_reg[3]  ( .D(n74), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]) );
  DFFRQX2M \counter_reg[2]  ( .D(n73), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[1]  ( .D(n72), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  MX2X2M U3 ( .A(i_ref_clk), .B(clk_div), .S0(N0), .Y(o_div_clk) );
  INVX2M U4 ( .A(n37), .Y(N0) );
  OR2X2M U5 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  CLKINVX1M U6 ( .A(i_div_ratio[1]), .Y(half_toggle[0]) );
  OAI2BB1X1M U7 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(
        half_toggle[1]) );
  OR2X1M U8 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U9 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(half_toggle[2])
         );
  OR2X1M U10 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  OAI2BB1X1M U11 ( .A0N(n2), .A1N(i_div_ratio[4]), .B0(n3), .Y(half_toggle[3])
         );
  OR2X1M U12 ( .A(n3), .B(i_div_ratio[5]), .Y(n4) );
  OAI2BB1X1M U13 ( .A0N(n3), .A1N(i_div_ratio[5]), .B0(n4), .Y(half_toggle[4])
         );
  XNOR2X1M U14 ( .A(i_div_ratio[6]), .B(n4), .Y(half_toggle[5]) );
  NOR3X1M U15 ( .A(i_div_ratio[6]), .B(i_div_ratio[7]), .C(n4), .Y(
        half_toggle[7]) );
  OAI21X1M U16 ( .A0(i_div_ratio[6]), .A1(n4), .B0(i_div_ratio[7]), .Y(n5) );
  NAND2BX1M U17 ( .AN(half_toggle[7]), .B(n5), .Y(half_toggle[6]) );
  NOR2BX1M U18 ( .AN(i_div_ratio[0]), .B(div_ratio[0]), .Y(n6) );
  OAI2B2X1M U19 ( .A1N(div_ratio[1]), .A0(n6), .B0(i_div_ratio[1]), .B1(n6), 
        .Y(n17) );
  NOR2BX1M U20 ( .AN(div_ratio[0]), .B(i_div_ratio[0]), .Y(n7) );
  OAI2B2X1M U21 ( .A1N(i_div_ratio[1]), .A0(n7), .B0(div_ratio[1]), .B1(n7), 
        .Y(n16) );
  CLKXOR2X2M U22 ( .A(i_div_ratio[2]), .B(div_ratio[2]), .Y(n9) );
  CLKXOR2X2M U23 ( .A(i_div_ratio[3]), .B(div_ratio[3]), .Y(n8) );
  NOR2X1M U24 ( .A(n9), .B(n8), .Y(n15) );
  CLKXOR2X2M U25 ( .A(i_div_ratio[4]), .B(div_ratio[4]), .Y(n13) );
  CLKXOR2X2M U26 ( .A(i_div_ratio[5]), .B(div_ratio[5]), .Y(n12) );
  CLKXOR2X2M U27 ( .A(i_div_ratio[6]), .B(div_ratio[6]), .Y(n11) );
  CLKXOR2X2M U28 ( .A(i_div_ratio[7]), .B(div_ratio[7]), .Y(n10) );
  NOR4X1M U29 ( .A(n13), .B(n12), .C(n11), .D(n10), .Y(n14) );
  NAND4X1M U30 ( .A(n17), .B(n16), .C(n15), .D(n14), .Y(N9) );
  OAI2BB2X1M U31 ( .B0(N0), .B1(n18), .A0N(N18), .A1N(n19), .Y(n71) );
  OAI2BB2X1M U32 ( .B0(N0), .B1(n20), .A0N(N19), .A1N(n19), .Y(n72) );
  OAI2BB2X1M U33 ( .B0(N0), .B1(n21), .A0N(N20), .A1N(n19), .Y(n73) );
  OAI2BB2X1M U34 ( .B0(N0), .B1(n22), .A0N(N21), .A1N(n19), .Y(n74) );
  OAI2BB2X1M U35 ( .B0(N0), .B1(n23), .A0N(N22), .A1N(n19), .Y(n75) );
  OAI2BB2X1M U36 ( .B0(N0), .B1(n34), .A0N(N23), .A1N(n19), .Y(n76) );
  OAI2BB2X1M U37 ( .B0(N0), .B1(n35), .A0N(N24), .A1N(n19), .Y(n77) );
  OAI2BB2X1M U38 ( .B0(N0), .B1(n36), .A0N(N25), .A1N(n19), .Y(n78) );
  NOR2X1M U39 ( .A(n37), .B(n38), .Y(n19) );
  MXI2X1M U40 ( .A(n39), .B(n40), .S0(flag), .Y(n79) );
  NOR2X1M U41 ( .A(n41), .B(n37), .Y(n40) );
  AOI21X1M U42 ( .A0(n42), .A1(n43), .B0(N9), .Y(n41) );
  NAND4X1M U43 ( .A(n42), .B(N0), .C(n43), .D(n44), .Y(n39) );
  MXI2X1M U44 ( .A(n45), .B(n46), .S0(clk_div), .Y(n80) );
  CLKNAND2X2M U45 ( .A(n46), .B(n44), .Y(n45) );
  AND2X1M U46 ( .A(n38), .B(N0), .Y(n46) );
  NAND3BX1M U47 ( .AN(n42), .B(n43), .C(n44), .Y(n38) );
  CLKINVX1M U48 ( .A(N9), .Y(n44) );
  NAND3BX1M U49 ( .AN(i_div_ratio[0]), .B(n47), .C(n48), .Y(n43) );
  MXI2X1M U50 ( .A(n49), .B(n50), .S0(flag), .Y(n42) );
  CLKNAND2X2M U51 ( .A(n48), .B(n47), .Y(n50) );
  AND4X1M U52 ( .A(n51), .B(n52), .C(n53), .D(n54), .Y(n47) );
  CLKXOR2X2M U53 ( .A(n22), .B(half_toggle[3]), .Y(n54) );
  CLKINVX1M U54 ( .A(counter[3]), .Y(n22) );
  CLKXOR2X2M U55 ( .A(n23), .B(half_toggle[4]), .Y(n53) );
  CLKINVX1M U56 ( .A(counter[4]), .Y(n23) );
  CLKXOR2X2M U57 ( .A(n34), .B(half_toggle[5]), .Y(n52) );
  CLKINVX1M U58 ( .A(counter[5]), .Y(n34) );
  CLKXOR2X2M U59 ( .A(n35), .B(half_toggle[6]), .Y(n51) );
  CLKINVX1M U60 ( .A(counter[6]), .Y(n35) );
  AND4X1M U61 ( .A(n55), .B(n56), .C(n57), .D(n58), .Y(n48) );
  CLKXOR2X2M U62 ( .A(n18), .B(half_toggle[0]), .Y(n58) );
  CLKINVX1M U63 ( .A(counter[0]), .Y(n18) );
  CLKXOR2X2M U64 ( .A(n20), .B(half_toggle[1]), .Y(n57) );
  CLKINVX1M U65 ( .A(counter[1]), .Y(n20) );
  CLKXOR2X2M U66 ( .A(n21), .B(half_toggle[2]), .Y(n56) );
  CLKINVX1M U67 ( .A(counter[2]), .Y(n21) );
  CLKXOR2X2M U68 ( .A(n36), .B(half_toggle[7]), .Y(n55) );
  CLKINVX1M U69 ( .A(counter[7]), .Y(n36) );
  CLKNAND2X2M U70 ( .A(n59), .B(n60), .Y(n49) );
  NOR4X1M U71 ( .A(n61), .B(n62), .C(n63), .D(n64), .Y(n60) );
  CLKXOR2X2M U72 ( .A(half_toggle_p1[3]), .B(counter[3]), .Y(n64) );
  CLKXOR2X2M U73 ( .A(half_toggle_p1[2]), .B(counter[2]), .Y(n63) );
  CLKXOR2X2M U74 ( .A(half_toggle_p1[1]), .B(counter[1]), .Y(n62) );
  CLKXOR2X2M U75 ( .A(half_toggle_p1[0]), .B(counter[0]), .Y(n61) );
  NOR4X1M U76 ( .A(n65), .B(n66), .C(n67), .D(n68), .Y(n59) );
  CLKXOR2X2M U77 ( .A(half_toggle_p1[7]), .B(counter[7]), .Y(n68) );
  CLKXOR2X2M U78 ( .A(half_toggle_p1[6]), .B(counter[6]), .Y(n67) );
  CLKXOR2X2M U79 ( .A(half_toggle_p1[5]), .B(counter[5]), .Y(n66) );
  CLKXOR2X2M U80 ( .A(half_toggle_p1[4]), .B(counter[4]), .Y(n65) );
  OAI2BB1X1M U81 ( .A0N(n69), .A1N(n70), .B0(i_clk_en), .Y(n37) );
  NOR4X1M U82 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n70) );
  NOR3X1M U83 ( .A(i_div_ratio[1]), .B(i_div_ratio[3]), .C(i_div_ratio[2]), 
        .Y(n69) );
endmodule


module Prescale_mux_DIV_RATIO8 ( Prescale, div_ratio );
  input [5:0] Prescale;
  output [7:0] div_ratio;
  wire   n5, n6, n7, n8, n9, n14, n15, n16, n17;

  INVX2M U3 ( .A(1'b1), .Y(div_ratio[4]) );
  INVX2M U5 ( .A(1'b1), .Y(div_ratio[5]) );
  INVX2M U7 ( .A(1'b1), .Y(div_ratio[6]) );
  INVX2M U9 ( .A(1'b1), .Y(div_ratio[7]) );
  NAND4BX1M U11 ( .AN(Prescale[4]), .B(Prescale[3]), .C(n15), .D(n14), .Y(n6)
         );
  NAND4BX1M U12 ( .AN(Prescale[3]), .B(Prescale[4]), .C(n15), .D(n14), .Y(n7)
         );
  NOR3X2M U13 ( .A(n7), .B(Prescale[1]), .C(Prescale[0]), .Y(div_ratio[1]) );
  NOR3X2M U14 ( .A(n6), .B(Prescale[1]), .C(Prescale[0]), .Y(div_ratio[2]) );
  NOR4X1M U15 ( .A(n5), .B(Prescale[3]), .C(Prescale[5]), .D(Prescale[4]), .Y(
        div_ratio[3]) );
  NAND3X2M U16 ( .A(n17), .B(n16), .C(Prescale[2]), .Y(n5) );
  OAI211X2M U17 ( .A0(n8), .A1(n9), .B0(n17), .C0(n16), .Y(div_ratio[0]) );
  NAND2X2M U18 ( .A(n7), .B(n6), .Y(n9) );
  NOR4X1M U19 ( .A(Prescale[5]), .B(Prescale[4]), .C(Prescale[3]), .D(n15), 
        .Y(n8) );
  INVX2M U20 ( .A(Prescale[1]), .Y(n16) );
  INVX2M U21 ( .A(Prescale[0]), .Y(n17) );
  INVX2M U22 ( .A(Prescale[2]), .Y(n15) );
  INVX2M U23 ( .A(Prescale[5]), .Y(n14) );
endmodule


module SYS_TOP ( RST_N, REF_CLK, UART_CLK, UART_RX_IN, UART_TX_O, parity_error, 
        framing_error );
  input RST_N, REF_CLK, UART_CLK, UART_RX_IN;
  output UART_TX_O, parity_error, framing_error;
  wire   rst_d1, rst_d2, alu_out_valid, rd_data_valid, rx_data_valid,
         fifo_full, gate_en, alu_en, w_en, r_en, tx_data_valid, clk_div_en,
         gated_clk, tx_clk, rd_inc, fifo_empty, busy,
         before_sync_rx_data_valid, rx_clk, n1, n2, n3, n4, n5, n6, n7;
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

  RST_SYNC_NUM_STAGES2_0 rst_sync_d1 ( .CLK(REF_CLK), .RST(RST_N), .SYNC_RST(
        rst_d1) );
  RST_SYNC_NUM_STAGES2_1 rst_sync_d2 ( .CLK(UART_CLK), .RST(RST_N), .SYNC_RST(
        rst_d2) );
  SYS_CTRL_ALU_OUT_WIDTH16_ALU_FUNC_WIDTH4_ADDR_WIDTH4_DATA_WIDTH8 ctrl_sys ( 
        .CLK(REF_CLK), .RST(n6), .ALU_OUT(alu_out), .OUT_Valid(alu_out_valid), 
        .RdData(rd_data), .RdData_Valid(rd_data_valid), .RX_P_DATA(rx_p_data), 
        .RX_D_VLD(rx_data_valid), .FIFO_FULL(fifo_full), .CLK_EN(gate_en), 
        .ALU_FUN(alu_func), .ALU_EN(alu_en), .Address(reg_addr), .WrEn(w_en), 
        .RdEn(r_en), .WrData(wr_data), .TX_P_DATA(tx_p_data), .TX_D_VLD(
        tx_data_valid), .clk_div_en(clk_div_en) );
  RegisterFile_ADDR_WIDTH4_DATA_WIDTH8 reg_file ( .CLK(REF_CLK), .RST(n6), 
        .RdEn(r_en), .WrEn(w_en), .Address({reg_addr[3:2], n3, n2}), .WrData(
        wr_data), .RdData(rd_data), .RdData_Valid(rd_data_valid), .REG0(
        alu_op_A), .REG1(alu_op_B), .REG2(uart_config), .REG3(div_ratio) );
  ALU_FUNC_WIDTH4_DATA_WIDTH8 alu ( .CLK(gated_clk), .RST(n6), .A(alu_op_A), 
        .B(alu_op_B), .ALU_FUN(alu_func), .Enable(alu_en), .ALU_OUT(alu_out), 
        .OUT_VALID(alu_out_valid) );
  CLK_GATE clk_gating ( .CLK_EN(gate_en), .CLK(REF_CLK), .GATED_CLK(gated_clk)
         );
  ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH4_NUM_STAGES2 async_fifo ( .W_CLK(REF_CLK), 
        .W_RST(n6), .W_INC(tx_data_valid), .R_CLK(tx_clk), .R_RST(n4), .R_INC(
        rd_inc), .WR_DATA(tx_p_data), .EMPTY(fifo_empty), .FULL(fifo_full), 
        .RD_DATA(fifo_rd_data) );
  PULSE_GEN pulse_gen ( .CLK(tx_clk), .RST(n4), .LVL_SIG(busy), .PULSE_SIG(
        rd_inc) );
  DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 data_sync ( .CLK(REF_CLK), .RST(n6), 
        .bus_enable(before_sync_rx_data_valid), .unsync_bus(unsync_rx_p_data), 
        .enable_pulse(rx_data_valid), .sync_bus(rx_p_data) );
  UART_TOP_DATA_WIDTH8 uart ( .RST(n4), .TX_CLK(tx_clk), .TX_IN_P(fifo_rd_data), .TX_IN_V(n1), .RX_CLK(rx_clk), .RX_IN_S(UART_RX_IN), .UART_CONFIG(
        uart_config), .TX_OUT_S(UART_TX_O), .TX_OUT_V(busy), .RX_OUT_P(
        unsync_rx_p_data), .RX_OUT_V(before_sync_rx_data_valid), 
        .Parity_Error(parity_error), .Stop_Error(framing_error) );
  clk_div_DIV_RATIO8_0 tx_clk_div ( .i_ref_clk(UART_CLK), .i_rst_n(n4), 
        .i_clk_en(clk_div_en), .i_div_ratio(div_ratio), .o_div_clk(tx_clk) );
  clk_div_DIV_RATIO8_1 rx_clk_div ( .i_ref_clk(UART_CLK), .i_rst_n(n4), 
        .i_clk_en(clk_div_en), .i_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 
        rx_div_ratio[3:0]}), .o_div_clk(rx_clk) );
  Prescale_mux_DIV_RATIO8 prescale_mux ( .Prescale(uart_config[7:2]), 
        .div_ratio({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, rx_div_ratio[3:0]})
         );
  INVX4M U2 ( .A(n7), .Y(n6) );
  BUFX2M U3 ( .A(reg_addr[1]), .Y(n3) );
  BUFX2M U4 ( .A(reg_addr[0]), .Y(n2) );
  INVX2M U5 ( .A(fifo_empty), .Y(n1) );
  INVX2M U6 ( .A(rst_d1), .Y(n7) );
  INVX4M U7 ( .A(n5), .Y(n4) );
  INVX2M U8 ( .A(rst_d2), .Y(n5) );
endmodule

