/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R) Graphical
// Version   : L-2016.03-SP5-8
// Date      : Fri Apr  3 16:27:18 2026
/////////////////////////////////////////////////////////////


module clk_gen ( clk, p_clk, n_clk );
  input clk;
  output p_clk, n_clk;
  wire   clk;
  assign p_clk = clk;

  INVX1_HVT U1 ( .A(clk), .Y(n_clk) );
endmodule


module cisc ( VDD, VSS, reset, clk, mem_data_in, mem_data_out, mem_data1, 
        mem_data2 );
  output [7:0] mem_data_in;
  output [7:0] mem_data_out;
  output [7:0] mem_data1;
  output [7:0] mem_data2;
  input VDD, VSS, reset, clk;
  wire   n676, n677, n678, n679, n680, n681, n682, n683, sig_n_clk, sig_p_clk,
         \mem1/temp , n180, n181, n182, n183, n184, n185, n186, n187, n188,
         n189, n190, n191, n192, n193, n194, n195, n196, n197, n198, n199,
         n200, n201, n202, n203, n204, n205, n206, n207, n208, n209, n210,
         n211, n212, n213, n214, n215, n216, n217, n218, n219, n220, n221,
         n222, n223, n224, n225, n226, n227, n228, n229, n230, n231, n232,
         n233, n234, n235, n236, n237, n238, n239, n240, n241, n242, n243,
         n244, n245, n246, n247, n248, n249, n250, n251, n252, n253, n254,
         n255, n256, n257, n258, n259, n260, n261, n262, n263, n264, n265,
         n266, n268, n269, n270, n277, n278, n279, n281, n283, n284, n285,
         n286, n287, n288, n289, n290, n291, n292, n294, n295, n296, n298,
         n299, n300, n301, n303, n304, n305, n306, n307, n308, n311, n312,
         n313, n314, n316, n317, n319, n320, n324, n325, n326, n327, n328,
         n329, n330, n331, n333, n334, n335, n336, n337, n338, n339, n340,
         n341, n342, n343, n344, n345, n346, n347, n348, n349, n350, n351,
         n352, n353, n354, n355, n357, n358, n359, n360, n361, n362, n364,
         n365, n366, n367, n368, n369, n371, n372, n373, n374, n375, n377,
         n378, n380, n381, n382, n383, n384, n385, n386, n387, n388, n389,
         n390, n392, n393, n394, n395, n396, n397, n398, n399, n400, n401,
         n403, n404, n405, n406, n407, n408, n409, n410, n411, n412, n413,
         n414, n415, n416, n417, n419, n420, n421, n423, n425, n426, n427,
         n428, n429, n430, n431, n432, n433, n434, n435, n437, n438, n439,
         n440, n441, n442, n443, n444, n445, n446, n447, n449, n451, n452,
         n453, n454, n455, n456, n457, n458, n459, n460, n461, n462, n463,
         n464, n465, n467, n468, n469, n470, n471, n472, n473, n474, n475,
         n476, n477, n479, n480, n481, n482, n483, n484, n485, n486, n487,
         n489, n490, n491, n492, n493, n494, n495, n496, n497, n498, n499,
         n500, n501, n503, n505, n506, n507, n508, n509, n510, n511, n513,
         n514, n516, n517, n518, n519, n520, n521, n522, n523, n524, n527,
         n528, n529, n530, n531, n532, n533, n534, n535, n536, n537, n538,
         n539, n540, n541, n542, n543, n544, n545, n546, n547, n551, n552,
         \mem_data1[0] , \mem_data1[5] , \mem_data1[2] , \mem_data1[3] ,
         \mem_data1[1] , \mem_data1[7] , \mem_data1[4] , \mem_data1[6] , n561,
         n562, n563, n565, n567, n573, n575, n577, n579, n580, n581, n582,
         n584, n585, n586, n587, n588, n589, n590, n591, n592, n594, n597,
         n598, n599, n600, n601, n602, n604, n606, n607, n608, n609, n610,
         n611, n612, n613, n614, n615, n616, n617, n618, n619, n620, n621,
         n623, n624, n625, n626, n627, n629, n633, n634, n635, n636, n637,
         n638, n642, n643, n644, n646, n647, n648, n649, n650, n651, n653,
         n655, n656, n657, n658, n659, n660, n661, n662, n663, n664, n674,
         n684, n685, n686, n687, n688, n689, n690, n691;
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
  assign mem_data_out[0] = \mem_data1[0] ;
  assign mem_data1[0] = \mem_data1[0] ;
  assign mem_data_out[5] = \mem_data1[5] ;
  assign mem_data1[5] = \mem_data1[5] ;
  assign mem_data_out[2] = \mem_data1[2] ;
  assign mem_data1[2] = \mem_data1[2] ;
  assign mem_data_out[3] = \mem_data1[3] ;
  assign mem_data1[3] = \mem_data1[3] ;
  assign mem_data_out[1] = \mem_data1[1] ;
  assign mem_data1[1] = \mem_data1[1] ;
  assign mem_data_out[7] = \mem_data1[7] ;
  assign mem_data1[7] = \mem_data1[7] ;
  assign mem_data_out[4] = \mem_data1[4] ;
  assign mem_data1[4] = \mem_data1[4] ;
  assign mem_data_out[6] = \mem_data1[6] ;
  assign mem_data1[6] = \mem_data1[6] ;

  clk_gen clk_gen1 ( .clk(clk), .p_clk(sig_p_clk), .n_clk(sig_n_clk) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[0]  ( .D(n251), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [0]) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[3]  ( .D(n255), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [3]) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[1]  ( .D(n257), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [1]) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[2]  ( .D(n256), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [2]) );
  DFFX1_RVT \mem1/xn_reg[0]  ( .D(n195), .CLK(sig_n_clk), .Q(\mem1/xn [0]) );
  DFFX1_RVT \mem1/xn1_reg[0]  ( .D(n235), .CLK(sig_n_clk), .Q(\mem1/xn1 [0])
         );
  DFFX1_RVT \mem1/xn1_reg[7]  ( .D(n228), .CLK(sig_n_clk), .Q(\mem1/xn1 [7])
         );
  DFFX1_RVT \mem1/one_reg[0]  ( .D(n211), .CLK(sig_n_clk), .Q(\mem1/one [0])
         );
  DFFX1_RVT \mem1/one_reg[7]  ( .D(n204), .CLK(sig_n_clk), .Q(\mem1/one [7])
         );
  DFFX1_RVT \mem1/tmp_reg[0]  ( .D(n203), .CLK(sig_n_clk), .Q(\mem1/tmp [0])
         );
  DFFX1_RVT \mem1/tmp_reg[7]  ( .D(n196), .CLK(sig_n_clk), .Q(\mem1/tmp [7])
         );
  DFFX1_RVT \mem1/xn_reg[7]  ( .D(n188), .CLK(sig_n_clk), .Q(\mem1/xn [7]) );
  DFFX1_RVT \mem1/last_n_reg[0]  ( .D(n219), .CLK(sig_n_clk), .Q(
        \mem1/last_n [0]) );
  DFFX1_RVT \mem1/last_n_reg[7]  ( .D(n212), .CLK(sig_n_clk), .Q(
        \mem1/last_n [7]) );
  DFFX1_RVT \mem1/n_reg[0]  ( .D(n227), .CLK(sig_n_clk), .Q(\mem1/n [0]) );
  DFFX1_RVT \mem1/n_reg[7]  ( .D(n220), .CLK(sig_n_clk), .Q(\mem1/n [7]) );
  DFFX1_RVT \mem1/last_n_reg[3]  ( .D(n216), .CLK(sig_n_clk), .Q(
        \mem1/last_n [3]) );
  DFFX1_RVT \mem1/xn1_reg[3]  ( .D(n232), .CLK(sig_n_clk), .Q(\mem1/xn1 [3])
         );
  DFFX1_RVT \mem1/n_reg[3]  ( .D(n224), .CLK(sig_n_clk), .Q(\mem1/n [3]) );
  DFFX1_RVT \mem1/one_reg[3]  ( .D(n208), .CLK(sig_n_clk), .Q(\mem1/one [3])
         );
  DFFX1_RVT \mem1/tmp_reg[3]  ( .D(n200), .CLK(sig_n_clk), .Q(\mem1/tmp [3])
         );
  DFFX1_RVT \mem1/xn_reg[3]  ( .D(n192), .CLK(sig_n_clk), .Q(\mem1/xn [3]) );
  DFFX1_RVT \mem1/xn1_reg[4]  ( .D(n231), .CLK(sig_n_clk), .Q(\mem1/xn1 [4])
         );
  DFFX1_RVT \mem1/n_reg[4]  ( .D(n223), .CLK(sig_n_clk), .Q(\mem1/n [4]) );
  DFFX1_RVT \mem1/last_n_reg[4]  ( .D(n215), .CLK(sig_n_clk), .Q(
        \mem1/last_n [4]), .QN(n599) );
  DFFX1_RVT \mem1/one_reg[4]  ( .D(n207), .CLK(sig_n_clk), .Q(\mem1/one [4])
         );
  DFFX1_RVT \mem1/tmp_reg[4]  ( .D(n199), .CLK(sig_n_clk), .Q(\mem1/tmp [4])
         );
  DFFX1_RVT \mem1/xn_reg[4]  ( .D(n191), .CLK(sig_n_clk), .Q(\mem1/xn [4]) );
  DFFX1_RVT \mem1/last_n_reg[1]  ( .D(n218), .CLK(sig_n_clk), .Q(
        \mem1/last_n [1]) );
  DFFX1_RVT \mem1/xn1_reg[1]  ( .D(n234), .CLK(sig_n_clk), .Q(\mem1/xn1 [1])
         );
  DFFX1_RVT \mem1/n_reg[1]  ( .D(n226), .CLK(sig_n_clk), .Q(\mem1/n [1]) );
  DFFX1_RVT \mem1/one_reg[1]  ( .D(n210), .CLK(sig_n_clk), .Q(\mem1/one [1])
         );
  DFFX1_RVT \mem1/tmp_reg[1]  ( .D(n202), .CLK(sig_n_clk), .Q(\mem1/tmp [1])
         );
  DFFX1_RVT \mem1/xn_reg[1]  ( .D(n194), .CLK(sig_n_clk), .Q(\mem1/xn [1]) );
  DFFX1_RVT \mem1/xn1_reg[5]  ( .D(n230), .CLK(sig_n_clk), .Q(\mem1/xn1 [5])
         );
  DFFX1_RVT \mem1/n_reg[5]  ( .D(n222), .CLK(sig_n_clk), .Q(\mem1/n [5]) );
  DFFX1_RVT \mem1/last_n_reg[5]  ( .D(n214), .CLK(sig_n_clk), .Q(
        \mem1/last_n [5]) );
  DFFX1_RVT \mem1/one_reg[5]  ( .D(n206), .CLK(sig_n_clk), .Q(\mem1/one [5])
         );
  DFFX1_RVT \mem1/tmp_reg[5]  ( .D(n198), .CLK(sig_n_clk), .Q(\mem1/tmp [5])
         );
  DFFX1_RVT \mem1/xn_reg[5]  ( .D(n190), .CLK(sig_n_clk), .Q(\mem1/xn [5]) );
  DFFX1_RVT \mem1/xn1_reg[6]  ( .D(n229), .CLK(sig_n_clk), .Q(\mem1/xn1 [6]), 
        .QN(n685) );
  DFFX1_RVT \mem1/n_reg[6]  ( .D(n221), .CLK(sig_n_clk), .Q(\mem1/n [6]) );
  DFFX1_RVT \mem1/last_n_reg[6]  ( .D(n213), .CLK(sig_n_clk), .Q(
        \mem1/last_n [6]) );
  DFFX1_RVT \mem1/one_reg[6]  ( .D(n205), .CLK(sig_n_clk), .Q(\mem1/one [6])
         );
  DFFX1_RVT \mem1/tmp_reg[6]  ( .D(n197), .CLK(sig_n_clk), .Q(\mem1/tmp [6])
         );
  DFFX1_RVT \mem1/xn_reg[6]  ( .D(n189), .CLK(sig_n_clk), .Q(\mem1/xn [6]) );
  DFFX1_RVT \mem1/xn1_reg[2]  ( .D(n233), .CLK(sig_n_clk), .Q(\mem1/xn1 [2])
         );
  DFFX1_RVT \mem1/n_reg[2]  ( .D(n225), .CLK(sig_n_clk), .Q(\mem1/n [2]) );
  DFFX1_RVT \mem1/last_n_reg[2]  ( .D(n217), .CLK(sig_n_clk), .Q(
        \mem1/last_n [2]) );
  DFFX1_RVT \mem1/one_reg[2]  ( .D(n209), .CLK(sig_n_clk), .Q(\mem1/one [2])
         );
  DFFX1_RVT \mem1/tmp_reg[2]  ( .D(n201), .CLK(sig_n_clk), .Q(\mem1/tmp [2])
         );
  DFFX1_RVT \mem1/xn_reg[2]  ( .D(n193), .CLK(sig_n_clk), .Q(\mem1/xn [2]) );
  DFFASX1_LVT \top_mc1/state1/state_out_reg[2]  ( .D(1'b0), .CLK(sig_p_clk), 
        .SETB(n561), .Q(\top_mc1/sig_state_out [2]), .QN(n602) );
  DFFARX1_LVT \top_mc1/state1/state_out_reg[1]  ( .D(\top_mc1/sig_nstate [1]), 
        .CLK(sig_p_clk), .RSTB(n561), .Q(\top_mc1/sig_state_out [1]), .QN(n691) );
  DFFARX1_LVT \top_mc1/state1/state_out_reg[0]  ( .D(\top_mc1/sig_nstate [0]), 
        .CLK(sig_p_clk), .RSTB(n561), .Q(\top_mc1/sig_state_out [0]), .QN(n608) );
  DFFARX1_RVT R_0 ( .D(n241), .CLK(sig_p_clk), .RSTB(n561), .Q(n547) );
  DFFASX1_RVT R_1 ( .D(n552), .CLK(sig_p_clk), .SETB(n561), .Q(n546) );
  DFFASX1_RVT R_2 ( .D(n551), .CLK(sig_p_clk), .SETB(n561), .Q(n545) );
  DFFASX1_RVT R_4 ( .D(n543), .CLK(sig_p_clk), .SETB(n561), .Q(n540) );
  DFFASX1_RVT R_5 ( .D(n542), .CLK(sig_p_clk), .SETB(n561), .Q(n539) );
  DFFASX1_RVT R_7 ( .D(n541), .CLK(sig_p_clk), .SETB(n561), .Q(n537) );
  DFFASX1_RVT R_6 ( .D(n544), .CLK(sig_p_clk), .SETB(n561), .Q(n538) );
  DFFARX1_RVT \mem1/temp_reg  ( .D(1'b1), .CLK(sig_n_clk), .RSTB(n563), .Q(
        \mem1/temp ), .QN(n684) );
  NOR4X1_RVT U284 ( .A1(n540), .A2(n539), .A3(n538), .A4(n537), .Y(n266) );
  AO22X1_HVT U285 ( .A1(n547), .A2(n546), .A3(n545), .A4(n266), .Y(n241) );
  MUX21X1_HVT U303 ( .A1(\top_mc1/sig_ir_out [0]), .A2(mem_data2[0]), .S0(n501), .Y(n264) );
  MUX21X1_HVT U304 ( .A1(n635), .A2(n681), .S0(n501), .Y(n262) );
  INVX1_HVT U305 ( .A(n587), .Y(n289) );
  AND3X1_HVT U307 ( .A1(n270), .A2(n575), .A3(n637), .Y(n444) );
  NAND2X0_HVT U321 ( .A1(n241), .A2(n281), .Y(n285) );
  INVX1_RVT U329 ( .A(n406), .Y(n443) );
  MUX21X1_HVT U332 ( .A1(n287), .A2(n286), .S0(\top_mc1/sig_pc_out [1]), .Y(
        n288) );
  OA21X1_HVT U334 ( .A1(\top_mc1/sig_pc_out [0]), .A2(n443), .A3(n442), .Y(
        n407) );
  OAI222X1_RVT U335 ( .A1(n289), .A2(n342), .A3(n443), .A4(n288), .A5(n287), 
        .A6(n407), .Y(n238) );
  MUX21X1_HVT U336 ( .A1(n637), .A2(mem_data2[6]), .S0(n501), .Y(n258) );
  NAND2X0_RVT U341 ( .A1(\top_mc1/sig_acc_out [0]), .A2(
        \top_mc1/sig_mdr_out [0]), .Y(n377) );
  INVX1_RVT U342 ( .A(n377), .Y(n361) );
  NAND3X0_HVT U345 ( .A1(n689), .A2(\top_mc1/sig_ir_out [7]), .A3(
        \top_mc1/sig_mdr_out [2]), .Y(n294) );
  NAND3X1_HVT U346 ( .A1(n296), .A2(n295), .A3(n294), .Y(n542) );
  AND2X1_HVT U347 ( .A1(n609), .A2(n602), .Y(n467) );
  MUX21X1_RVT U349 ( .A1(n674), .A2(n542), .S0(n664), .Y(n247) );
  MUX21X1_RVT U350 ( .A1(\top_mc1/sig_mdr_out [4]), .A2(mem_data2[4]), .S0(
        n623), .Y(n254) );
  NAND2X0_RVT U352 ( .A1(n299), .A2(n577), .Y(n305) );
  NAND3X1_HVT U356 ( .A1(n567), .A2(\top_mc1/sig_ir_out [7]), .A3(
        \top_mc1/sig_mdr_out [4]), .Y(n303) );
  NAND3X0_HVT U357 ( .A1(n305), .A2(n304), .A3(n303), .Y(n386) );
  MUX21X1_RVT U358 ( .A1(n577), .A2(n386), .S0(n664), .Y(n245) );
  AND2X4_RVT U359 ( .A1(n505), .A2(n577), .Y(\mem_data1[4] ) );
  OR2X1_RVT U375 ( .A1(n562), .A2(\mem1/temp ), .Y(n316) );
  NAND2X0_RVT U385 ( .A1(n646), .A2(n581), .Y(n313) );
  OA21X2_LVT U399 ( .A1(n644), .A2(n423), .A3(n316), .Y(n517) );
  NBUFFX2_LVT U401 ( .A(n317), .Y(n490) );
  AO22X1_LVT U415 ( .A1(\mem_data1[4] ), .A2(n509), .A3(n508), .A4(\mem1/n [4]), .Y(n223) );
  NAND2X0_RVT U419 ( .A1(n581), .A2(\mem1/xn [4]), .Y(n324) );
  NOR2X2_RVT U422 ( .A1(n421), .A2(n328), .Y(n487) );
  NOR2X2_LVT U423 ( .A1(n490), .A2(n528), .Y(n493) );
  NAND2X0_RVT U427 ( .A1(n330), .A2(n536), .Y(n348) );
  OR3X1_LVT U428 ( .A1(n487), .A2(n417), .A3(n348), .Y(n477) );
  AO21X1_LVT U429 ( .A1(n650), .A2(\mem1/tmp [4]), .A3(n477), .Y(n331) );
  MUX21X1_HVT U431 ( .A1(\top_mc1/sig_ir_out [4]), .A2(n679), .S0(n501), .Y(
        n260) );
  OA21X1_HVT U434 ( .A1(n443), .A2(n336), .A3(n442), .Y(n338) );
  MUX21X1_RVT U435 ( .A1(n333), .A2(n338), .S0(\top_mc1/sig_pc_out [3]), .Y(
        n335) );
  NAND2X0_RVT U437 ( .A1(n335), .A2(n334), .Y(n237) );
  INVX1_HVT U438 ( .A(\top_mc1/sig_ir_out [4]), .Y(n341) );
  MUX21X1_HVT U441 ( .A1(n339), .A2(n337), .S0(\top_mc1/sig_pc_out [3]), .Y(
        n340) );
  OAI222X1_RVT U442 ( .A1(n342), .A2(n341), .A3(n443), .A4(n340), .A5(n339), 
        .A6(n338), .Y(n236) );
  AND2X4_RVT U443 ( .A1(n505), .A2(n674), .Y(\mem_data1[2] ) );
  AO22X1_LVT U445 ( .A1(\mem_data1[2] ), .A2(n509), .A3(n508), .A4(\mem1/n [2]), .Y(n225) );
  AO22X1_LVT U448 ( .A1(\mem_data1[2] ), .A2(n486), .A3(n513), .A4(
        \mem1/xn [2]), .Y(n193) );
  INVX1_HVT U451 ( .A(n493), .Y(n344) );
  NAND2X0_RVT U452 ( .A1(n491), .A2(n490), .Y(n343) );
  NAND3X0_LVT U453 ( .A1(n647), .A2(n344), .A3(n343), .Y(n345) );
  AO21X1_LVT U455 ( .A1(n650), .A2(\mem1/tmp [2]), .A3(n346), .Y(n352) );
  AND2X1_RVT U459 ( .A1(n493), .A2(n452), .Y(n435) );
  MUX21X1_RVT U464 ( .A1(\top_mc1/sig_mdr_out [5]), .A2(n678), .S0(n623), .Y(
        n253) );
  NAND3X0_HVT U470 ( .A1(n687), .A2(\top_mc1/sig_ir_out [7]), .A3(
        \top_mc1/sig_mdr_out [5]), .Y(n357) );
  MUX21X1_RVT U472 ( .A1(\top_mc1/sig_acc_out [5]), .A2(n384), .S0(n664), .Y(
        n244) );
  NAND3X0_HVT U479 ( .A1(n686), .A2(\top_mc1/sig_ir_out [7]), .A3(
        \top_mc1/sig_mdr_out [1]), .Y(n364) );
  NAND3X0_HVT U480 ( .A1(n366), .A2(n365), .A3(n364), .Y(n385) );
  MUX21X1_RVT U481 ( .A1(\top_mc1/sig_acc_out [1]), .A2(n385), .S0(n664), .Y(
        n248) );
  NAND3X0_HVT U488 ( .A1(n688), .A2(\top_mc1/sig_ir_out [7]), .A3(
        \top_mc1/sig_mdr_out [3]), .Y(n371) );
  NAND3X0_HVT U489 ( .A1(n373), .A2(n372), .A3(n371), .Y(n387) );
  MUX21X1_RVT U490 ( .A1(\top_mc1/sig_acc_out [3]), .A2(n387), .S0(n664), .Y(
        n246) );
  OA21X1_HVT U503 ( .A1(n629), .A2(n431), .A3(n541), .Y(n249) );
  NAND3X0_HVT U511 ( .A1(n565), .A2(\top_mc1/sig_ir_out [7]), .A3(
        \top_mc1/sig_mdr_out [6]), .Y(n392) );
  XOR2X1_RVT U517 ( .A1(n399), .A2(n398), .Y(n401) );
  NAND2X0_RVT U518 ( .A1(n401), .A2(n400), .Y(n404) );
  MUX21X1_RVT U523 ( .A1(n408), .A2(n407), .S0(\top_mc1/sig_pc_out [1]), .Y(
        n410) );
  NAND2X0_RVT U525 ( .A1(n410), .A2(n409), .Y(n240) );
  AND2X4_RVT U526 ( .A1(n505), .A2(n579), .Y(\mem_data1[6] ) );
  AO22X1_LVT U528 ( .A1(\mem_data1[6] ), .A2(n509), .A3(n508), .A4(\mem1/n [6]), .Y(n221) );
  AO22X1_LVT U531 ( .A1(\mem_data1[6] ), .A2(n486), .A3(n513), .A4(
        \mem1/xn [6]), .Y(n189) );
  NAND2X0_RVT U533 ( .A1(\mem1/last_n [6]), .A2(n519), .Y(n416) );
  INVX1_RVT U534 ( .A(n411), .Y(n456) );
  INVX1_RVT U535 ( .A(n585), .Y(n455) );
  NAND2X0_RVT U537 ( .A1(\mem1/n [6]), .A2(n529), .Y(n414) );
  NAND2X0_RVT U538 ( .A1(\mem1/xn [6]), .A2(n520), .Y(n413) );
  XOR2X2_RVT U541 ( .A1(n493), .A2(n491), .Y(n419) );
  NAND2X0_RVT U542 ( .A1(n419), .A2(n487), .Y(n427) );
  OR3X2_RVT U545 ( .A1(n594), .A2(n421), .A3(n597), .Y(n462) );
  OA21X1_LVT U546 ( .A1(n685), .A2(n423), .A3(n462), .Y(n426) );
  NAND2X0_RVT U547 ( .A1(\mem1/one [6]), .A2(n521), .Y(n425) );
  MUX21X1_RVT U550 ( .A1(\top_mc1/sig_mdr_out [6]), .A2(mem_data2[6]), .S0(
        n623), .Y(n252) );
  MUX21X1_RVT U551 ( .A1(n579), .A2(n543), .S0(n431), .Y(n243) );
  MUX21X1_RVT U552 ( .A1(\top_mc1/sig_mdr_out [7]), .A2(n676), .S0(n623), .Y(
        n250) );
  MUX21X1_RVT U553 ( .A1(\top_mc1/sig_acc_out [7]), .A2(n544), .S0(n664), .Y(
        n242) );
  AND2X4_RVT U554 ( .A1(n505), .A2(\top_mc1/sig_acc_out [7]), .Y(
        \mem_data1[7] ) );
  AO22X1_RVT U555 ( .A1(\mem_data1[7] ), .A2(n507), .A3(n506), .A4(
        \mem1/tmp [7]), .Y(n196) );
  AO22X1_LVT U557 ( .A1(\mem_data1[7] ), .A2(n509), .A3(n508), .A4(\mem1/n [7]), .Y(n220) );
  NAND2X0_RVT U561 ( .A1(\mem1/tmp [7]), .A2(n650), .Y(n434) );
  NAND2X0_RVT U562 ( .A1(n521), .A2(\mem1/one [7]), .Y(n433) );
  NAND2X0_RVT U563 ( .A1(\mem1/xn1 [7]), .A2(n659), .Y(n432) );
  MUX21X1_HVT U570 ( .A1(n575), .A2(n676), .S0(n501), .Y(n265) );
  NAND2X0_RVT U573 ( .A1(n446), .A2(n445), .Y(n239) );
  AND2X4_RVT U574 ( .A1(n505), .A2(\top_mc1/sig_acc_out [5]), .Y(
        \mem_data1[5] ) );
  AO22X1_LVT U577 ( .A1(\mem_data1[5] ), .A2(n509), .A3(n508), .A4(\mem1/n [5]), .Y(n222) );
  AO22X1_LVT U578 ( .A1(\mem_data1[5] ), .A2(n486), .A3(n513), .A4(
        \mem1/xn [5]), .Y(n190) );
  NAND2X0_RVT U587 ( .A1(\mem1/n [5]), .A2(n529), .Y(n458) );
  NAND3X0_RVT U588 ( .A1(n456), .A2(n455), .A3(\mem1/tmp [5]), .Y(n457) );
  NAND2X0_RVT U591 ( .A1(n521), .A2(\mem1/one [5]), .Y(n461) );
  NAND2X0_RVT U592 ( .A1(\mem1/xn1 [5]), .A2(n661), .Y(n460) );
  MUX21X1_HVT U595 ( .A1(n653), .A2(n678), .S0(n501), .Y(n259) );
  NAND3X0_HVT U597 ( .A1(n470), .A2(n469), .A3(n468), .Y(
        \top_mc1/sig_nstate [1]) );
  AO22X1_LVT U600 ( .A1(\mem_data1[3] ), .A2(n486), .A3(n513), .A4(
        \mem1/xn [3]), .Y(n192) );
  NAND2X0_LVT U603 ( .A1(n483), .A2(n471), .Y(n472) );
  AO22X1_LVT U607 ( .A1(\mem_data1[3] ), .A2(n509), .A3(n508), .A4(\mem1/n [3]), .Y(n224) );
  NAND2X0_LVT U609 ( .A1(\mem1/last_n [3]), .A2(n582), .Y(n475) );
  NAND2X0_RVT U610 ( .A1(n521), .A2(\mem1/one [3]), .Y(n474) );
  NAND2X0_RVT U611 ( .A1(\mem1/xn [3]), .A2(n581), .Y(n473) );
  AO21X1_LVT U613 ( .A1(n650), .A2(\mem1/tmp [3]), .A3(n477), .Y(n479) );
  MUX21X1_HVT U615 ( .A1(\top_mc1/sig_ir_out [3]), .A2(n680), .S0(n501), .Y(
        n261) );
  AND2X4_RVT U616 ( .A1(n505), .A2(\top_mc1/sig_acc_out [1]), .Y(
        \mem_data1[1] ) );
  AO22X1_RVT U617 ( .A1(\mem_data1[1] ), .A2(n507), .A3(n506), .A4(
        \mem1/tmp [1]), .Y(n202) );
  AO22X1_LVT U618 ( .A1(\mem_data1[1] ), .A2(n509), .A3(n508), .A4(\mem1/n [1]), .Y(n226) );
  INVX1_RVT U620 ( .A(\mem_data1[1] ), .Y(n482) );
  AO22X1_LVT U630 ( .A1(\mem1/xn1 [1]), .A2(n627), .A3(n529), .A4(\mem1/n [1]), 
        .Y(n497) );
  AO21X1_LVT U631 ( .A1(n521), .A2(\mem1/one [1]), .A3(n497), .Y(n498) );
  MUX21X1_HVT U634 ( .A1(\top_mc1/sig_ir_out [1]), .A2(n682), .S0(n501), .Y(
        n263) );
  AO22X1_LVT U640 ( .A1(\mem_data1[0] ), .A2(n509), .A3(n508), .A4(\mem1/n [0]), .Y(n227) );
  MUX21X1_LVT U645 ( .A1(n518), .A2(\mem1/xn1 [0]), .S0(n517), .Y(n235) );
  NAND2X0_RVT U647 ( .A1(n521), .A2(\mem1/one [0]), .Y(n522) );
  NAND2X0_RVT U649 ( .A1(n648), .A2(\mem1/tmp [0]), .Y(n533) );
  NAND2X0_RVT U651 ( .A1(\mem1/n [0]), .A2(n529), .Y(n530) );
  AND2X1_HVT U654 ( .A1(n636), .A2(mem_data2[0]), .Y(mem_data_in[0]) );
  AND2X1_HVT U655 ( .A1(n636), .A2(mem_data2[1]), .Y(mem_data_in[1]) );
  AND2X1_HVT U656 ( .A1(n636), .A2(mem_data2[2]), .Y(mem_data_in[2]) );
  AND2X1_HVT U657 ( .A1(n636), .A2(mem_data2[3]), .Y(mem_data_in[3]) );
  AND2X1_HVT U658 ( .A1(n636), .A2(mem_data2[4]), .Y(mem_data_in[4]) );
  AND2X1_HVT U659 ( .A1(n636), .A2(mem_data2[5]), .Y(mem_data_in[5]) );
  AND2X1_HVT U660 ( .A1(n636), .A2(mem_data2[6]), .Y(mem_data_in[6]) );
  AND2X1_HVT U661 ( .A1(n636), .A2(mem_data2[7]), .Y(mem_data_in[7]) );
  INVX8_HVT U286 ( .A(reset), .Y(n561) );
  NBUFFX4_HVT U287 ( .A(reset), .Y(n562) );
  INVX8_HVT U288 ( .A(n562), .Y(n563) );
  INVX1_HVT U292 ( .A(n579), .Y(n565) );
  INVX1_HVT U309 ( .A(n577), .Y(n567) );
  NBUFFX4_HVT U495 ( .A(\top_mc1/sig_acc_out [4]), .Y(n577) );
  AO21X1_LVT U632 ( .A1(\mem1/tmp [1]), .A2(n650), .A3(n498), .Y(n499) );
  NAND4X0_LVT U548 ( .A1(n523), .A2(n427), .A3(n426), .A4(n425), .Y(n428) );
  MUX21X1_LVT U622 ( .A1(n484), .A2(\mem1/last_n [1]), .S0(n510), .Y(n218) );
  NAND4X0_LVT U564 ( .A1(n434), .A2(n433), .A3(n462), .A4(n432), .Y(n441) );
  AND2X1_RVT U325 ( .A1(n290), .A2(\top_mc1/sig_ir_out [6]), .Y(n284) );
  INVX4_LVT U360 ( .A(n306), .Y(n307) );
  INVX4_LVT U381 ( .A(n314), .Y(n320) );
  AND2X2_LVT U294 ( .A1(n268), .A2(\top_mc1/sig_state_out [1]), .Y(n306) );
  NAND4X0_LVT U589 ( .A1(n531), .A2(n459), .A3(n458), .A4(n457), .Y(n465) );
  NAND4X0_LVT U612 ( .A1(n476), .A2(n475), .A3(n474), .A4(n473), .Y(n480) );
  NAND2X0_LVT U585 ( .A1(n527), .A2(n452), .Y(n453) );
  MUX21X1_LVT U643 ( .A1(n514), .A2(\mem1/xn [0]), .S0(n513), .Y(n195) );
  AND2X4_LVT U326 ( .A1(n284), .A2(n283), .Y(n505) );
  NAND4X0_LVT U539 ( .A1(n416), .A2(n415), .A3(n414), .A4(n413), .Y(n429) );
  AND3X2_LVT U411 ( .A1(n592), .A2(n320), .A3(n347), .Y(n529) );
  OR2X2_LVT U380 ( .A1(n634), .A2(n420), .Y(n314) );
  OA22X1_LVT U653 ( .A1(mem_data2[0]), .A2(n636), .A3(n535), .A4(n534), .Y(
        n187) );
  AO22X1_LVT U387 ( .A1(\mem_data1[4] ), .A2(n486), .A3(n513), .A4(
        \mem1/xn [4]), .Y(n191) );
  NOR2X2_LVT U290 ( .A1(\top_mc1/sig_state_out [2]), .A2(
        \top_mc1/sig_state_out [0]), .Y(n268) );
  AND2X1_LVT U376 ( .A1(n312), .A2(n316), .Y(n503) );
  AO22X1_LVT U576 ( .A1(\mem_data1[5] ), .A2(n481), .A3(n655), .A4(
        \mem1/one [5]), .Y(n206) );
  AO22X1_LVT U556 ( .A1(\mem_data1[7] ), .A2(n481), .A3(n655), .A4(
        \mem1/one [7]), .Y(n204) );
  AO22X1_LVT U527 ( .A1(\mem_data1[6] ), .A2(n481), .A3(n655), .A4(
        \mem1/one [6]), .Y(n205) );
  AO22X1_LVT U377 ( .A1(\mem_data1[4] ), .A2(n481), .A3(n655), .A4(
        \mem1/one [4]), .Y(n207) );
  AND2X2_LVT U369 ( .A1(n663), .A2(n308), .Y(n521) );
  MUX21X2_LVT U367 ( .A1(n607), .A2(n616), .S0(\top_mc1/sig_state_out [1]), 
        .Y(n328) );
  AOI22X1_LVT U625 ( .A1(n520), .A2(\mem1/xn [1]), .A3(n519), .A4(
        \mem1/last_n [1]), .Y(n496) );
  AOI22X1_LVT U608 ( .A1(n659), .A2(\mem1/xn1 [3]), .A3(n529), .A4(\mem1/n [3]), .Y(n476) );
  OA22X1_LVT U614 ( .A1(mem_data2[3]), .A2(n636), .A3(n480), .A4(n479), .Y(
        n184) );
  OA22X1_LVT U633 ( .A1(mem_data2[1]), .A2(n636), .A3(n500), .A4(n499), .Y(
        n186) );
  NAND2X0_LVT U379 ( .A1(n317), .A2(n328), .Y(n420) );
  AO21X1_LVT U460 ( .A1(n492), .A2(n435), .A3(n586), .Y(n437) );
  OR3X1_LVT U426 ( .A1(n329), .A2(n421), .A3(n412), .Y(n330) );
  OA22X1_LVT U569 ( .A1(mem_data2[7]), .A2(n636), .A3(n440), .A4(n441), .Y(
        n180) );
  OA22X1_LVT U462 ( .A1(mem_data2[2]), .A2(n636), .A3(n352), .A4(n351), .Y(
        n185) );
  NAND4X0_LVT U652 ( .A1(n533), .A2(n532), .A3(n531), .A4(n530), .Y(n534) );
  NAND2X0_LVT U581 ( .A1(n647), .A2(n597), .Y(n449) );
  AO22X1_LVT U619 ( .A1(\mem_data1[1] ), .A2(n481), .A3(n655), .A4(
        \mem1/one [1]), .Y(n210) );
  AO22X1_LVT U599 ( .A1(\mem_data1[3] ), .A2(n481), .A3(n655), .A4(
        \mem1/one [3]), .Y(n208) );
  AO22X1_LVT U446 ( .A1(\mem_data1[2] ), .A2(n481), .A3(n655), .A4(
        \mem1/one [2]), .Y(n209) );
  OA22X1_LVT U594 ( .A1(mem_data2[5]), .A2(n636), .A3(n465), .A4(n464), .Y(
        n182) );
  MUX21X2_LVT U366 ( .A1(n618), .A2(n590), .S0(\top_mc1/sig_state_out [1]), 
        .Y(n421) );
  AND2X1_LVT U386 ( .A1(n313), .A2(n316), .Y(n513) );
  OA22X1_LVT U549 ( .A1(mem_data2[6]), .A2(n636), .A3(n429), .A4(n428), .Y(
        n181) );
  AND2X1_LVT U324 ( .A1(n619), .A2(\top_mc1/sig_ir_out [7]), .Y(n290) );
  MUX21X2_LVT U361 ( .A1(\top_mc1/sig_ir_out [1]), .A2(\top_mc1/sig_pc_out [1]), .S0(n307), .Y(n528) );
  AO22X1_LVT U559 ( .A1(\mem_data1[7] ), .A2(n486), .A3(n513), .A4(
        \mem1/xn [7]), .Y(n188) );
  OR3X1_LVT U461 ( .A1(n350), .A2(n349), .A3(n437), .Y(n351) );
  MUX21X2_LVT U362 ( .A1(\top_mc1/sig_ir_out [0]), .A2(n601), .S0(n307), .Y(
        n347) );
  OR3X1_LVT U568 ( .A1(n439), .A2(n438), .A3(n437), .Y(n440) );
  MUX21X1_LVT U364 ( .A1(n633), .A2(n635), .S0(\top_mc1/sig_state_out [1]), 
        .Y(n317) );
  AO22X1_LVT U624 ( .A1(\mem_data1[1] ), .A2(n486), .A3(n513), .A4(
        \mem1/xn [1]), .Y(n194) );
  NAND3X0_LVT U648 ( .A1(n524), .A2(n523), .A3(n522), .Y(n535) );
  AND2X1_LVT U407 ( .A1(n649), .A2(n563), .Y(n507) );
  AND3X1_LVT U586 ( .A1(n454), .A2(n536), .A3(n453), .Y(n459) );
  AND2X1_LVT U363 ( .A1(n657), .A2(n662), .Y(n489) );
  DFFARX1_RVT \mem1/mem_data2_reg[5]  ( .D(n182), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n678) );
  OR2X1_RVT U313 ( .A1(n691), .A2(n575), .Y(n278) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[5]  ( .D(n244), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [5]), .QN(n687) );
  DFFARX1_RVT \mem1/mem_data2_reg[1]  ( .D(n186), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n682) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[6]  ( .D(n243), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [6]) );
  DFFARX1_RVT \mem1/mem_data2_reg[3]  ( .D(n184), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n680) );
  OR2X1_RVT U310 ( .A1(\top_mc1/sig_ir_out [6]), .A2(n619), .Y(n279) );
  DFFARX1_RVT \mem1/mem_data2_reg[2]  ( .D(n185), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n681) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[7]  ( .D(n242), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [7]), .QN(n580) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[4]  ( .D(n245), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [4]) );
  DFFARX1_RVT \mem1/mem_data2_reg[7]  ( .D(n180), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n676) );
  DFFARX1_RVT \mem1/mem_data2_reg[4]  ( .D(n183), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n679) );
  DFFARX1_RVT \mem1/mem_data2_reg[6]  ( .D(n181), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n677) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[1]  ( .D(n248), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [1]), .QN(n686) );
  DFFARX1_RVT \mem1/mem_data2_reg[0]  ( .D(n187), .CLK(sig_n_clk), .RSTB(n563), 
        .Q(n683) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[3]  ( .D(n246), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [3]), .QN(n688) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[2]  ( .D(n247), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [2]), .QN(n689) );
  AND2X1_RVT U635 ( .A1(n505), .A2(n690), .Y(n516) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[0]  ( .D(n264), .CLK(sig_p_clk), .RSTB(
        n563), .Q(\top_mc1/sig_ir_out [0]) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[1]  ( .D(n263), .CLK(sig_p_clk), .RSTB(
        n563), .Q(\top_mc1/sig_ir_out [1]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[0]  ( .D(n249), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_acc_out [0]), .QN(n690) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[1]  ( .D(n240), .CLK(sig_p_clk), 
        .RSTB(n563), .Q(\top_mc1/sig_pc_out [1]) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[0]  ( .D(n239), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_pc_out [0]), .QN(n600) );
  NAND2X0_RVT U642 ( .A1(n516), .A2(n520), .Y(n514) );
  NAND2X0_RVT U644 ( .A1(n516), .A2(n659), .Y(n518) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[3]  ( .D(n261), .CLK(sig_p_clk), .RSTB(
        n563), .Q(\top_mc1/sig_ir_out [3]), .QN(n615) );
  INVX1_RVT U365 ( .A(n317), .Y(n451) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[6]  ( .D(n258), .CLK(sig_p_clk), .RSTB(
        n561), .Q(\top_mc1/sig_ir_out [6]), .QN(n611) );
  NAND3X0_RVT U536 ( .A1(n456), .A2(n455), .A3(\mem1/tmp [6]), .Y(n415) );
  AOI22X1_RVT U416 ( .A1(n659), .A2(\mem1/xn1 [4]), .A3(n529), .A4(\mem1/n [4]), .Y(n327) );
  AND2X1_RVT U424 ( .A1(n634), .A2(n328), .Y(n492) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[4]  ( .D(n260), .CLK(sig_p_clk), .RSTB(
        n561), .Q(\top_mc1/sig_ir_out [4]), .QN(n589) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[3]  ( .D(n237), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_pc_out [3]), .QN(n606) );
  AND2X1_RVT U397 ( .A1(n659), .A2(n563), .Y(n485) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[5]  ( .D(n259), .CLK(sig_p_clk), .RSTB(
        n561), .QN(n619) );
  AO22X1_RVT U580 ( .A1(\mem_data1[5] ), .A2(n625), .A3(n517), .A4(
        \mem1/xn1 [5]), .Y(n230) );
  AO22X1_RVT U530 ( .A1(\mem_data1[6] ), .A2(n485), .A3(n517), .A4(
        \mem1/xn1 [6]), .Y(n229) );
  AO22X1_RVT U444 ( .A1(n620), .A2(\mem_data1[2] ), .A3(n517), .A4(
        \mem1/xn1 [2]), .Y(n233) );
  AO22X1_RVT U560 ( .A1(\mem_data1[7] ), .A2(n626), .A3(n517), .A4(
        \mem1/xn1 [7]), .Y(n228) );
  AO22X1_RVT U400 ( .A1(\mem_data1[4] ), .A2(n485), .A3(n517), .A4(
        \mem1/xn1 [4]), .Y(n231) );
  AO22X1_RVT U623 ( .A1(n625), .A2(\mem_data1[1] ), .A3(n517), .A4(
        \mem1/xn1 [1]), .Y(n234) );
  AND3X1_RVT U368 ( .A1(n451), .A2(n421), .A3(n328), .Y(n308) );
  NAND2X0_RVT U621 ( .A1(n483), .A2(n482), .Y(n484) );
  AO22X1_RVT U641 ( .A1(\mem_data1[0] ), .A2(n511), .A3(n510), .A4(
        \mem1/last_n [0]), .Y(n219) );
  AO22X1_RVT U393 ( .A1(\mem_data1[4] ), .A2(n511), .A3(n510), .A4(
        \mem1/last_n [4]), .Y(n215) );
  AO22X1_RVT U449 ( .A1(\mem_data1[2] ), .A2(n507), .A3(n506), .A4(
        \mem1/tmp [2]), .Y(n201) );
  AO22X1_RVT U529 ( .A1(\mem_data1[6] ), .A2(n511), .A3(n510), .A4(
        \mem1/last_n [6]), .Y(n213) );
  AO22X1_RVT U532 ( .A1(\mem_data1[6] ), .A2(n507), .A3(n506), .A4(
        \mem1/tmp [6]), .Y(n197) );
  AO22X1_RVT U575 ( .A1(\mem_data1[5] ), .A2(n507), .A3(n506), .A4(
        \mem1/tmp [5]), .Y(n198) );
  AO22X1_RVT U579 ( .A1(\mem_data1[5] ), .A2(n511), .A3(n510), .A4(
        \mem1/last_n [5]), .Y(n214) );
  AO22X1_RVT U558 ( .A1(\mem_data1[7] ), .A2(n511), .A3(n510), .A4(
        \mem1/last_n [7]), .Y(n212) );
  AO22X1_RVT U409 ( .A1(\mem_data1[4] ), .A2(n507), .A3(n506), .A4(
        \mem1/tmp [4]), .Y(n199) );
  AO22X1_RVT U447 ( .A1(\mem_data1[2] ), .A2(n511), .A3(n510), .A4(
        \mem1/last_n [2]), .Y(n217) );
  AOI22X1_RVT U650 ( .A1(n662), .A2(n527), .A3(n661), .A4(\mem1/xn1 [0]), .Y(
        n532) );
  AOI22X1_RVT U646 ( .A1(n520), .A2(\mem1/xn [0]), .A3(n582), .A4(
        \mem1/last_n [0]), .Y(n524) );
  AO22X1_RVT U456 ( .A1(n659), .A2(\mem1/xn1 [2]), .A3(n529), .A4(\mem1/n [2]), 
        .Y(n350) );
  AO22X1_RVT U457 ( .A1(\mem1/xn [2]), .A2(n581), .A3(n582), .A4(
        \mem1/last_n [2]), .Y(n349) );
  AO22X1_RVT U567 ( .A1(n529), .A2(\mem1/n [7]), .A3(n588), .A4(n487), .Y(n438) );
  AND2X1_RVT U584 ( .A1(n487), .A2(n490), .Y(n527) );
  NAND3X0_RVT U628 ( .A1(n493), .A2(n492), .A3(n491), .Y(n494) );
  AND2X1_RVT U601 ( .A1(n505), .A2(n582), .Y(n483) );
  NBUFFX4_RVT U295 ( .A(n306), .Y(n283) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[4]  ( .D(n236), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_pc_out [4]), .QN(n617) );
  NBUFFX4_HVT U478 ( .A(\top_mc1/sig_ir_out [7]), .Y(n575) );
  FADDX1_RVT U476 ( .A(\top_mc1/sig_mdr_out [1]), .B(\top_mc1/sig_acc_out [1]), 
        .CI(n361), .CO(n300), .S(n362) );
  INVX1_HVT U318 ( .A(n602), .Y(n277) );
  FADDX1_RVT U353 ( .A(\top_mc1/sig_mdr_out [2]), .B(\top_mc1/sig_acc_out [2]), 
        .CI(n300), .CO(n368), .S(n292) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[4]  ( .D(n254), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [4]) );
  FADDX1_RVT U485 ( .A(\top_mc1/sig_mdr_out [3]), .B(\top_mc1/sig_acc_out [3]), 
        .CI(n368), .CO(n354), .S(n369) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[5]  ( .D(n253), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [5]) );
  NAND2X0_HVT U300 ( .A1(n653), .A2(n283), .Y(n269) );
  FADDX1_RVT U467 ( .A(\top_mc1/sig_mdr_out [4]), .B(n577), .CI(n354), .CO(
        n389), .S(n301) );
  OR2X1_HVT U301 ( .A1(n575), .A2(n269), .Y(n470) );
  INVX1_HVT U306 ( .A(n269), .Y(n270) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[7]  ( .D(n250), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [7]) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[6]  ( .D(n252), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(\top_mc1/sig_mdr_out [6]) );
  INVX1_HVT U322 ( .A(n430), .Y(n469) );
  FADDX1_RVT U508 ( .A(\top_mc1/sig_mdr_out [5]), .B(\top_mc1/sig_acc_out [5]), 
        .CI(n389), .CO(n397), .S(n355) );
  XOR2X1_HVT U516 ( .A1(\top_mc1/sig_acc_out [7]), .A2(
        \top_mc1/sig_mdr_out [7]), .Y(n398) );
  NBUFFX4_HVT U337 ( .A(n290), .Y(n395) );
  FADDX1_RVT U515 ( .A(\top_mc1/sig_mdr_out [6]), .B(n579), .CI(n397), .CO(
        n399), .S(n390) );
  INVX1_RVT U398 ( .A(n627), .Y(n423) );
  MUX21X1_HVT U493 ( .A1(n395), .A2(n653), .S0(n375), .Y(n374) );
  MUX21X2_HVT U351 ( .A1(n395), .A2(n653), .S0(\top_mc1/sig_mdr_out [4]), .Y(
        n299) );
  MUX21X1_HVT U513 ( .A1(n395), .A2(n653), .S0(\top_mc1/sig_mdr_out [7]), .Y(
        n396) );
  MUX21X1_HVT U465 ( .A1(n395), .A2(n653), .S0(\top_mc1/sig_mdr_out [5]), .Y(
        n353) );
  MUX21X1_HVT U506 ( .A1(n395), .A2(n653), .S0(\top_mc1/sig_mdr_out [6]), .Y(
        n388) );
  MUX21X1_HVT U338 ( .A1(n395), .A2(n653), .S0(\top_mc1/sig_mdr_out [2]), .Y(
        n291) );
  MUX21X1_HVT U474 ( .A1(n395), .A2(n653), .S0(\top_mc1/sig_mdr_out [1]), .Y(
        n360) );
  MUX21X1_HVT U483 ( .A1(n395), .A2(n653), .S0(\top_mc1/sig_mdr_out [3]), .Y(
        n367) );
  AND3X1_HVT U432 ( .A1(n591), .A2(\top_mc1/sig_pc_out [0]), .A3(
        \top_mc1/sig_pc_out [1]), .Y(n336) );
  INVX1_HVT U439 ( .A(\top_mc1/sig_pc_out [4]), .Y(n339) );
  INVX1_HVT U330 ( .A(n591), .Y(n287) );
  OR2X1_RVT U333 ( .A1(n444), .A2(n406), .Y(n442) );
  INVX2_RVT U370 ( .A(n536), .Y(n573) );
  AO21X1_RVT U627 ( .A1(n490), .A2(n663), .A3(n651), .Y(n495) );
  NOR2X2_HVT U340 ( .A1(n653), .A2(\top_mc1/sig_ir_out [7]), .Y(n400) );
  AND2X1_RVT U425 ( .A1(n493), .A2(n492), .Y(n417) );
  NAND3X0_RVT U583 ( .A1(n604), .A2(n634), .A3(n489), .Y(n454) );
  AO22X1_RVT U565 ( .A1(\mem1/xn [7]), .A2(n581), .A3(n519), .A4(
        \mem1/last_n [7]), .Y(n439) );
  NAND2X0_HVT U440 ( .A1(n336), .A2(n339), .Y(n337) );
  NAND2X0_HVT U339 ( .A1(n291), .A2(n674), .Y(n296) );
  NAND2X0_HVT U484 ( .A1(n367), .A2(\top_mc1/sig_acc_out [3]), .Y(n373) );
  NAND2X0_HVT U494 ( .A1(n374), .A2(n629), .Y(n383) );
  NAND2X0_HVT U501 ( .A1(n400), .A2(n380), .Y(n381) );
  NAND2X0_HVT U514 ( .A1(n396), .A2(\top_mc1/sig_acc_out [7]), .Y(n405) );
  NAND2X0_HVT U433 ( .A1(n406), .A2(n336), .Y(n333) );
  NAND2X0_HVT U507 ( .A1(n388), .A2(n579), .Y(n394) );
  NAND2X0_HVT U466 ( .A1(n353), .A2(\top_mc1/sig_acc_out [5]), .Y(n359) );
  NAND2X0_HVT U486 ( .A1(n400), .A2(n369), .Y(n372) );
  NAND2X0_HVT U354 ( .A1(n400), .A2(n301), .Y(n304) );
  NAND2X0_HVT U343 ( .A1(n400), .A2(n292), .Y(n295) );
  NAND2X0_HVT U477 ( .A1(n400), .A2(n362), .Y(n365) );
  NAND2X0_HVT U468 ( .A1(n400), .A2(n355), .Y(n358) );
  NAND2X0_HVT U509 ( .A1(n390), .A2(n400), .Y(n393) );
  NAND2X0_HVT U475 ( .A1(n360), .A2(\top_mc1/sig_acc_out [1]), .Y(n366) );
  NAND2X0_HVT U331 ( .A1(n287), .A2(\top_mc1/sig_pc_out [0]), .Y(n286) );
  NAND2X0_HVT U522 ( .A1(n406), .A2(\top_mc1/sig_pc_out [0]), .Y(n408) );
  NAND3X0_HVT U496 ( .A1(n690), .A2(n575), .A3(n375), .Y(n382) );
  INVX1_HVT U602 ( .A(\mem_data1[3] ), .Y(n471) );
  AND3X2_HVT U348 ( .A1(n298), .A2(\top_mc1/sig_state_out [1]), .A3(n467), .Y(
        n431) );
  NAND3X0_HVT U520 ( .A1(n580), .A2(\top_mc1/sig_ir_out [7]), .A3(
        \top_mc1/sig_mdr_out [7]), .Y(n403) );
  NAND2X0_HVT U436 ( .A1(n444), .A2(\top_mc1/sig_ir_out [3]), .Y(n334) );
  NAND2X0_HVT U596 ( .A1(n467), .A2(n691), .Y(n468) );
  NAND4X0_RVT U502 ( .A1(n383), .A2(n431), .A3(n382), .A4(n381), .Y(n541) );
  INVX1_HVT U308 ( .A(n444), .Y(n342) );
  NAND3X0_RVT U471 ( .A1(n359), .A2(n358), .A3(n357), .Y(n384) );
  MUX21X1_HVT U571 ( .A1(n443), .A2(n442), .S0(\top_mc1/sig_pc_out [0]), .Y(
        n446) );
  NAND2X0_HVT U524 ( .A1(n444), .A2(\top_mc1/sig_ir_out [1]), .Y(n409) );
  NAND2X0_HVT U572 ( .A1(n444), .A2(\top_mc1/sig_ir_out [0]), .Y(n445) );
  NAND3X0_RVT U512 ( .A1(n394), .A2(n393), .A3(n392), .Y(n543) );
  AND2X1_RVT U390 ( .A1(n582), .A2(n563), .Y(n511) );
  AND2X1_RVT U412 ( .A1(n529), .A2(n563), .Y(n509) );
  AND2X1_RVT U384 ( .A1(n563), .A2(n520), .Y(n486) );
  MUX21X1_HVT U463 ( .A1(\top_mc1/sig_mdr_out [2]), .A2(mem_data2[2]), .S0(
        n623), .Y(n256) );
  MUX21X1_HVT U492 ( .A1(n375), .A2(mem_data2[0]), .S0(n623), .Y(n251) );
  INVX1_HVT U504 ( .A(n664), .Y(n552) );
  MUX21X1_HVT U482 ( .A1(\top_mc1/sig_mdr_out [3]), .A2(n680), .S0(n623), .Y(
        n255) );
  MUX21X1_HVT U473 ( .A1(\top_mc1/sig_mdr_out [1]), .A2(n682), .S0(n623), .Y(
        n257) );
  NAND3X0_RVT U521 ( .A1(n405), .A2(n404), .A3(n403), .Y(n544) );
  NAND2X0_HVT U302 ( .A1(n573), .A2(n470), .Y(\top_mc1/sig_nstate [0]) );
  AND2X4_LVT U598 ( .A1(n505), .A2(\top_mc1/sig_acc_out [3]), .Y(
        \mem_data1[3] ) );
  AO22X1_LVT U605 ( .A1(n620), .A2(\mem_data1[3] ), .A3(n517), .A4(
        \mem1/xn1 [3]), .Y(n232) );
  AO22X1_LVT U606 ( .A1(\mem_data1[3] ), .A2(n507), .A3(n506), .A4(
        \mem1/tmp [3]), .Y(n200) );
  NBUFFX2_LVT U458 ( .A(n347), .Y(n452) );
  NAND2X0_LVT U374 ( .A1(n521), .A2(n643), .Y(n312) );
  AO22X1_LVT U454 ( .A1(n345), .A2(n487), .A3(n521), .A4(\mem1/one [2]), .Y(
        n346) );
  NAND4X0_LVT U593 ( .A1(n463), .A2(n460), .A3(n461), .A4(n462), .Y(n464) );
  NOR4X1_LVT U505 ( .A1(n387), .A2(n386), .A3(n385), .A4(n384), .Y(n551) );
  NBUFFX2_LVT U296 ( .A(n503), .Y(n655) );
  NAND4X0_LVT U355 ( .A1(n327), .A2(n324), .A3(n325), .A4(n326), .Y(n642) );
  MUX21X1_RVT U373 ( .A1(n584), .A2(\mem1/one [0]), .S0(n503), .Y(n211) );
  NBUFFX4_HVT U378 ( .A(n677), .Y(mem_data2[6]) );
  NBUFFX4_HVT U388 ( .A(n679), .Y(mem_data2[4]) );
  NBUFFX4_HVT U391 ( .A(n681), .Y(mem_data2[2]) );
  NBUFFX4_HVT U392 ( .A(n683), .Y(mem_data2[0]) );
  OR2X1_RVT U406 ( .A1(n314), .A2(n599), .Y(n598) );
  INVX1_HVT U418 ( .A(n608), .Y(n609) );
  INVX1_RVT U450 ( .A(n617), .Y(n618) );
  NAND2X0_RVT U636 ( .A1(n521), .A2(n516), .Y(n584) );
  NAND2X0_RVT U637 ( .A1(n330), .A2(n536), .Y(n586) );
  NAND2X0_RVT U665 ( .A1(n493), .A2(n452), .Y(n588) );
  INVX1_RVT U667 ( .A(n589), .Y(n590) );
  INVX1_RVT U671 ( .A(n662), .Y(n592) );
  OR2X2_RVT U674 ( .A1(n528), .A2(n657), .Y(n597) );
  NAND2X0_LVT U675 ( .A1(n490), .A2(n328), .Y(n594) );
  OR2X1_RVT U677 ( .A1(n597), .A2(n598), .Y(n326) );
  INVX1_RVT U678 ( .A(n600), .Y(n601) );
  INVX1_RVT U679 ( .A(n621), .Y(n633) );
  INVX1_RVT U680 ( .A(n606), .Y(n607) );
  AND2X1_RVT U682 ( .A1(n494), .A2(n495), .Y(n612) );
  NAND2X0_RVT U683 ( .A1(n613), .A2(n308), .Y(n325) );
  AND2X1_RVT U684 ( .A1(n663), .A2(\mem1/one [4]), .Y(n613) );
  NAND3X0_RVT U685 ( .A1(n612), .A2(n496), .A3(n636), .Y(n500) );
  INVX1_RVT U686 ( .A(n615), .Y(n616) );
  AND2X1_RVT U687 ( .A1(n659), .A2(n563), .Y(n620) );
  INVX2_RVT U689 ( .A(n624), .Y(n623) );
  INVX1_HVT U690 ( .A(n430), .Y(n624) );
  AND2X1_RVT U691 ( .A1(n659), .A2(n563), .Y(n625) );
  AND2X1_RVT U692 ( .A1(n659), .A2(n563), .Y(n626) );
  INVX1_HVT U693 ( .A(n690), .Y(n629) );
  INVX1_HVT U698 ( .A(n638), .Y(n637) );
  INVX1_HVT U699 ( .A(\top_mc1/sig_ir_out [6]), .Y(n638) );
  OA22X1_LVT U704 ( .A1(mem_data2[4]), .A2(n636), .A3(n331), .A4(n642), .Y(
        n183) );
  AND3X2_LVT U706 ( .A1(n320), .A2(n491), .A3(n662), .Y(n659) );
  MUX21X2_LVT U707 ( .A1(\top_mc1/sig_ir_out [1]), .A2(\top_mc1/sig_pc_out [1]), .S0(n307), .Y(n662) );
  MUX21X2_LVT U708 ( .A1(\top_mc1/sig_ir_out [0]), .A2(\top_mc1/sig_pc_out [0]), .S0(n307), .Y(n657) );
  AND2X1_LVT U709 ( .A1(n662), .A2(n657), .Y(n663) );
  INVX1_RVT U711 ( .A(n489), .Y(n647) );
  AND2X1_LVT U712 ( .A1(n662), .A2(n657), .Y(n660) );
  INVX1_RVT U713 ( .A(n319), .Y(n648) );
  INVX1_LVT U714 ( .A(n319), .Y(n650) );
  AO22X1_RVT U715 ( .A1(n507), .A2(\mem_data1[0] ), .A3(n506), .A4(
        \mem1/tmp [0]), .Y(n203) );
  OR2X1_RVT U716 ( .A1(n585), .A2(n411), .Y(n658) );
  AND2X2_LVT U717 ( .A1(n656), .A2(n316), .Y(n510) );
  NAND2X0_LVT U718 ( .A1(n646), .A2(n582), .Y(n656) );
  AND3X1_RVT U719 ( .A1(n320), .A2(n491), .A3(n662), .Y(n661) );
  NBUFFX4_HVT U720 ( .A(n431), .Y(n664) );
  NBUFFX2_HVT U721 ( .A(n676), .Y(mem_data2[7]) );
  NBUFFX2_HVT U722 ( .A(n680), .Y(mem_data2[3]) );
  NBUFFX2_HVT U723 ( .A(n682), .Y(mem_data2[1]) );
  NBUFFX2_HVT U724 ( .A(\top_mc1/sig_acc_out [2]), .Y(n674) );
  DFFARX2_LVT \top_mc1/ir1/ir_out_reg[7]  ( .D(n265), .CLK(sig_p_clk), .RSTB(
        n561), .Q(\top_mc1/sig_ir_out [7]), .QN(n610) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[2]  ( .D(n262), .CLK(sig_p_clk), .RSTB(
        n563), .Q(n587), .QN(n614) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[2]  ( .D(n238), .CLK(sig_p_clk), 
        .RSTB(n561), .Q(n591), .QN(n621) );
  INVX1_RVT U639 ( .A(n614), .Y(n635) );
  NBUFFX2_HVT U491 ( .A(\top_mc1/sig_mdr_out [0]), .Y(n375) );
  NBUFFX4_HVT U664 ( .A(\top_mc1/sig_acc_out [6]), .Y(n579) );
  INVX2_LVT U327 ( .A(n505), .Y(n311) );
  OR2X1_RVT U402 ( .A1(n347), .A2(n490), .Y(n412) );
  INVX2_LVT U394 ( .A(n347), .Y(n491) );
  OR2X1_LVT U404 ( .A1(n634), .A2(n329), .Y(n411) );
  INVX4_RVT U697 ( .A(n573), .Y(n636) );
  INVX0_LVT U710 ( .A(n319), .Y(n649) );
  NBUFFX2_HVT U703 ( .A(n678), .Y(mem_data2[5]) );
  OR2X1_LVT U405 ( .A1(n585), .A2(n411), .Y(n319) );
  AND2X1_HVT U289 ( .A1(n378), .A2(n377), .Y(n380) );
  OR2X1_HVT U291 ( .A1(n375), .A2(n629), .Y(n378) );
  NOR3X0_HVT U293 ( .A1(n279), .A2(n278), .A3(n277), .Y(n281) );
  INVX2_HVT U297 ( .A(n619), .Y(n653) );
  MUX21X1_LVT U298 ( .A1(n472), .A2(\mem1/last_n [3]), .S0(n510), .Y(n216) );
  AO21X1_LVT U299 ( .A1(\mem1/temp ), .A2(n658), .A3(n644), .Y(n506) );
  OAI21X1_LVT U311 ( .A1(n529), .A2(n684), .A3(n643), .Y(n508) );
  AND2X2_RVT U312 ( .A1(\top_mc1/sig_acc_out [0]), .A2(n505), .Y(
        \mem_data1[0] ) );
  AND2X1_RVT U314 ( .A1(n563), .A2(n521), .Y(n481) );
  NOR2X1_RVT U315 ( .A1(n573), .A2(n417), .Y(n523) );
  AOI22X1_RVT U316 ( .A1(\mem1/xn [5]), .A2(n520), .A3(\mem1/last_n [5]), .A4(
        n519), .Y(n463) );
  NAND3X0_LVT U317 ( .A1(n449), .A2(n604), .A3(n487), .Y(n531) );
  INVX0_RVT U319 ( .A(n643), .Y(n644) );
  NOR2X1_LVT U320 ( .A1(n314), .A2(n447), .Y(n582) );
  NOR2X1_LVT U323 ( .A1(n314), .A2(n447), .Y(n519) );
  AND2X1_LVT U328 ( .A1(n320), .A2(n660), .Y(n581) );
  AOI21X1_LVT U344 ( .A1(\mem1/temp ), .A2(n311), .A3(n562), .Y(n646) );
  INVX0_RVT U371 ( .A(n487), .Y(n651) );
  OR2X1_LVT U372 ( .A1(n657), .A2(n528), .Y(n447) );
  AND3X1_RVT U382 ( .A1(n320), .A2(n662), .A3(n491), .Y(n627) );
  AND2X2_LVT U383 ( .A1(n320), .A2(n660), .Y(n520) );
  OR2X1_LVT U389 ( .A1(n430), .A2(n501), .Y(n536) );
  NAND4X0_LVT U395 ( .A1(n285), .A2(n311), .A3(n469), .A4(n470), .Y(n406) );
  AOI21X1_LVT U396 ( .A1(\mem1/temp ), .A2(n311), .A3(n562), .Y(n643) );
  AND2X2_RVT U403 ( .A1(n691), .A2(n268), .Y(n501) );
  OR2X1_LVT U408 ( .A1(n347), .A2(n490), .Y(n585) );
  INVX4_RVT U410 ( .A(n421), .Y(n634) );
  INVX0_HVT U413 ( .A(n490), .Y(n604) );
  AND2X1_LVT U414 ( .A1(n298), .A2(n283), .Y(n430) );
  NAND2X0_LVT U417 ( .A1(n528), .A2(n328), .Y(n329) );
  HADDX1_RVT U420 ( .A0(n610), .B0(n611), .SO(n298) );
endmodule

