/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP5-8
// Date      : Tue Apr 14 13:30:04 2026
/////////////////////////////////////////////////////////////


module clk_gen ( clk, p_clk, n_clk );
  input clk;
  output p_clk, n_clk;
  wire   clk;
  assign p_clk = clk;

  INVX0_RVT U1 ( .A(clk), .Y(n_clk) );
endmodule


module cisc ( VDD, VSS, reset, clk, mem_data_in, mem_data_out, mem_data1, 
        mem_data2 );
  output [7:0] mem_data_in;
  output [7:0] mem_data_out;
  output [7:0] mem_data1;
  output [7:0] mem_data2;
  input VDD, VSS, reset, clk;
  wire   sig_n_clk, sig_p_clk, \mem1/temp , n201, n202, n203, n204, n205, n206,
         n207, n208, n209, n210, n211, n212, n213, n214, n215, n216, n217,
         n218, n219, n220, n221, n222, n223, n224, n225, n226, n227, n228,
         n229, n230, n231, n232, n233, n234, n235, n236, n237, n238, n239,
         n240, n241, n242, n243, n244, n245, n246, n247, n248, n249, n250,
         n251, n252, n253, n254, n255, n256, n257, n258, n259, n260, n261,
         n262, n263, n264, n265, n266, n267, n268, n269, n270, n271, n272,
         n273, n274, n275, n276, n277, n278, n279, n280, n281, n282, n283,
         n284, n285, n286, n287, n288, n289, n290, n291, n293, n295, n297,
         n298, n300, n301, n302, n304, n306, n308, n310, n314, n315, n316,
         n317, n319, n321, n322, n323, n324, n325, n326, n327, n328, n329,
         n331, n332, n334, n337, n338, n339, n340, n341, n342, n343, n344,
         n345, n346, n347, n348, n349, n350, n351, n353, n355, n356, n357,
         n358, n359, n360, n361, n362, n363, n364, n365, n366, n367, n368,
         n369, n370, n371, n372, n373, n374, n375, n376, n377, n378, n379,
         n380, n381, n382, n383, n384, n385, n386, n387, n388, n389, n390,
         n391, n392, n393, n394, n395, n396, n397, n398, n399, n400, n401,
         n402, n403, n404, n407, n408, n409, n410, n411, n412, n413, n414,
         n415, n416, n417, n418, n419, n421, n422, n423, n424, n425, n428,
         n429, n430, n431, n432, n433, n434, n435, n437, n438, n439, n440,
         n441, n442, n443, n444, n445, n446, n447, n448, n449, n450, n451,
         n452, n453, n454, n455, n456, n457, n458, n459, n460, n461, n462,
         n463, n464, n465, n467, n468, n469, n470, n471, n472, n473, n474,
         n475, n476, n477, n478, n479, n480, n481, n482, n483, n484, n485,
         n486, n487, n488, n489, n490, n491, n492, n493, n494, n495, n496,
         n497, n498, n499, n500, n501, n502, n503, n504, n505, n506, n507,
         n508, n509, n510, n511, n512, n513, n514, n515, n516, n517, n518,
         n519, n520, n521, n522, n523, n524, n525, n526, n527, n528, n529,
         n530, n531, n532, n533, n534, n535, n536, n537, n538, n539, n540,
         n541, n542, n543, n544, n545, n546, n547, n548, n549, n550, n551,
         n552, n553, n554, n555, n556, n557, n558, n559, n560, n561, n562,
         n563, n564, n565, n566, n567, n568, n569, n570, n571, n573, n574,
         n575, n576, n577, n578, n579, n580, n581, n582, n583, n584, n585,
         n586, n587, n588, n589, n590, n591, n592, n593, n594, n595, n596,
         n597, n598, n599, \mem_data1[0] , \mem_data1[2] , \mem_data1[4] ,
         n605, \mem_data1[6] , \mem_data1[5] , \mem_data1[7] , n610, n611,
         n612, n613, n614, n617, n619, n621, n622, n624, n626, n627, n628,
         n630, \mem_data1[1] , n632, n633, n634, n635, n636, n637, n638, n639,
         n640, n641;
  wire   [7:0] \mem1/xn ;
  wire   [7:0] \mem1/xn1 ;
  wire   [7:0] \mem1/n ;
  wire   [7:0] \mem1/last_n ;
  wire   [7:0] \mem1/one ;
  wire   [7:0] \mem1/tmp ;
  wire   [2:0] \top_mc1/sig_nstate ;
  wire   [2:0] \top_mc1/sig_state_out ;
  wire   [7:0] \top_mc1/sig_mdr_out ;
  wire   [7:0] \top_mc1/sig_ir_out ;
  wire   [4:0] \top_mc1/sig_pc_out ;
  wire   [7:0] \top_mc1/sig_acc_out ;
  assign mem_data1[0] = \mem_data1[0] ;
  assign mem_data_out[0] = \mem_data1[0] ;
  assign mem_data1[2] = \mem_data1[2] ;
  assign mem_data_out[2] = \mem_data1[2] ;
  assign mem_data1[4] = \mem_data1[4] ;
  assign mem_data_out[4] = \mem_data1[4] ;
  assign mem_data_out[3] = n605;
  assign mem_data1[3] = n605;
  assign mem_data1[6] = \mem_data1[6] ;
  assign mem_data_out[6] = \mem_data1[6] ;
  assign mem_data1[5] = \mem_data1[5] ;
  assign mem_data_out[5] = \mem_data1[5] ;
  assign mem_data1[7] = \mem_data1[7] ;
  assign mem_data_out[7] = \mem_data1[7] ;
  assign mem_data_out[1] = \mem_data1[1] ;
  assign mem_data1[1] = \mem_data1[1] ;

  DFFASX1_LVT \top_mc1/state1/state_out_reg[2]  ( .D(1'b0), .CLK(sig_p_clk), 
        .SETB(n315), .Q(\top_mc1/sig_state_out [2]), .QN(n598) );
  DFFARX1_LVT \top_mc1/state1/state_out_reg[0]  ( .D(\top_mc1/sig_nstate [0]), 
        .CLK(sig_p_clk), .RSTB(n610), .Q(\top_mc1/sig_state_out [0]), .QN(n599) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[7]  ( .D(n254), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_acc_out [7]) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[7]  ( .D(n262), .CLK(sig_p_clk), 
        .RSTB(n610), .Q(\top_mc1/sig_mdr_out [7]), .QN(n594) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[4]  ( .D(n266), .CLK(sig_p_clk), 
        .RSTB(n610), .Q(\top_mc1/sig_mdr_out [4]), .QN(n585) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[5]  ( .D(n265), .CLK(sig_p_clk), 
        .RSTB(n610), .Q(\top_mc1/sig_mdr_out [5]), .QN(n592) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[6]  ( .D(n264), .CLK(sig_p_clk), 
        .RSTB(n610), .Q(\top_mc1/sig_mdr_out [6]), .QN(n584) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[1]  ( .D(n260), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_acc_out [1]), .QN(n589) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[3]  ( .D(n258), .CLK(sig_p_clk), 
        .RSTB(n610), .Q(\top_mc1/sig_acc_out [3]), .QN(n590) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[2]  ( .D(n259), .CLK(sig_p_clk), 
        .RSTB(n314), .Q(\top_mc1/sig_acc_out [2]), .QN(n591) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[4]  ( .D(n257), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_acc_out [4]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[5]  ( .D(n256), .CLK(sig_p_clk), 
        .RSTB(n314), .Q(\top_mc1/sig_acc_out [5]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[6]  ( .D(n255), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_acc_out [6]) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[0]  ( .D(n263), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_mdr_out [0]), .QN(n596) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[1]  ( .D(n269), .CLK(sig_p_clk), 
        .RSTB(n610), .Q(\top_mc1/sig_mdr_out [1]) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[2]  ( .D(n268), .CLK(sig_p_clk), 
        .RSTB(n314), .Q(\top_mc1/sig_mdr_out [2]) );
  DFFARX1_HVT \mem1/temp_reg  ( .D(1'b1), .CLK(sig_n_clk), .RSTB(n610), .Q(
        \mem1/temp ), .QN(n593) );
  DFFASX1_RVT R_2 ( .D(n497), .CLK(sig_p_clk), .SETB(n314), .Q(n370) );
  DFFX1_RVT \mem1/xn_reg[1]  ( .D(n207), .CLK(sig_n_clk), .Q(\mem1/xn [1]) );
  DFFX1_RVT \mem1/xn1_reg[1]  ( .D(n246), .CLK(sig_n_clk), .Q(\mem1/xn1 [1])
         );
  DFFARX1_RVT R_3 ( .D(n496), .CLK(sig_p_clk), .RSTB(n315), .Q(n369) );
  DFFASX1_RVT R_1 ( .D(n498), .CLK(sig_p_clk), .SETB(n315), .Q(n371) );
  DFFARX1_RVT R_0 ( .D(n253), .CLK(sig_p_clk), .RSTB(n315), .Q(n372) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[2]  ( .D(n275), .CLK(sig_p_clk), .RSTB(
        n610), .Q(\top_mc1/sig_ir_out [2]), .QN(n317) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[2]  ( .D(n250), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_pc_out [2]), .QN(n377) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[5]  ( .D(n272), .CLK(sig_p_clk), .RSTB(
        n315), .Q(\top_mc1/sig_ir_out [5]), .QN(n586) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[4]  ( .D(n248), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_pc_out [4]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[0]  ( .D(n261), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_acc_out [0]), .QN(n588) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[0]  ( .D(n277), .CLK(sig_p_clk), .RSTB(
        n314), .Q(\top_mc1/sig_ir_out [0]) );
  MUX21X1_HVT U305 ( .A1(mem_data2[7]), .A2(\top_mc1/sig_ir_out [7]), .S0(n574), .Y(n270) );
  MUX21X1_HVT U306 ( .A1(mem_data2[3]), .A2(\top_mc1/sig_ir_out [3]), .S0(n574), .Y(n274) );
  MUX21X1_HVT U307 ( .A1(mem_data2[4]), .A2(\top_mc1/sig_ir_out [4]), .S0(n574), .Y(n273) );
  XOR3X1_HVT U312 ( .A1(\top_mc1/sig_mdr_out [4]), .A2(
        \top_mc1/sig_acc_out [4]), .A3(n485), .Y(n491) );
  XOR3X1_RVT U313 ( .A1(\top_mc1/sig_mdr_out [6]), .A2(
        \top_mc1/sig_acc_out [6]), .A3(n430), .Y(n425) );
  MUX21X1_HVT U318 ( .A1(n583), .A2(\top_mc1/sig_ir_out [5]), .S0(
        \top_mc1/sig_acc_out [0]), .Y(n449) );
  XOR3X1_HVT U319 ( .A1(\top_mc1/sig_acc_out [1]), .A2(
        \top_mc1/sig_mdr_out [1]), .A3(n290), .Y(n467) );
  AND2X1_HVT U320 ( .A1(n451), .A2(n450), .Y(n452) );
  INVX0_RVT U321 ( .A(n450), .Y(n290) );
  MUX21X1_HVT U327 ( .A1(n557), .A2(n463), .S0(\top_mc1/sig_pc_out [2]), .Y(
        n464) );
  OR2X1_RVT U332 ( .A1(n582), .A2(n316), .Y(n326) );
  AND2X1_RVT U335 ( .A1(n582), .A2(mem_data2[7]), .Y(mem_data_in[7]) );
  AND2X1_RVT U336 ( .A1(n582), .A2(mem_data2[3]), .Y(mem_data_in[3]) );
  AND2X1_RVT U337 ( .A1(n582), .A2(mem_data2[4]), .Y(mem_data_in[4]) );
  AND2X1_RVT U338 ( .A1(n582), .A2(mem_data2[6]), .Y(mem_data_in[6]) );
  AND2X1_RVT U339 ( .A1(n582), .A2(mem_data2[5]), .Y(mem_data_in[5]) );
  AND2X1_RVT U340 ( .A1(n582), .A2(mem_data2[1]), .Y(mem_data_in[1]) );
  AND2X1_RVT U341 ( .A1(n582), .A2(mem_data2[0]), .Y(mem_data_in[0]) );
  AND2X1_RVT U342 ( .A1(n582), .A2(mem_data2[2]), .Y(mem_data_in[2]) );
  AO22X1_RVT U345 ( .A1(\top_mc1/sig_mdr_out [6]), .A2(
        \top_mc1/sig_acc_out [6]), .A3(n430), .A4(n288), .Y(n432) );
  OR2X1_RVT U346 ( .A1(\top_mc1/sig_acc_out [6]), .A2(\top_mc1/sig_mdr_out [6]), .Y(n288) );
  AO22X1_RVT U347 ( .A1(\top_mc1/sig_acc_out [1]), .A2(
        \top_mc1/sig_mdr_out [1]), .A3(n290), .A4(n289), .Y(n472) );
  OR2X1_RVT U348 ( .A1(\top_mc1/sig_mdr_out [1]), .A2(\top_mc1/sig_acc_out [1]), .Y(n289) );
  NAND2X0_RVT U349 ( .A1(\top_mc1/sig_mdr_out [0]), .A2(
        \top_mc1/sig_acc_out [0]), .Y(n450) );
  OR2X1_RVT U351 ( .A1(\top_mc1/sig_acc_out [4]), .A2(\top_mc1/sig_mdr_out [4]), .Y(n291) );
  NAND2X0_RVT U356 ( .A1(n297), .A2(n295), .Y(n266) );
  NAND2X0_RVT U357 ( .A1(mem_data2[4]), .A2(n293), .Y(n295) );
  NAND2X0_RVT U359 ( .A1(n300), .A2(n298), .Y(n262) );
  NAND2X0_RVT U360 ( .A1(mem_data2[7]), .A2(n293), .Y(n298) );
  AO22X1_LVT U369 ( .A1(n569), .A2(\mem_data1[1] ), .A3(n568), .A4(
        \mem1/xn1 [1]), .Y(n246) );
  AO22X1_LVT U371 ( .A1(n571), .A2(\mem_data1[1] ), .A3(n570), .A4(
        \mem1/xn [1]), .Y(n207) );
  MUX21X1_LVT U390 ( .A1(\top_mc1/sig_ir_out [2]), .A2(\top_mc1/sig_pc_out [2]), .S0(n347), .Y(n387) );
  AND2X1_RVT U445 ( .A1(n526), .A2(\top_mc1/sig_acc_out [0]), .Y(
        \mem_data1[0] ) );
  AND2X1_RVT U446 ( .A1(n462), .A2(n461), .Y(n564) );
  OR2X1_LVT U447 ( .A1(\top_mc1/sig_ir_out [5]), .A2(reset), .Y(n310) );
  NAND2X0_RVT U453 ( .A1(n462), .A2(n456), .Y(n563) );
  OR2X1_RVT U455 ( .A1(reset), .A2(\mem1/temp ), .Y(n308) );
  IBUFFX4_HVT U456 ( .A(n540), .Y(n301) );
  AND2X1_HVT U458 ( .A1(n586), .A2(\top_mc1/sig_ir_out [6]), .Y(n492) );
  NAND2X0_HVT U459 ( .A1(n576), .A2(n575), .Y(\top_mc1/sig_nstate [0]) );
  AND2X2_LVT U462 ( .A1(n376), .A2(n348), .Y(n537) );
  INVX0_HVT U468 ( .A(n456), .Y(n457) );
  INVX0_HVT U472 ( .A(reset), .Y(n314) );
  NAND3X0_RVT U476 ( .A1(n586), .A2(\top_mc1/sig_acc_out [5]), .A3(
        \top_mc1/sig_mdr_out [5]), .Y(n437) );
  INVX0_LVT U479 ( .A(n366), .Y(n442) );
  INVX0_HVT U480 ( .A(n253), .Y(n587) );
  NAND2X0_RVT U481 ( .A1(n556), .A2(n555), .Y(n248) );
  NAND2X0_RVT U482 ( .A1(n561), .A2(n560), .Y(n249) );
  NAND2X0_RVT U483 ( .A1(n545), .A2(n544), .Y(n252) );
  NAND2X0_RVT U486 ( .A1(n567), .A2(n566), .Y(n251) );
  OA21X1_RVT U488 ( .A1(\top_mc1/sig_pc_out [0]), .A2(n564), .A3(n563), .Y(
        n542) );
  NAND3X0_RVT U489 ( .A1(n476), .A2(n475), .A3(n474), .Y(n539) );
  NAND3X0_RVT U491 ( .A1(n470), .A2(n469), .A3(n468), .Y(n536) );
  NAND2X0_RVT U492 ( .A1(n492), .A2(n473), .Y(n475) );
  NAND2X0_RVT U493 ( .A1(n492), .A2(n467), .Y(n469) );
  NAND4X0_RVT U494 ( .A1(n550), .A2(n455), .A3(n454), .A4(n453), .Y(n484) );
  NAND2X0_RVT U496 ( .A1(n488), .A2(n594), .Y(n434) );
  NAND2X0_RVT U497 ( .A1(n488), .A2(n592), .Y(n439) );
  NAND3X0_RVT U499 ( .A1(n591), .A2(\top_mc1/sig_mdr_out [2]), .A3(n583), .Y(
        n474) );
  NAND3X0_RVT U500 ( .A1(n586), .A2(\top_mc1/sig_acc_out [7]), .A3(
        \top_mc1/sig_mdr_out [7]), .Y(n428) );
  MUX21X1_HVT U504 ( .A1(n554), .A2(n553), .S0(\top_mc1/sig_pc_out [4]), .Y(
        n556) );
  MUX21X1_HVT U505 ( .A1(n559), .A2(n558), .S0(\top_mc1/sig_pc_out [3]), .Y(
        n561) );
  OA21X1_RVT U506 ( .A1(n564), .A2(\top_mc1/sig_pc_out [3]), .A3(n558), .Y(
        n553) );
  OA21X1_RVT U507 ( .A1(n564), .A2(\top_mc1/sig_pc_out [2]), .A3(n552), .Y(
        n558) );
  AO22X1_RVT U508 ( .A1(n435), .A2(n434), .A3(n433), .A4(n492), .Y(n493) );
  MUX21X1_RVT U509 ( .A1(\top_mc1/sig_acc_out [6]), .A2(n494), .S0(n550), .Y(
        n255) );
  MUX21X1_RVT U511 ( .A1(\top_mc1/sig_acc_out [5]), .A2(n495), .S0(n550), .Y(
        n256) );
  AO22X1_RVT U512 ( .A1(n425), .A2(n492), .A3(n424), .A4(n423), .Y(n494) );
  AND3X1_RVT U513 ( .A1(n541), .A2(\top_mc1/sig_pc_out [1]), .A3(
        \top_mc1/sig_pc_out [0]), .Y(n557) );
  OA21X1_RVT U514 ( .A1(n564), .A2(\top_mc1/sig_pc_out [1]), .A3(n542), .Y(
        n552) );
  MUX21X1_RVT U516 ( .A1(\top_mc1/sig_acc_out [3]), .A2(n538), .S0(n550), .Y(
        n258) );
  NAND2X0_RVT U518 ( .A1(n565), .A2(\top_mc1/sig_ir_out [3]), .Y(n560) );
  AO22X1_RVT U519 ( .A1(n492), .A2(n441), .A3(n440), .A4(n439), .Y(n495) );
  NAND2X0_RVT U520 ( .A1(n565), .A2(\top_mc1/sig_ir_out [1]), .Y(n544) );
  MUX21X1_RVT U521 ( .A1(\top_mc1/sig_acc_out [4]), .A2(n551), .S0(n550), .Y(
        n257) );
  NOR4X1_RVT U522 ( .A1(n536), .A2(n484), .A3(n539), .A4(n538), .Y(n497) );
  NAND2X0_RVT U524 ( .A1(n565), .A2(\top_mc1/sig_ir_out [0]), .Y(n566) );
  NAND2X0_RVT U526 ( .A1(n576), .A2(mem_data2[4]), .Y(n334) );
  AND2X2_RVT U530 ( .A1(n526), .A2(\top_mc1/sig_acc_out [4]), .Y(
        \mem_data1[4] ) );
  AND2X2_RVT U531 ( .A1(n526), .A2(\top_mc1/sig_acc_out [5]), .Y(
        \mem_data1[5] ) );
  AND2X2_RVT U532 ( .A1(n526), .A2(\top_mc1/sig_acc_out [6]), .Y(
        \mem_data1[6] ) );
  AO22X1_RVT U534 ( .A1(n492), .A2(n491), .A3(n490), .A4(n489), .Y(n551) );
  AND2X2_RVT U535 ( .A1(n526), .A2(\top_mc1/sig_acc_out [7]), .Y(
        \mem_data1[7] ) );
  AND2X2_RVT U536 ( .A1(n526), .A2(\top_mc1/sig_acc_out [2]), .Y(
        \mem_data1[2] ) );
  NAND3X0_RVT U537 ( .A1(n375), .A2(\mem1/one [4]), .A3(n376), .Y(n364) );
  NAND3X0_RVT U540 ( .A1(n375), .A2(\mem1/one [3]), .A3(n376), .Y(n361) );
  OA21X1_RVT U542 ( .A1(\top_mc1/sig_acc_out [0]), .A2(n550), .A3(n484), .Y(
        n261) );
  MUX21X1_RVT U543 ( .A1(\top_mc1/sig_acc_out [1]), .A2(n536), .S0(n550), .Y(
        n260) );
  AND2X2_LVT U544 ( .A1(n376), .A2(n528), .Y(n523) );
  NAND2X0_LVT U548 ( .A1(n398), .A2(n380), .Y(n413) );
  FADDX1_RVT U553 ( .A(\top_mc1/sig_mdr_out [2]), .B(\top_mc1/sig_acc_out [2]), 
        .CI(n472), .CO(n479), .S(n473) );
  INVX0_LVT U554 ( .A(n380), .Y(n396) );
  NAND2X0_RVT U557 ( .A1(n478), .A2(\top_mc1/sig_acc_out [3]), .Y(n483) );
  NAND2X0_RVT U559 ( .A1(n471), .A2(\top_mc1/sig_acc_out [2]), .Y(n476) );
  AO21X1_RVT U564 ( .A1(n583), .A2(\top_mc1/sig_mdr_out [5]), .A3(
        \top_mc1/sig_acc_out [5]), .Y(n438) );
  AO21X1_RVT U565 ( .A1(n583), .A2(\top_mc1/sig_mdr_out [6]), .A3(
        \top_mc1/sig_acc_out [6]), .Y(n422) );
  AO21X1_RVT U567 ( .A1(n583), .A2(\top_mc1/sig_mdr_out [7]), .A3(
        \top_mc1/sig_acc_out [7]), .Y(n429) );
  AO21X1_RVT U568 ( .A1(n583), .A2(\top_mc1/sig_mdr_out [4]), .A3(
        \top_mc1/sig_acc_out [4]), .Y(n487) );
  NAND3X0_LVT U572 ( .A1(n524), .A2(n503), .A3(n409), .Y(n515) );
  AND2X1_LVT U573 ( .A1(n396), .A2(n398), .Y(n409) );
  INVX0_LVT U574 ( .A(n381), .Y(n398) );
  NAND2X0_LVT U575 ( .A1(n410), .A2(n411), .Y(n412) );
  NAND3X0_LVT U579 ( .A1(\top_mc1/sig_ir_out [7]), .A2(\top_mc1/sig_ir_out [6]), .A3(n442), .Y(n456) );
  MUX21X2_LVT U580 ( .A1(\top_mc1/sig_ir_out [3]), .A2(\top_mc1/sig_pc_out [3]), .S0(n366), .Y(n380) );
  AND3X1_LVT U582 ( .A1(n499), .A2(n416), .A3(n319), .Y(n367) );
  AND3X1_LVT U583 ( .A1(n415), .A2(n414), .A3(n515), .Y(n319) );
  OA21X1_LVT U587 ( .A1(n505), .A2(n384), .A3(n399), .Y(n529) );
  NAND2X0_LVT U588 ( .A1(n348), .A2(n409), .Y(n399) );
  OR2X1_LVT U590 ( .A1(n382), .A2(n413), .Y(n516) );
  NAND4X0_LVT U592 ( .A1(n322), .A2(n516), .A3(n407), .A4(n499), .Y(n331) );
  AO21X1_LVT U593 ( .A1(n382), .A2(n530), .A3(n505), .Y(n499) );
  NAND4X0_LVT U595 ( .A1(n327), .A2(n325), .A3(n324), .A4(n323), .Y(n284) );
  NAND2X0_LVT U596 ( .A1(n331), .A2(n582), .Y(n323) );
  AOI22X1_LVT U597 ( .A1(n611), .A2(\mem1/xn [2]), .A3(n523), .A4(
        \mem1/last_n [2]), .Y(n419) );
  AO21X1_LVT U598 ( .A1(n547), .A2(n332), .A3(n546), .Y(n549) );
  AND3X2_LVT U599 ( .A1(n388), .A2(n389), .A3(n376), .Y(n332) );
  OA22X1_LVT U603 ( .A1(n413), .A2(n394), .A3(n505), .A4(n395), .Y(n416) );
  NAND3X0_LVT U604 ( .A1(n342), .A2(n340), .A3(n338), .Y(n282) );
  NAND2X0_LVT U605 ( .A1(n339), .A2(n582), .Y(n338) );
  AO21X1_LVT U607 ( .A1(n344), .A2(n367), .A3(n576), .Y(n342) );
  MUX21X2_LVT U610 ( .A1(n317), .A2(n377), .S0(n347), .Y(n385) );
  AND2X1_LVT U612 ( .A1(n410), .A2(n411), .Y(n348) );
  NAND2X0_LVT U613 ( .A1(\mem1/xn1 [2]), .A2(n350), .Y(n408) );
  AO22X1_LVT U614 ( .A1(n350), .A2(\mem1/xn1 [6]), .A3(n523), .A4(
        \mem1/last_n [6]), .Y(n392) );
  AO21X1_LVT U615 ( .A1(n350), .A2(n547), .A3(n546), .Y(n548) );
  AND3X2_LVT U616 ( .A1(n411), .A2(n389), .A3(n376), .Y(n350) );
  OA22X1_LVT U617 ( .A1(mem_data2[7]), .A2(n582), .A3(n351), .A4(n353), .Y(
        n278) );
  NAND3X0_LVT U619 ( .A1(n355), .A2(n349), .A3(n582), .Y(n353) );
  AND2X1_LVT U620 ( .A1(n358), .A2(n357), .Y(n355) );
  NAND2X0_LVT U623 ( .A1(n523), .A2(\mem1/last_n [7]), .Y(n358) );
  NAND2X0_LVT U624 ( .A1(n410), .A2(n388), .Y(n530) );
  AND2X1_LVT U625 ( .A1(n385), .A2(n386), .Y(n410) );
  MUX21X2_LVT U626 ( .A1(\top_mc1/sig_ir_out [1]), .A2(\top_mc1/sig_pc_out [1]), .S0(n362), .Y(n386) );
  MUX21X1_LVT U627 ( .A1(\top_mc1/sig_ir_out [4]), .A2(\top_mc1/sig_pc_out [4]), .S0(n362), .Y(n381) );
  OR3X1_LVT U628 ( .A1(n597), .A2(\top_mc1/sig_state_out [2]), .A3(
        \top_mc1/sig_state_out [0]), .Y(n362) );
  AND2X1_RVT U632 ( .A1(n429), .A2(n428), .Y(n435) );
  AND2X1_RVT U633 ( .A1(n422), .A2(n421), .Y(n424) );
  NAND3X0_HVT U634 ( .A1(n586), .A2(\top_mc1/sig_acc_out [6]), .A3(
        \top_mc1/sig_mdr_out [6]), .Y(n421) );
  AND2X1_HVT U635 ( .A1(n438), .A2(n437), .Y(n440) );
  NAND3X0_RVT U636 ( .A1(n483), .A2(n482), .A3(n481), .Y(n538) );
  NAND3X0_HVT U638 ( .A1(n589), .A2(\top_mc1/sig_mdr_out [1]), .A3(n583), .Y(
        n468) );
  NAND2X0_HVT U639 ( .A1(n465), .A2(\top_mc1/sig_acc_out [1]), .Y(n470) );
  NAND3X0_HVT U640 ( .A1(n477), .A2(\top_mc1/sig_acc_out [0]), .A3(n596), .Y(
        n455) );
  NAND2X0_HVT U641 ( .A1(n449), .A2(\top_mc1/sig_mdr_out [0]), .Y(n454) );
  NAND2X0_HVT U642 ( .A1(n492), .A2(n452), .Y(n453) );
  NAND2X0_HVT U645 ( .A1(n541), .A2(\top_mc1/sig_pc_out [0]), .Y(n543) );
  INVX0_HVT U650 ( .A(n552), .Y(n463) );
  AND2X2_LVT U654 ( .A1(n380), .A2(n381), .Y(n376) );
  AND2X1_LVT U656 ( .A1(n385), .A2(n383), .Y(n379) );
  NAND2X0_LVT U657 ( .A1(n411), .A2(n379), .Y(n382) );
  NAND2X0_LVT U658 ( .A1(n396), .A2(n398), .Y(n505) );
  NAND2X0_LVT U659 ( .A1(n388), .A2(n379), .Y(n394) );
  NOR2X0_LVT U661 ( .A1(n386), .A2(n385), .Y(n397) );
  AND2X1_LVT U662 ( .A1(n411), .A2(n397), .Y(n528) );
  NOR2X0_LVT U663 ( .A1(n388), .A2(n385), .Y(n393) );
  NAND2X0_LVT U664 ( .A1(n393), .A2(n409), .Y(n414) );
  NAND2X0_LVT U666 ( .A1(n524), .A2(n393), .Y(n395) );
  AND3X1_LVT U667 ( .A1(n400), .A2(n531), .A3(n399), .Y(n402) );
  NAND4X0_LVT U668 ( .A1(n403), .A2(n402), .A3(n368), .A4(n401), .Y(n404) );
  AOI22X1_LVT U670 ( .A1(n522), .A2(\mem1/n [2]), .A3(n537), .A4(\mem1/tmp [2]), .Y(n418) );
  OR2X1_LVT U672 ( .A1(n413), .A2(n412), .Y(n415) );
  NAND2X0_LVT U674 ( .A1(n444), .A2(n306), .Y(n443) );
  AND2X1_LVT U675 ( .A1(n547), .A2(n593), .Y(n546) );
  MUX21X1_LVT U676 ( .A1(\mem1/last_n [1]), .A2(n443), .S0(n446), .Y(n231) );
  NAND2X0_LVT U677 ( .A1(n444), .A2(n445), .Y(n447) );
  MUX21X1_LVT U678 ( .A1(\mem1/last_n [3]), .A2(n447), .S0(n446), .Y(n229) );
  AND2X1_RVT U679 ( .A1(n487), .A2(n486), .Y(n490) );
  NOR4X1_LVT U680 ( .A1(n551), .A2(n495), .A3(n493), .A4(n494), .Y(n496) );
  AO21X1_LVT U683 ( .A1(n373), .A2(n547), .A3(n546), .Y(n562) );
  INVX1_LVT U684 ( .A(n548), .Y(n568) );
  INVX1_LVT U685 ( .A(n549), .Y(n570) );
  AO22X1_LVT U686 ( .A1(n573), .A2(\mem_data1[1] ), .A3(n630), .A4(
        \mem1/one [1]), .Y(n223) );
  MUX21X1_HVT U687 ( .A1(n543), .A2(n542), .S0(\top_mc1/sig_pc_out [1]), .Y(
        n545) );
  AO22X1_LVT U688 ( .A1(\mem_data1[7] ), .A2(n573), .A3(n630), .A4(
        \mem1/one [7]), .Y(n217) );
  AO22X1_LVT U689 ( .A1(\mem_data1[4] ), .A2(n573), .A3(n630), .A4(
        \mem1/one [4]), .Y(n220) );
  AO22X1_LVT U690 ( .A1(n573), .A2(n605), .A3(n630), .A4(\mem1/one [3]), .Y(
        n221) );
  AO22X1_LVT U692 ( .A1(\mem_data1[5] ), .A2(n573), .A3(n630), .A4(
        \mem1/one [5]), .Y(n219) );
  AO22X1_LVT U694 ( .A1(\mem_data1[2] ), .A2(n573), .A3(n630), .A4(
        \mem1/one [2]), .Y(n222) );
  AO22X1_LVT U695 ( .A1(\mem_data1[6] ), .A2(n573), .A3(n630), .A4(
        \mem1/one [6]), .Y(n218) );
  clk_gen clk_gen1 ( .clk(clk), .p_clk(sig_p_clk), .n_clk(sig_n_clk) );
  OA21X1_RVT U550 ( .A1(n587), .A2(n458), .A3(n346), .Y(n459) );
  AO22X1_RVT U566 ( .A1(n372), .A2(n371), .A3(n370), .A4(n369), .Y(n253) );
  DFFARX1_LVT \top_mc1/ir1/ir_out_reg[6]  ( .D(n271), .CLK(sig_p_clk), .RSTB(
        n610), .Q(\top_mc1/sig_ir_out [6]), .QN(n583) );
  INVX0_LVT U653 ( .A(n386), .Y(n383) );
  INVX1_LVT U414 ( .A(n461), .Y(n526) );
  OR2X1_HVT U569 ( .A1(\top_mc1/sig_mdr_out [0]), .A2(\top_mc1/sig_acc_out [0]), .Y(n451) );
  INVX0_LVT U600 ( .A(n599), .Y(n378) );
  XOR2X1_LVT U344 ( .A1(\top_mc1/sig_ir_out [7]), .A2(\top_mc1/sig_ir_out [6]), 
        .Y(n345) );
  NAND2X0_RVT U503 ( .A1(n598), .A2(\top_mc1/sig_state_out [1]), .Y(n458) );
  XOR2X1_RVT U474 ( .A1(\top_mc1/sig_mdr_out [7]), .A2(
        \top_mc1/sig_acc_out [7]), .Y(n431) );
  OR3X2_RVT U448 ( .A1(n378), .A2(n304), .A3(\top_mc1/sig_state_out [1]), .Y(
        n574) );
  NAND2X0_RVT U421 ( .A1(n442), .A2(n345), .Y(n540) );
  OR2X1_HVT U546 ( .A1(n346), .A2(n460), .Y(n575) );
  NAND2X0_RVT U432 ( .A1(n611), .A2(\mem1/xn [5]), .Y(n500) );
  NAND2X0_RVT U439 ( .A1(n611), .A2(\mem1/xn [0]), .Y(n513) );
  OA21X1_RVT U330 ( .A1(n505), .A2(n504), .A3(n582), .Y(n508) );
  NAND2X0_RVT U324 ( .A1(n522), .A2(\mem1/n [6]), .Y(n401) );
  NAND2X0_RVT U323 ( .A1(n522), .A2(\mem1/n [5]), .Y(n506) );
  NAND2X0_RVT U541 ( .A1(n611), .A2(\mem1/xn [6]), .Y(n400) );
  AND2X1_RVT U444 ( .A1(n526), .A2(n588), .Y(n534) );
  AND2X2_LVT U435 ( .A1(n526), .A2(\top_mc1/sig_acc_out [3]), .Y(n605) );
  INVX0_RVT U478 ( .A(n530), .Y(n359) );
  NAND2X0_RVT U529 ( .A1(n576), .A2(mem_data2[3]), .Y(n341) );
  NAND2X0_RVT U373 ( .A1(n611), .A2(\mem1/xn [7]), .Y(n356) );
  NAND2X0_RVT U402 ( .A1(n523), .A2(\mem1/last_n [5]), .Y(n502) );
  AND2X1_RVT U533 ( .A1(n523), .A2(n526), .Y(n444) );
  NAND2X0_RVT U622 ( .A1(\mem1/tmp [7]), .A2(n537), .Y(n357) );
  AND2X1_RVT U594 ( .A1(n390), .A2(n414), .Y(n322) );
  NAND2X0_RVT U586 ( .A1(n523), .A2(\mem1/last_n [4]), .Y(n321) );
  NAND2X0_RVT U405 ( .A1(n537), .A2(\mem1/tmp [0]), .Y(n514) );
  NAND2X0_RVT U417 ( .A1(n523), .A2(\mem1/last_n [0]), .Y(n518) );
  NAND2X0_RVT U538 ( .A1(n523), .A2(\mem1/last_n [3]), .Y(n343) );
  NAND2X0_RVT U410 ( .A1(n537), .A2(\mem1/tmp [1]), .Y(n328) );
  NAND2X0_RVT U523 ( .A1(n534), .A2(n332), .Y(n535) );
  NAND2X0_RVT U517 ( .A1(n373), .A2(n534), .Y(n533) );
  OR2X1_RVT U411 ( .A1(n576), .A2(n328), .Y(n324) );
  OA21X1_RVT U424 ( .A1(n529), .A2(n576), .A3(n326), .Y(n325) );
  MUX21X1_RVT U631 ( .A1(\top_mc1/sig_acc_out [7]), .A2(n493), .S0(n550), .Y(
        n254) );
  INVX4_RVT U473 ( .A(reset), .Y(n315) );
  INVX1_RVT U449 ( .A(n598), .Y(n304) );
  INVX1_RVT U457 ( .A(n301), .Y(n302) );
  AND2X1_RVT U438 ( .A1(n525), .A2(n524), .Y(n375) );
  NAND2X0_RVT U413 ( .A1(n526), .A2(\top_mc1/sig_acc_out [1]), .Y(n306) );
  INVX1_RVT U436 ( .A(n605), .Y(n445) );
  INVX1_HVT U487 ( .A(n564), .Y(n541) );
  NAND3X0_RVT U485 ( .A1(n557), .A2(\top_mc1/sig_pc_out [2]), .A3(
        \top_mc1/sig_pc_out [3]), .Y(n554) );
  DFFX1_RVT \mem1/xn1_reg[5]  ( .D(n242), .CLK(sig_n_clk), .Q(\mem1/xn1 [5])
         );
  DFFX1_RVT \mem1/last_n_reg[0]  ( .D(n232), .CLK(sig_n_clk), .Q(
        \mem1/last_n [0]) );
  DFFX1_RVT \mem1/xn1_reg[0]  ( .D(n247), .CLK(sig_n_clk), .Q(\mem1/xn1 [0])
         );
  DFFX1_RVT \mem1/n_reg[6]  ( .D(n233), .CLK(sig_n_clk), .Q(\mem1/n [6]) );
  DFFX1_RVT \mem1/n_reg[5]  ( .D(n234), .CLK(sig_n_clk), .Q(\mem1/n [5]) );
  DFFX1_RVT \mem1/tmp_reg[3]  ( .D(n213), .CLK(sig_n_clk), .Q(\mem1/tmp [3])
         );
  DFFX1_RVT \mem1/tmp_reg[4]  ( .D(n212), .CLK(sig_n_clk), .Q(\mem1/tmp [4])
         );
  DFFX1_RVT \mem1/n_reg[7]  ( .D(n286), .CLK(sig_n_clk), .Q(\mem1/n [7]) );
  DFFX1_RVT \mem1/xn_reg[0]  ( .D(n208), .CLK(sig_n_clk), .Q(\mem1/xn [0]) );
  DFFX1_RVT \mem1/tmp_reg[0]  ( .D(n216), .CLK(sig_n_clk), .Q(\mem1/tmp [0])
         );
  DFFX1_RVT \mem1/last_n_reg[5]  ( .D(n227), .CLK(sig_n_clk), .Q(
        \mem1/last_n [5]) );
  DFFX1_RVT \mem1/last_n_reg[6]  ( .D(n226), .CLK(sig_n_clk), .Q(
        \mem1/last_n [6]) );
  DFFX1_RVT \mem1/tmp_reg[5]  ( .D(n211), .CLK(sig_n_clk), .Q(\mem1/tmp [5])
         );
  DFFX1_RVT \mem1/xn1_reg[4]  ( .D(n243), .CLK(sig_n_clk), .Q(\mem1/xn1 [4])
         );
  DFFX1_RVT \mem1/xn1_reg[3]  ( .D(n244), .CLK(sig_n_clk), .Q(\mem1/xn1 [3])
         );
  DFFX1_RVT \mem1/xn_reg[5]  ( .D(n203), .CLK(sig_n_clk), .Q(\mem1/xn [5]) );
  DFFX1_RVT \mem1/tmp_reg[6]  ( .D(n210), .CLK(sig_n_clk), .Q(\mem1/tmp [6])
         );
  DFFX1_RVT \mem1/n_reg[0]  ( .D(n239), .CLK(sig_n_clk), .Q(\mem1/n [0]) );
  DFFX1_RVT \mem1/xn1_reg[7]  ( .D(n240), .CLK(sig_n_clk), .Q(\mem1/xn1 [7])
         );
  DFFX1_RVT \mem1/n_reg[4]  ( .D(n235), .CLK(sig_n_clk), .Q(\mem1/n [4]) );
  DFFX1_RVT \mem1/n_reg[3]  ( .D(n236), .CLK(sig_n_clk), .Q(\mem1/n [3]) );
  DFFX1_RVT \mem1/one_reg[1]  ( .D(n223), .CLK(sig_n_clk), .Q(\mem1/one [1])
         );
  DFFX1_RVT \mem1/xn1_reg[6]  ( .D(n241), .CLK(sig_n_clk), .Q(\mem1/xn1 [6])
         );
  DFFX1_RVT \mem1/one_reg[5]  ( .D(n219), .CLK(sig_n_clk), .Q(\mem1/one [5])
         );
  DFFX1_RVT \mem1/xn_reg[4]  ( .D(n204), .CLK(sig_n_clk), .Q(\mem1/xn [4]) );
  DFFX1_RVT \mem1/xn_reg[3]  ( .D(n205), .CLK(sig_n_clk), .Q(\mem1/xn [3]) );
  DFFX1_RVT \mem1/one_reg[0]  ( .D(n224), .CLK(sig_n_clk), .Q(\mem1/one [0])
         );
  DFFX1_RVT \mem1/one_reg[6]  ( .D(n218), .CLK(sig_n_clk), .Q(\mem1/one [6])
         );
  DFFX1_RVT \mem1/last_n_reg[2]  ( .D(n230), .CLK(sig_n_clk), .Q(
        \mem1/last_n [2]) );
  DFFX1_RVT \mem1/last_n_reg[7]  ( .D(n225), .CLK(sig_n_clk), .Q(
        \mem1/last_n [7]) );
  DFFX1_RVT \mem1/tmp_reg[1]  ( .D(n215), .CLK(sig_n_clk), .Q(\mem1/tmp [1])
         );
  DFFX1_RVT \mem1/n_reg[1]  ( .D(n238), .CLK(sig_n_clk), .Q(\mem1/n [1]) );
  DFFX1_RVT \mem1/tmp_reg[2]  ( .D(n214), .CLK(sig_n_clk), .Q(\mem1/tmp [2])
         );
  DFFX1_RVT \mem1/one_reg[7]  ( .D(n217), .CLK(sig_n_clk), .Q(\mem1/one [7])
         );
  DFFX1_RVT \mem1/tmp_reg[7]  ( .D(n209), .CLK(sig_n_clk), .Q(\mem1/tmp [7])
         );
  DFFX1_RVT \mem1/xn_reg[2]  ( .D(n206), .CLK(sig_n_clk), .Q(\mem1/xn [2]) );
  DFFX1_RVT \mem1/last_n_reg[4]  ( .D(n228), .CLK(sig_n_clk), .Q(
        \mem1/last_n [4]) );
  DFFX1_RVT \mem1/last_n_reg[3]  ( .D(n229), .CLK(sig_n_clk), .Q(
        \mem1/last_n [3]) );
  DFFX1_RVT \mem1/n_reg[2]  ( .D(n237), .CLK(sig_n_clk), .Q(\mem1/n [2]) );
  DFFX1_RVT \mem1/one_reg[3]  ( .D(n221), .CLK(sig_n_clk), .Q(\mem1/one [3])
         );
  DFFX1_RVT \mem1/one_reg[4]  ( .D(n220), .CLK(sig_n_clk), .Q(\mem1/one [4])
         );
  DFFX1_RVT \mem1/xn_reg[7]  ( .D(n201), .CLK(sig_n_clk), .Q(\mem1/xn [7]) );
  DFFX1_RVT \mem1/xn_reg[6]  ( .D(n202), .CLK(sig_n_clk), .Q(\mem1/xn [6]) );
  DFFX1_RVT \mem1/xn1_reg[2]  ( .D(n245), .CLK(sig_n_clk), .Q(\mem1/xn1 [2])
         );
  DFFX1_RVT \mem1/one_reg[2]  ( .D(n222), .CLK(sig_n_clk), .Q(\mem1/one [2])
         );
  DFFX1_RVT \mem1/last_n_reg[1]  ( .D(n231), .CLK(sig_n_clk), .Q(
        \mem1/last_n [1]) );
  DFFARX1_RVT \mem1/mem_data2_reg[4]  ( .D(n281), .CLK(sig_n_clk), .RSTB(n315), 
        .Q(mem_data2[4]) );
  DFFARX1_RVT \mem1/mem_data2_reg[3]  ( .D(n282), .CLK(sig_n_clk), .RSTB(n315), 
        .Q(mem_data2[3]) );
  DFFARX1_RVT \mem1/mem_data2_reg[7]  ( .D(n278), .CLK(sig_n_clk), .RSTB(n315), 
        .Q(mem_data2[7]) );
  DFFARX1_RVT \mem1/mem_data2_reg[1]  ( .D(n284), .CLK(sig_n_clk), .RSTB(n610), 
        .Q(mem_data2[1]), .QN(n316) );
  DFFARX1_RVT \mem1/mem_data2_reg[0]  ( .D(n285), .CLK(sig_n_clk), .RSTB(n610), 
        .Q(mem_data2[0]) );
  DFFARX1_RVT \mem1/mem_data2_reg[2]  ( .D(n283), .CLK(sig_n_clk), .RSTB(n315), 
        .Q(mem_data2[2]) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[3]  ( .D(n274), .CLK(sig_p_clk), .RSTB(
        n315), .Q(\top_mc1/sig_ir_out [3]) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[4]  ( .D(n273), .CLK(sig_p_clk), .RSTB(
        n315), .Q(\top_mc1/sig_ir_out [4]) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[3]  ( .D(n249), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_pc_out [3]) );
  DFFARX1_RVT \mem1/mem_data2_reg[6]  ( .D(n279), .CLK(sig_n_clk), .RSTB(n610), 
        .Q(mem_data2[6]) );
  DFFARX1_RVT \mem1/mem_data2_reg[5]  ( .D(n280), .CLK(sig_n_clk), .RSTB(n610), 
        .Q(mem_data2[5]) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[1]  ( .D(n276), .CLK(sig_p_clk), .RSTB(
        n314), .Q(\top_mc1/sig_ir_out [1]) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[1]  ( .D(n252), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_pc_out [1]) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[0]  ( .D(n251), .CLK(sig_p_clk), 
        .RSTB(n315), .Q(\top_mc1/sig_pc_out [0]) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[7]  ( .D(n270), .CLK(sig_p_clk), .RSTB(
        n314), .Q(\top_mc1/sig_ir_out [7]), .QN(n595) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[3]  ( .D(n267), .CLK(sig_p_clk), 
        .RSTB(n314), .Q(\top_mc1/sig_mdr_out [3]) );
  NAND3X0_RVT U308 ( .A1(n626), .A2(n575), .A3(n448), .Y(
        \top_mc1/sig_nstate [1]) );
  OA21X1_RVT U309 ( .A1(n576), .A2(n363), .A3(n334), .Y(n638) );
  AND2X1_HVT U310 ( .A1(n457), .A2(\top_mc1/sig_ir_out [5]), .Y(n565) );
  XOR2X1_RVT U311 ( .A1(n432), .A2(n431), .Y(n433) );
  INVX0_HVT U314 ( .A(n626), .Y(n617) );
  INVX0_HVT U315 ( .A(n626), .Y(n624) );
  INVX1_RVT U316 ( .A(n626), .Y(n293) );
  INVX0_RVT U317 ( .A(n612), .Y(n349) );
  NBUFFX2_RVT U322 ( .A(n302), .Y(n626) );
  AO21X1_RVT U325 ( .A1(n523), .A2(n547), .A3(n546), .Y(n446) );
  NAND3X0_HVT U326 ( .A1(n590), .A2(\top_mc1/sig_mdr_out [3]), .A3(n583), .Y(
        n481) );
  INVX1_RVT U331 ( .A(n622), .Y(n374) );
  INVX0_RVT U333 ( .A(n546), .Y(n613) );
  MUX21X1_HVT U352 ( .A1(n564), .A2(n563), .S0(\top_mc1/sig_pc_out [0]), .Y(
        n567) );
  NBUFFX2_RVT U355 ( .A(n332), .Y(n611) );
  OA22X1_RVT U358 ( .A1(n582), .A2(mem_data2[5]), .A3(n511), .A4(n510), .Y(
        n280) );
  AO22X1_RVT U361 ( .A1(n350), .A2(\mem1/xn1 [7]), .A3(n522), .A4(\mem1/n [7]), 
        .Y(n612) );
  AO22X1_RVT U362 ( .A1(n579), .A2(\mem1/last_n [7]), .A3(n578), .A4(
        \mem_data1[7] ), .Y(n225) );
  AND2X1_RVT U363 ( .A1(n614), .A2(n613), .Y(n579) );
  NAND2X0_RVT U364 ( .A1(n523), .A2(n547), .Y(n614) );
  AOI22X1_RVT U365 ( .A1(n537), .A2(\mem1/tmp [5]), .A3(\mem1/one [5]), .A4(
        n373), .Y(n509) );
  NAND2X0_RVT U366 ( .A1(n350), .A2(\mem1/xn1 [5]), .Y(n501) );
  AO21X1_RVT U372 ( .A1(n329), .A2(n619), .A3(n576), .Y(n327) );
  AOI22X1_RVT U374 ( .A1(n350), .A2(\mem1/xn1 [1]), .A3(n611), .A4(
        \mem1/xn [1]), .Y(n619) );
  NAND4X0_RVT U376 ( .A1(n525), .A2(n524), .A3(\mem1/one [2]), .A4(n376), .Y(
        n621) );
  AO22X1_RVT U377 ( .A1(n374), .A2(\mem1/tmp [1]), .A3(\mem_data1[1] ), .A4(
        n577), .Y(n215) );
  OA21X1_RVT U378 ( .A1(n593), .A2(n537), .A3(n547), .Y(n622) );
  AND3X1_RVT U382 ( .A1(n503), .A2(n383), .A3(n376), .Y(n522) );
  AND2X1_RVT U383 ( .A1(n387), .A2(n388), .Y(n503) );
  AND3X1_RVT U384 ( .A1(n524), .A2(n525), .A3(n376), .Y(n373) );
  AND2X1_RVT U385 ( .A1(n385), .A2(n388), .Y(n525) );
  AO22X1_RVT U386 ( .A1(\top_mc1/sig_acc_out [5]), .A2(
        \top_mc1/sig_mdr_out [5]), .A3(n628), .A4(n627), .Y(n430) );
  OR2X1_RVT U387 ( .A1(\top_mc1/sig_acc_out [5]), .A2(\top_mc1/sig_mdr_out [5]), .Y(n627) );
  XOR3X2_RVT U388 ( .A1(\top_mc1/sig_mdr_out [5]), .A2(
        \top_mc1/sig_acc_out [5]), .A3(n628), .Y(n441) );
  AO22X1_RVT U389 ( .A1(\top_mc1/sig_acc_out [4]), .A2(
        \top_mc1/sig_mdr_out [4]), .A3(n485), .A4(n291), .Y(n628) );
  NAND4X0_RVT U391 ( .A1(n411), .A2(n397), .A3(n398), .A4(n380), .Y(n531) );
  AO21X1_RVT U392 ( .A1(\top_mc1/sig_ir_out [2]), .A2(n565), .A3(n464), .Y(
        n250) );
  AO22X1_RVT U393 ( .A1(\mem1/n [1]), .A2(n580), .A3(n581), .A4(\mem_data1[1] ), .Y(n238) );
  NAND4X0_RVT U395 ( .A1(n502), .A2(n501), .A3(n500), .A4(n499), .Y(n511) );
  AND2X1_RVT U396 ( .A1(n387), .A2(n386), .Y(n389) );
  OA22X1_RVT U397 ( .A1(mem_data2[0]), .A2(n582), .A3(n521), .A4(n520), .Y(
        n285) );
  NAND4X0_RVT U398 ( .A1(n514), .A2(n513), .A3(n512), .A4(n499), .Y(n521) );
  AO22X1_HVT U399 ( .A1(n569), .A2(\mem_data1[6] ), .A3(n568), .A4(
        \mem1/xn1 [6]), .Y(n241) );
  AO22X1_HVT U400 ( .A1(n569), .A2(\mem_data1[4] ), .A3(n568), .A4(
        \mem1/xn1 [4]), .Y(n243) );
  AO22X1_HVT U401 ( .A1(n569), .A2(\mem_data1[7] ), .A3(n568), .A4(
        \mem1/xn1 [7]), .Y(n240) );
  AO22X1_HVT U403 ( .A1(n569), .A2(\mem_data1[2] ), .A3(n568), .A4(
        \mem1/xn1 [2]), .Y(n245) );
  AO22X1_HVT U404 ( .A1(n569), .A2(\mem_data1[5] ), .A3(n568), .A4(
        \mem1/xn1 [5]), .Y(n242) );
  AO22X1_HVT U406 ( .A1(n571), .A2(\mem_data1[6] ), .A3(n570), .A4(
        \mem1/xn [6]), .Y(n202) );
  AO22X1_HVT U407 ( .A1(n571), .A2(\mem_data1[4] ), .A3(n570), .A4(
        \mem1/xn [4]), .Y(n204) );
  AO22X1_HVT U408 ( .A1(n571), .A2(\mem_data1[7] ), .A3(n570), .A4(
        \mem1/xn [7]), .Y(n201) );
  AO22X1_HVT U409 ( .A1(n571), .A2(\mem_data1[2] ), .A3(n570), .A4(
        \mem1/xn [2]), .Y(n206) );
  AO22X1_HVT U412 ( .A1(n571), .A2(\mem_data1[5] ), .A3(n570), .A4(
        \mem1/xn [5]), .Y(n203) );
  AO22X1_HVT U415 ( .A1(n569), .A2(n605), .A3(n568), .A4(\mem1/xn1 [3]), .Y(
        n244) );
  AO22X1_HVT U416 ( .A1(n571), .A2(n605), .A3(n570), .A4(\mem1/xn [3]), .Y(
        n205) );
  NAND4X0_RVT U418 ( .A1(n509), .A2(n508), .A3(n507), .A4(n506), .Y(n510) );
  NAND4X0_RVT U419 ( .A1(n517), .A2(n519), .A3(n416), .A4(n518), .Y(n520) );
  AOI22X1_RVT U420 ( .A1(n522), .A2(\mem1/n [3]), .A3(\mem1/tmp [3]), .A4(n537), .Y(n360) );
  AOI22X1_RVT U422 ( .A1(n522), .A2(\mem1/n [4]), .A3(\mem1/tmp [4]), .A4(n537), .Y(n363) );
  AO22X1_RVT U423 ( .A1(n373), .A2(\mem1/one [6]), .A3(n537), .A4(
        \mem1/tmp [6]), .Y(n391) );
  AO22X1_RVT U425 ( .A1(\mem_data1[0] ), .A2(n577), .A3(n374), .A4(
        \mem1/tmp [0]), .Y(n216) );
  AO22X1_RVT U426 ( .A1(n579), .A2(\mem1/last_n [0]), .A3(\mem_data1[0] ), 
        .A4(n578), .Y(n232) );
  AO22X1_RVT U427 ( .A1(\mem_data1[6] ), .A2(n577), .A3(n374), .A4(
        \mem1/tmp [6]), .Y(n210) );
  AO22X1_RVT U428 ( .A1(\mem_data1[4] ), .A2(n577), .A3(n374), .A4(
        \mem1/tmp [4]), .Y(n212) );
  AO22X1_RVT U429 ( .A1(\mem_data1[2] ), .A2(n577), .A3(n374), .A4(
        \mem1/tmp [2]), .Y(n214) );
  AO22X1_RVT U430 ( .A1(\mem_data1[5] ), .A2(n577), .A3(n374), .A4(
        \mem1/tmp [5]), .Y(n211) );
  AO22X1_RVT U431 ( .A1(\mem_data1[7] ), .A2(n577), .A3(n374), .A4(
        \mem1/tmp [7]), .Y(n209) );
  AO22X1_RVT U433 ( .A1(n605), .A2(n577), .A3(n374), .A4(\mem1/tmp [3]), .Y(
        n213) );
  AO22X1_RVT U434 ( .A1(n579), .A2(\mem1/last_n [6]), .A3(\mem_data1[6] ), 
        .A4(n578), .Y(n226) );
  AO22X1_RVT U437 ( .A1(n579), .A2(\mem1/last_n [4]), .A3(\mem_data1[4] ), 
        .A4(n578), .Y(n228) );
  AO22X1_RVT U440 ( .A1(n579), .A2(\mem1/last_n [2]), .A3(\mem_data1[2] ), 
        .A4(n578), .Y(n230) );
  AO22X1_RVT U441 ( .A1(n579), .A2(\mem1/last_n [5]), .A3(\mem_data1[5] ), 
        .A4(n578), .Y(n227) );
  AND3X1_RVT U442 ( .A1(n414), .A2(n582), .A3(n416), .Y(n403) );
  AOI22X1_RVT U443 ( .A1(n522), .A2(\mem1/n [1]), .A3(n373), .A4(\mem1/one [1]), .Y(n329) );
  AOI22X1_RVT U450 ( .A1(n373), .A2(\mem1/one [0]), .A3(n522), .A4(\mem1/n [0]), .Y(n519) );
  AOI22X1_HVT U451 ( .A1(n332), .A2(\mem1/xn [3]), .A3(n350), .A4(
        \mem1/xn1 [3]), .Y(n344) );
  AOI22X1_HVT U452 ( .A1(n332), .A2(\mem1/xn [4]), .A3(n350), .A4(
        \mem1/xn1 [4]), .Y(n337) );
  FADDX1_RVT U454 ( .A(\top_mc1/sig_mdr_out [3]), .B(\top_mc1/sig_acc_out [3]), 
        .CI(n479), .CO(n485), .S(n480) );
  AND3X1_RVT U460 ( .A1(n515), .A2(n582), .A3(n516), .Y(n517) );
  MUX21X1_HVT U461 ( .A1(\mem1/xn [0]), .A2(n535), .S0(n549), .Y(n208) );
  MUX21X1_HVT U463 ( .A1(\mem1/xn1 [0]), .A2(n527), .S0(n548), .Y(n247) );
  MUX21X1_RVT U464 ( .A1(\mem1/one [0]), .A2(n533), .S0(n562), .Y(n224) );
  NAND3X2_HVT U465 ( .A1(\mem1/one [7]), .A2(n359), .A3(n376), .Y(n532) );
  AND2X1_RVT U469 ( .A1(n537), .A2(n610), .Y(n577) );
  NAND2X0_HVT U470 ( .A1(n350), .A2(\mem1/xn1 [0]), .Y(n512) );
  AO22X1_RVT U471 ( .A1(n581), .A2(\mem_data1[0] ), .A3(n580), .A4(\mem1/n [0]), .Y(n239) );
  AO22X1_RVT U475 ( .A1(n581), .A2(\mem_data1[6] ), .A3(n580), .A4(\mem1/n [6]), .Y(n233) );
  AO22X1_RVT U477 ( .A1(n581), .A2(\mem_data1[4] ), .A3(n580), .A4(\mem1/n [4]), .Y(n235) );
  AO22X1_RVT U484 ( .A1(n581), .A2(\mem_data1[7] ), .A3(n580), .A4(\mem1/n [7]), .Y(n286) );
  AO22X1_RVT U490 ( .A1(n581), .A2(\mem_data1[5] ), .A3(n580), .A4(\mem1/n [5]), .Y(n234) );
  AO22X1_RVT U495 ( .A1(n581), .A2(\mem_data1[2] ), .A3(n580), .A4(\mem1/n [2]), .Y(n237) );
  AO22X1_RVT U501 ( .A1(n581), .A2(n605), .A3(n580), .A4(\mem1/n [3]), .Y(n236) );
  NAND2X0_RVT U502 ( .A1(n503), .A2(n383), .Y(n384) );
  AND2X1_RVT U510 ( .A1(n610), .A2(n523), .Y(n578) );
  NAND2X0_HVT U515 ( .A1(n534), .A2(n350), .Y(n527) );
  OA21X1_RVT U525 ( .A1(n530), .A2(n413), .A3(n531), .Y(n507) );
  AND2X1_RVT U527 ( .A1(n373), .A2(n610), .Y(n573) );
  AND2X1_RVT U528 ( .A1(n522), .A2(n610), .Y(n581) );
  AND2X1_RVT U539 ( .A1(n610), .A2(n332), .Y(n571) );
  AND2X1_RVT U545 ( .A1(n350), .A2(n610), .Y(n569) );
  NAND3X2_RVT U547 ( .A1(n595), .A2(n583), .A3(\top_mc1/sig_ir_out [5]), .Y(
        n460) );
  MUX21X1_HVT U551 ( .A1(mem_data2[0]), .A2(\top_mc1/sig_mdr_out [0]), .S0(
        n626), .Y(n263) );
  MUX21X1_HVT U552 ( .A1(mem_data2[1]), .A2(\top_mc1/sig_mdr_out [1]), .S0(
        n626), .Y(n269) );
  MUX21X1_HVT U555 ( .A1(mem_data2[2]), .A2(\top_mc1/sig_mdr_out [2]), .S0(
        n626), .Y(n268) );
  NAND2X0_HVT U556 ( .A1(\top_mc1/sig_mdr_out [7]), .A2(n626), .Y(n300) );
  NAND2X0_HVT U558 ( .A1(\top_mc1/sig_mdr_out [4]), .A2(n626), .Y(n297) );
  OA21X1_LVT U562 ( .A1(n460), .A2(n459), .A3(n302), .Y(n462) );
  NAND3X2_HVT U563 ( .A1(n597), .A2(n598), .A3(\top_mc1/sig_state_out [0]), 
        .Y(n448) );
  NAND2X0_LVT U576 ( .A1(n365), .A2(n528), .Y(n390) );
  MUX21X1_HVT U577 ( .A1(mem_data2[1]), .A2(\top_mc1/sig_ir_out [1]), .S0(n574), .Y(n276) );
  MUX21X1_HVT U578 ( .A1(mem_data2[6]), .A2(\top_mc1/sig_ir_out [6]), .S0(n574), .Y(n271) );
  MUX21X1_HVT U581 ( .A1(mem_data2[0]), .A2(\top_mc1/sig_ir_out [0]), .S0(n574), .Y(n277) );
  MUX21X1_HVT U584 ( .A1(mem_data2[2]), .A2(\top_mc1/sig_ir_out [2]), .S0(n574), .Y(n275) );
  NAND2X4_LVT U585 ( .A1(n540), .A2(n574), .Y(n582) );
  INVX0_LVT U589 ( .A(n562), .Y(n630) );
  INVX0_LVT U601 ( .A(n582), .Y(n576) );
  INVX0_HVT U602 ( .A(n442), .Y(n346) );
  INVX1_LVT U608 ( .A(n306), .Y(\mem_data1[1] ) );
  INVX0_HVT U609 ( .A(n503), .Y(n504) );
  NAND3X0_HVT U618 ( .A1(n586), .A2(\top_mc1/sig_acc_out [4]), .A3(
        \top_mc1/sig_mdr_out [4]), .Y(n486) );
  NAND2X0_HVT U621 ( .A1(n557), .A2(\top_mc1/sig_pc_out [2]), .Y(n559) );
  NAND2X0_HVT U629 ( .A1(n488), .A2(n584), .Y(n423) );
  NAND2X0_HVT U630 ( .A1(n492), .A2(n480), .Y(n482) );
  NAND2X0_HVT U637 ( .A1(n565), .A2(\top_mc1/sig_ir_out [4]), .Y(n555) );
  MUX21X1_HVT U644 ( .A1(\top_mc1/sig_acc_out [2]), .A2(n539), .S0(n550), .Y(
        n259) );
  AND2X1_LVT U647 ( .A1(\mem1/last_n [1]), .A2(n376), .Y(n365) );
  MUX21X1_HVT U648 ( .A1(n477), .A2(\top_mc1/sig_ir_out [5]), .S0(
        \top_mc1/sig_mdr_out [2]), .Y(n471) );
  MUX21X1_HVT U649 ( .A1(mem_data2[5]), .A2(\top_mc1/sig_ir_out [5]), .S0(n574), .Y(n272) );
  MUX21X1_HVT U651 ( .A1(n477), .A2(\top_mc1/sig_ir_out [5]), .S0(
        \top_mc1/sig_mdr_out [3]), .Y(n478) );
  MUX21X1_HVT U652 ( .A1(n477), .A2(\top_mc1/sig_ir_out [5]), .S0(
        \top_mc1/sig_mdr_out [1]), .Y(n465) );
  INVX0_LVT U660 ( .A(n347), .Y(n640) );
  INVX0_LVT U665 ( .A(n383), .Y(n524) );
  NAND4X0_LVT U669 ( .A1(n321), .A2(n368), .A3(n364), .A4(n529), .Y(n632) );
  AND2X1_LVT U671 ( .A1(n407), .A2(n516), .Y(n368) );
  NAND2X0_LVT U673 ( .A1(n632), .A2(n582), .Y(n634) );
  NAND3X0_LVT U681 ( .A1(n633), .A2(n638), .A3(n634), .Y(n281) );
  AO21X1_LVT U682 ( .A1(n337), .A2(n367), .A3(n576), .Y(n633) );
  NAND4X0_LVT U691 ( .A1(n343), .A2(n368), .A3(n361), .A4(n529), .Y(n339) );
  OA22X1_LVT U693 ( .A1(n582), .A2(mem_data2[6]), .A3(n635), .A4(n404), .Y(
        n279) );
  OR2X1_LVT U696 ( .A1(n391), .A2(n392), .Y(n635) );
  MUX21X1_LVT U699 ( .A1(mem_data2[2]), .A2(n636), .S0(n582), .Y(n283) );
  NAND4X0_LVT U700 ( .A1(n419), .A2(n367), .A3(n417), .A4(n418), .Y(n636) );
  NAND4X0_LVT U701 ( .A1(n637), .A2(n532), .A3(n531), .A4(n367), .Y(n351) );
  AND2X1_LVT U702 ( .A1(n529), .A2(n356), .Y(n637) );
  INVX1_LVT U703 ( .A(n388), .Y(n411) );
  AO21X1_LVT U704 ( .A1(\top_mc1/sig_ir_out [0]), .A2(n640), .A3(n639), .Y(
        n388) );
  AND2X1_LVT U705 ( .A1(n347), .A2(\top_mc1/sig_pc_out [0]), .Y(n639) );
  DFFARX1_LVT \top_mc1/state1/state_out_reg[1]  ( .D(\top_mc1/sig_nstate [1]), 
        .CLK(sig_p_clk), .RSTB(n315), .Q(\top_mc1/sig_state_out [1]), .QN(n597) );
  OR3X1_LVT U549 ( .A1(\top_mc1/sig_state_out [2]), .A2(n597), .A3(n378), .Y(
        n366) );
  OR3X1_LVT U611 ( .A1(n597), .A2(\top_mc1/sig_state_out [2]), .A3(n378), .Y(
        n347) );
  OR2X1_LVT U646 ( .A1(\top_mc1/sig_ir_out [5]), .A2(n456), .Y(n461) );
  OA21X1_RVT U350 ( .A1(n576), .A2(n360), .A3(n341), .Y(n340) );
  INVX2_RVT U328 ( .A(n498), .Y(n550) );
  NAND2X0_HVT U329 ( .A1(n287), .A2(n345), .Y(n498) );
  AO22X1_HVT U334 ( .A1(n293), .A2(mem_data2[3]), .A3(n626), .A4(
        \top_mc1/sig_mdr_out [3]), .Y(n267) );
  AO22X1_RVT U343 ( .A1(n624), .A2(mem_data2[6]), .A3(n626), .A4(
        \top_mc1/sig_mdr_out [6]), .Y(n264) );
  AO22X1_RVT U353 ( .A1(n617), .A2(mem_data2[5]), .A3(n626), .A4(
        \top_mc1/sig_mdr_out [5]), .Y(n265) );
  IBUFFX4_HVT U354 ( .A(reset), .Y(n610) );
  INVX0_HVT U367 ( .A(n488), .Y(n477) );
  NAND2X0_HVT U368 ( .A1(n585), .A2(n488), .Y(n489) );
  NAND2X0_HVT U370 ( .A1(n583), .A2(n586), .Y(n488) );
  OAI21X2_RVT U375 ( .A1(n593), .A2(n522), .A3(n547), .Y(n580) );
  INVX0_HVT U379 ( .A(n458), .Y(n641) );
  AND2X1_HVT U380 ( .A1(n641), .A2(\top_mc1/sig_state_out [0]), .Y(n287) );
  AND3X1_RVT U381 ( .A1(n408), .A2(n407), .A3(n621), .Y(n417) );
  OR2X1_LVT U394 ( .A1(n394), .A2(n505), .Y(n407) );
  OAI21X1_LVT U466 ( .A1(n456), .A2(n310), .A3(n308), .Y(n547) );
endmodule

