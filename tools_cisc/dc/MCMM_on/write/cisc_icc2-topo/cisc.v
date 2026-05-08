/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R) Graphical
// Version   : L-2016.03-SP5-8
// Date      : Fri May  1 19:03:25 2026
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
  wire   n584, n696, n697, n698, n699, n585, n700, n701, sig_n_clk, sig_p_clk,
         \mem1/temp , n180, n181, n182, n185, n186, n187, n188, n189, n190,
         n191, n192, n193, n194, n195, n196, n197, n198, n199, n200, n201,
         n202, n203, n204, n205, n206, n207, n208, n209, n210, n211, n212,
         n213, n214, n215, n216, n217, n218, n219, n220, n221, n222, n223,
         n224, n225, n226, n227, n228, n229, n230, n231, n232, n233, n234,
         n235, n236, n237, n238, n239, n240, n241, n242, n243, n244, n245,
         n246, n247, n248, n249, n250, n251, n252, n253, n254, n255, n256,
         n257, n258, n259, n260, n261, n262, n263, n264, n265, n267, n273,
         n275, n276, n277, n281, n285, n286, n288, n289, n292, n295, n297,
         n298, n300, n301, n302, n303, n304, n305, n306, n307, n308, n309,
         n310, n311, n312, n313, n314, n315, n316, n317, n318, n320, n321,
         n322, n323, n324, n325, n326, n327, n328, n329, n330, n331, n332,
         n333, n334, n335, n336, n337, n338, n339, n340, n341, n342, n343,
         n344, n346, n348, n349, n350, n351, n352, n353, n354, n355, n356,
         n357, n359, n360, n361, n364, n365, n366, n368, n369, n370, n371,
         n372, n373, n374, n375, n376, n377, n378, n379, n380, n381, n382,
         n383, n384, n385, n387, n388, n389, n390, n391, n393, n394, n395,
         n396, n397, n398, n399, n401, n402, n403, n404, n405, n406, n407,
         n408, n409, n410, n411, n412, n414, n415, n416, n417, n418, n419,
         n421, n422, n423, n424, n426, n427, n428, n429, n430, n431, n432,
         n433, n435, n436, n437, n438, n439, n440, n441, n442, n443, n444,
         n445, n446, n447, n448, n449, n450, n452, n454, n455, n456, n458,
         n459, n461, n462, n463, n464, n465, n468, n469, n470, n471, n472,
         n473, n475, n476, n477, n478, n479, n480, n483, n484, n485, n486,
         n490, n491, n492, n493, n494, n495, n496, n497, n498, n499, n500,
         n501, n502, n503, n504, n505, n506, n507, n508, n509, n510, n511,
         n512, n513, n514, n515, n516, n517, n518, n519, n520, n521, n524,
         n527, n528, n529, n530, n531, n532, n533, n534, n535, n536, n537,
         n538, n539, n540, n541, n542, n543, n544, n545, n546, n547, n548,
         n550, n551, n552, n553, n554, n558, n559, n560, n561, n562,
         \mem_data1[6] , \mem_data1[5] , \mem_data1[4] , \mem_data1[2] ,
         \mem_data1[1] , \mem_data1[0] , n571, n572, n573, n576, n577, n578,
         n588, n589, n590, n591, n592, n593, n594, n595, n596, n597, n598,
         n599, n600, n601, n602, n603, n604, n605, n606, n607, n608, n609,
         n612, n613, n614, n615, n616, n617, n619, n620, n621, n622, n623,
         n624, n625, n626, n627, n628, n629, n630, n631, n632, n633, n634,
         n635, n636, n637, n638, n639, n640, n641, n642, n643, n644, n645,
         n646, n647, n648, n651, n652, n654, n661, n663, n665, n666, n667,
         n668, n670, n673, n674, n675, \mem_data_out[7] , n678, n679, n680,
         n681, \mem_data1[3] , n683, n695, n702, n703, n704, n705, n706, n707,
         n708, n709, n710, n713;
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
  assign mem_data_out[6] = \mem_data1[6] ;
  assign mem_data1[6] = \mem_data1[6] ;
  assign mem_data_out[5] = \mem_data1[5] ;
  assign mem_data1[5] = \mem_data1[5] ;
  assign mem_data_out[4] = \mem_data1[4] ;
  assign mem_data1[4] = \mem_data1[4] ;
  assign mem_data_out[2] = \mem_data1[2] ;
  assign mem_data1[2] = \mem_data1[2] ;
  assign mem_data_out[1] = \mem_data1[1] ;
  assign mem_data1[1] = \mem_data1[1] ;
  assign mem_data_out[0] = \mem_data1[0] ;
  assign mem_data1[0] = \mem_data1[0] ;
  assign mem_data1[7] = \mem_data_out[7] ;
  assign mem_data_out[7] = \mem_data_out[7] ;
  assign mem_data_out[3] = \mem_data1[3] ;
  assign mem_data1[3] = \mem_data1[3] ;

  clk_gen clk_gen1 ( .clk(clk), .p_clk(sig_p_clk), .n_clk(sig_n_clk) );
  DFFARX1_RVT \mem1/mem_data2_reg[7]  ( .D(n180), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n584) );
  DFFARX1_RVT \mem1/mem_data2_reg[2]  ( .D(n185), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n585) );
  DFFARX1_RVT \mem1/mem_data2_reg[6]  ( .D(n181), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n696) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[0]  ( .D(n251), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_mdr_out [0]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[0]  ( .D(n249), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_acc_out [0]) );
  DFFARX1_RVT \mem1/mem_data2_reg[0]  ( .D(n187), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n701) );
  DFFARX1_RVT \mem1/mem_data2_reg[5]  ( .D(n182), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n697) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[7]  ( .D(n242), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_acc_out [7]), .QN(n705) );
  DFFARX1_RVT \mem1/mem_data2_reg[1]  ( .D(n186), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n700) );
  DFFARX1_RVT \mem1/mem_data2_reg[3]  ( .D(n562), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n699) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[3]  ( .D(n255), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_mdr_out [3]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[3]  ( .D(n246), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_acc_out [3]), .QN(n708) );
  DFFARX1_RVT \mem1/mem_data2_reg[4]  ( .D(n561), .CLK(sig_n_clk), .RSTB(n573), 
        .Q(n698) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[4]  ( .D(n245), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(\top_mc1/sig_acc_out [4]), .QN(n703) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[1]  ( .D(n257), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_mdr_out [1]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[1]  ( .D(n248), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_acc_out [1]), .QN(n706) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[5]  ( .D(n244), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_acc_out [5]), .QN(n704) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[6]  ( .D(n243), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_acc_out [6]) );
  DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[2]  ( .D(n256), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_mdr_out [2]) );
  DFFARX1_RVT \top_mc1/acc1/acc_out_reg[2]  ( .D(n247), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_acc_out [2]), .QN(n702) );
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
        \mem1/last_n [4]) );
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
  DFFX1_RVT \mem1/n_reg[5]  ( .D(n222), .CLK(sig_n_clk), .Q(\mem1/n [5]), .QN(
        n709) );
  DFFX1_RVT \mem1/last_n_reg[5]  ( .D(n214), .CLK(sig_n_clk), .Q(
        \mem1/last_n [5]) );
  DFFX1_RVT \mem1/one_reg[5]  ( .D(n206), .CLK(sig_n_clk), .Q(\mem1/one [5])
         );
  DFFX1_RVT \mem1/tmp_reg[5]  ( .D(n198), .CLK(sig_n_clk), .Q(\mem1/tmp [5])
         );
  DFFX1_RVT \mem1/xn_reg[5]  ( .D(n190), .CLK(sig_n_clk), .Q(\mem1/xn [5]) );
  DFFX1_RVT \mem1/xn1_reg[6]  ( .D(n229), .CLK(sig_n_clk), .Q(\mem1/xn1 [6])
         );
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
  DFFARX1_RVT R_0 ( .D(n241), .CLK(sig_p_clk), .RSTB(n571), .Q(n554) );
  DFFASX1_RVT R_1 ( .D(n560), .CLK(sig_p_clk), .SETB(n571), .Q(n553) );
  DFFASX1_RVT R_2 ( .D(n559), .CLK(sig_p_clk), .SETB(n571), .Q(n552) );
  DFFARX1_RVT R_3 ( .D(n558), .CLK(sig_p_clk), .RSTB(n571), .Q(n551) );
  DFFARX1_RVT \mem1/temp_reg  ( .D(1'b1), .CLK(sig_n_clk), .RSTB(n573), .Q(
        \mem1/temp ), .QN(n707) );
  INVX1_RVT U312 ( .A(n695), .Y(n273) );
  AND2X1_HVT U324 ( .A1(n578), .A2(mem_data2[0]), .Y(mem_data_in[0]) );
  AND2X1_HVT U325 ( .A1(n578), .A2(n700), .Y(mem_data_in[1]) );
  AND2X1_HVT U326 ( .A1(n578), .A2(mem_data2[2]), .Y(mem_data_in[2]) );
  AND2X1_HVT U327 ( .A1(n578), .A2(mem_data2[3]), .Y(mem_data_in[3]) );
  AND2X1_HVT U328 ( .A1(n578), .A2(n698), .Y(mem_data_in[4]) );
  AND2X1_HVT U329 ( .A1(n578), .A2(mem_data2[5]), .Y(mem_data_in[5]) );
  AND2X1_HVT U330 ( .A1(n578), .A2(n696), .Y(mem_data_in[6]) );
  AND2X1_HVT U331 ( .A1(n578), .A2(mem_data2[7]), .Y(mem_data_in[7]) );
  AND2X1_RVT U355 ( .A1(n645), .A2(n435), .Y(n468) );
  OAI21X2_LVT U359 ( .A1(n707), .A2(n540), .A3(n613), .Y(n304) );
  AO22X1_LVT U360 ( .A1(\mem_data1[2] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [2]), .Y(n201) );
  AO22X1_RVT U374 ( .A1(\mem_data1[2] ), .A2(n302), .A3(n301), .A4(
        \mem1/last_n [2]), .Y(n217) );
  AND2X1_RVT U384 ( .A1(n544), .A2(n573), .Y(n309) );
  AO22X1_LVT U387 ( .A1(\mem_data1[2] ), .A2(n309), .A3(n310), .A4(
        \mem1/xn1 [2]), .Y(n233) );
  AO22X1_LVT U389 ( .A1(\mem_data1[6] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [6]), .Y(n197) );
  AO22X1_RVT U391 ( .A1(\mem_data1[6] ), .A2(n302), .A3(n301), .A4(
        \mem1/last_n [6]), .Y(n213) );
  AO22X1_LVT U393 ( .A1(\mem_data1[6] ), .A2(n309), .A3(n310), .A4(
        \mem1/xn1 [6]), .Y(n229) );
  AO22X1_LVT U395 ( .A1(\mem_data1[5] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [5]), .Y(n198) );
  AO22X1_LVT U399 ( .A1(\mem_data1[5] ), .A2(n309), .A3(n310), .A4(
        \mem1/xn1 [5]), .Y(n230) );
  AO22X1_LVT U401 ( .A1(\mem_data1[1] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [1]), .Y(n202) );
  AO22X1_LVT U404 ( .A1(\mem_data1[1] ), .A2(n309), .A3(n310), .A4(
        \mem1/xn1 [1]), .Y(n234) );
  NAND2X0_RVT U407 ( .A1(n297), .A2(n633), .Y(n295) );
  AO22X1_LVT U410 ( .A1(\mem_data1[4] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [4]), .Y(n199) );
  AO22X1_RVT U412 ( .A1(\mem_data1[4] ), .A2(n302), .A3(n301), .A4(
        \mem1/last_n [4]), .Y(n215) );
  AO22X1_LVT U414 ( .A1(\mem_data1[4] ), .A2(n309), .A3(n310), .A4(
        \mem1/xn1 [4]), .Y(n231) );
  AO22X1_LVT U416 ( .A1(\mem_data1[3] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [3]), .Y(n200) );
  AO22X1_LVT U419 ( .A1(n681), .A2(n309), .A3(n310), .A4(\mem1/xn1 [3]), .Y(
        n232) );
  NAND2X0_RVT U421 ( .A1(n297), .A2(n603), .Y(n298) );
  AO22X1_RVT U425 ( .A1(\mem_data_out[7] ), .A2(n302), .A3(n301), .A4(
        \mem1/last_n [7]), .Y(n212) );
  AO22X1_LVT U428 ( .A1(\mem_data_out[7] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [7]), .Y(n196) );
  AO22X1_LVT U429 ( .A1(\mem_data1[0] ), .A2(n305), .A3(n304), .A4(
        \mem1/tmp [0]), .Y(n203) );
  AO22X1_LVT U434 ( .A1(\mem_data_out[7] ), .A2(n309), .A3(n310), .A4(
        \mem1/xn1 [7]), .Y(n228) );
  NAND2X0_RVT U435 ( .A1(n544), .A2(n604), .Y(n311) );
  NAND2X0_RVT U439 ( .A1(\top_mc1/sig_acc_out [0]), .A2(
        \top_mc1/sig_mdr_out [0]), .Y(n458) );
  INVX1_RVT U440 ( .A(n458), .Y(n333) );
  AND2X1_HVT U442 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [2]), .Y(n316) );
  MUX21X1_RVT U444 ( .A1(n316), .A2(n315), .S0(\top_mc1/sig_acc_out [2]), .Y(
        n317) );
  INVX1_RVT U446 ( .A(n592), .Y(n412) );
  OR3X1_HVT U447 ( .A1(n599), .A2(n412), .A3(n631), .Y(n321) );
  NOR2X2_RVT U448 ( .A1(n321), .A2(n320), .Y(n511) );
  MUX21X1_RVT U449 ( .A1(\top_mc1/sig_acc_out [2]), .A2(n516), .S0(n511), .Y(
        n247) );
  AND2X1_HVT U453 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [6]), .Y(n325) );
  MUX21X1_RVT U455 ( .A1(n325), .A2(n324), .S0(\top_mc1/sig_acc_out [6]), .Y(
        n326) );
  AO21X1_RVT U456 ( .A1(n327), .A2(n462), .A3(n326), .Y(n517) );
  MUX21X1_RVT U457 ( .A1(\top_mc1/sig_acc_out [6]), .A2(n517), .S0(n511), .Y(
        n243) );
  MUX21X1_RVT U458 ( .A1(n696), .A2(\top_mc1/sig_mdr_out [6]), .S0(n520), .Y(
        n252) );
  FADDX2_RVT U459 ( .A(\top_mc1/sig_mdr_out [5]), .B(\top_mc1/sig_acc_out [5]), 
        .CI(n328), .CO(n405), .S(n332) );
  AND2X1_HVT U460 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [5]), .Y(n330) );
  MUX21X1_RVT U462 ( .A1(n330), .A2(n329), .S0(\top_mc1/sig_acc_out [5]), .Y(
        n331) );
  MUX21X1_RVT U464 ( .A1(\top_mc1/sig_acc_out [5]), .A2(n518), .S0(n511), .Y(
        n244) );
  MUX21X1_RVT U465 ( .A1(mem_data2[5]), .A2(\top_mc1/sig_mdr_out [5]), .S0(
        n520), .Y(n253) );
  AND2X1_HVT U467 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [1]), .Y(n335) );
  MUX21X1_RVT U469 ( .A1(n335), .A2(n334), .S0(\top_mc1/sig_acc_out [1]), .Y(
        n336) );
  AO21X1_HVT U470 ( .A1(n337), .A2(n462), .A3(n336), .Y(n519) );
  MUX21X1_RVT U471 ( .A1(\top_mc1/sig_acc_out [1]), .A2(n519), .S0(n511), .Y(
        n248) );
  AND2X1_HVT U474 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [4]), .Y(n340) );
  MUX21X1_RVT U476 ( .A1(n340), .A2(n339), .S0(\top_mc1/sig_acc_out [4]), .Y(
        n341) );
  AO21X1_HVT U477 ( .A1(n342), .A2(n462), .A3(n341), .Y(n513) );
  MUX21X1_RVT U478 ( .A1(\top_mc1/sig_acc_out [4]), .A2(n513), .S0(n511), .Y(
        n245) );
  MUX21X1_RVT U479 ( .A1(n698), .A2(\top_mc1/sig_mdr_out [4]), .S0(n520), .Y(
        n254) );
  AND2X1_LVT U481 ( .A1(n427), .A2(n620), .Y(n485) );
  AND2X1_LVT U483 ( .A1(n490), .A2(n421), .Y(n484) );
  NAND2X0_LVT U484 ( .A1(n485), .A2(n484), .Y(n442) );
  AND2X1_LVT U485 ( .A1(n578), .A2(n442), .Y(n480) );
  NAND2X0_LVT U487 ( .A1(n480), .A2(n486), .Y(n374) );
  AO22X1_LVT U488 ( .A1(n593), .A2(\mem1/one [4]), .A3(n540), .A4(
        \mem1/tmp [4]), .Y(n344) );
  OR2X1_LVT U489 ( .A1(n374), .A2(n344), .Y(n352) );
  NAND2X0_LVT U491 ( .A1(n544), .A2(\mem1/xn1 [4]), .Y(n349) );
  OR2X1_RVT U493 ( .A1(n621), .A2(n346), .Y(n419) );
  AND2X1_HVT U499 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [3]), .Y(n355) );
  MUX21X1_RVT U501 ( .A1(n355), .A2(n354), .S0(\top_mc1/sig_acc_out [3]), .Y(
        n356) );
  AO21X1_HVT U502 ( .A1(n357), .A2(n462), .A3(n356), .Y(n514) );
  MUX21X1_RVT U503 ( .A1(\top_mc1/sig_acc_out [3]), .A2(n514), .S0(n511), .Y(
        n246) );
  AND2X1_RVT U507 ( .A1(n617), .A2(\top_mc1/sig_ir_out [6]), .Y(n359) );
  AND2X1_HVT U508 ( .A1(n360), .A2(n359), .Y(n507) );
  AND3X1_RVT U512 ( .A1(n623), .A2(n637), .A3(n241), .Y(n364) );
  AND2X1_HVT U515 ( .A1(n520), .A2(n366), .Y(n368) );
  INVX1_HVT U518 ( .A(n505), .Y(n369) );
  AND2X1_HVT U519 ( .A1(n509), .A2(n369), .Y(n371) );
  NAND2X0_RVT U521 ( .A1(n509), .A2(n505), .Y(n370) );
  NAND2X0_RVT U522 ( .A1(n401), .A2(n370), .Y(n510) );
  MUX21X1_RVT U523 ( .A1(n371), .A2(n510), .S0(\top_mc1/sig_pc_out [3]), .Y(
        n372) );
  AO21X1_HVT U524 ( .A1(n507), .A2(\top_mc1/sig_ir_out [3]), .A3(n372), .Y(
        n237) );
  AO22X1_LVT U526 ( .A1(n593), .A2(\mem1/one [3]), .A3(n540), .A4(
        \mem1/tmp [3]), .Y(n373) );
  OR2X1_LVT U527 ( .A1(n374), .A2(n373), .Y(n379) );
  NAND2X0_LVT U529 ( .A1(n544), .A2(\mem1/xn1 [3]), .Y(n376) );
  INVX1_RVT U534 ( .A(n509), .Y(n402) );
  OA21X1_HVT U535 ( .A1(n402), .A2(\top_mc1/sig_pc_out [0]), .A3(n401), .Y(
        n396) );
  MUX21X1_RVT U536 ( .A1(n380), .A2(n396), .S0(n616), .Y(n382) );
  NAND2X0_RVT U538 ( .A1(n382), .A2(n381), .Y(n240) );
  NAND2X0_RVT U541 ( .A1(n593), .A2(\mem1/one [1]), .Y(n384) );
  NBUFFX2_LVT U544 ( .A(n385), .Y(n531) );
  NAND2X0_RVT U545 ( .A1(n473), .A2(\mem1/n [1]), .Y(n387) );
  OA22X1_LVT U547 ( .A1(n531), .A2(n442), .A3(n387), .A4(n670), .Y(n391) );
  AO21X1_RVT U549 ( .A1(n475), .A2(n643), .A3(n529), .Y(n390) );
  INVX1_HVT U554 ( .A(n507), .Y(n399) );
  INVX1_HVT U555 ( .A(n589), .Y(n397) );
  NAND2X0_HVT U556 ( .A1(n397), .A2(\top_mc1/sig_pc_out [0]), .Y(n395) );
  MUX21X1_HVT U557 ( .A1(n397), .A2(n395), .S0(n616), .Y(n398) );
  OAI222X1_RVT U558 ( .A1(n608), .A2(n399), .A3(n402), .A4(n398), .A5(n397), 
        .A6(n396), .Y(n238) );
  NAND2X0_RVT U561 ( .A1(n404), .A2(n403), .Y(n239) );
  AND2X1_HVT U565 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [7]), .Y(n409) );
  MUX21X1_RVT U567 ( .A1(n409), .A2(n408), .S0(\top_mc1/sig_acc_out [7]), .Y(
        n410) );
  OR3X1_HVT U570 ( .A1(\top_mc1/sig_state_out [1]), .A2(n412), .A3(n631), .Y(
        n414) );
  NAND3X0_HVT U571 ( .A1(n415), .A2(n520), .A3(n414), .Y(
        \top_mc1/sig_nstate [1]) );
  AO22X1_RVT U574 ( .A1(n544), .A2(\mem1/xn1 [5]), .A3(n546), .A4(\mem1/xn [5]), .Y(n433) );
  OR2X1_LVT U576 ( .A1(n475), .A2(n419), .Y(n439) );
  OR2X1_RVT U577 ( .A1(n440), .A2(n439), .Y(n424) );
  NAND2X0_RVT U578 ( .A1(n475), .A2(n531), .Y(n418) );
  INVX1_HVT U579 ( .A(n484), .Y(n417) );
  NAND4X1_LVT U582 ( .A1(n485), .A2(n475), .A3(n421), .A4(n288), .Y(n536) );
  NAND2X0_RVT U588 ( .A1(n531), .A2(n709), .Y(n426) );
  NAND4X0_RVT U589 ( .A1(n428), .A2(n475), .A3(n427), .A4(n426), .Y(n429) );
  NAND2X0_RVT U593 ( .A1(n539), .A2(\mem1/last_n [0]), .Y(n444) );
  AND3X1_RVT U596 ( .A1(n438), .A2(n578), .A3(n437), .Y(n443) );
  AO21X1_RVT U597 ( .A1(n491), .A2(n440), .A3(n439), .Y(n441) );
  NAND2X0_RVT U600 ( .A1(n546), .A2(\mem1/xn [0]), .Y(n447) );
  NAND2X0_RVT U601 ( .A1(n544), .A2(\mem1/xn1 [0]), .Y(n446) );
  INVX1_HVT U609 ( .A(n622), .Y(n454) );
  MUX21X1_RVT U611 ( .A1(n456), .A2(n455), .S0(n465), .Y(n464) );
  NAND2X0_RVT U616 ( .A1(n462), .A2(n461), .Y(n463) );
  NAND3X1_HVT U617 ( .A1(n464), .A2(n511), .A3(n463), .Y(n512) );
  OA21X1_HVT U618 ( .A1(n465), .A2(n511), .A3(n512), .Y(n249) );
  AO22X1_RVT U621 ( .A1(n544), .A2(\mem1/xn1 [6]), .A3(n539), .A4(
        \mem1/last_n [6]), .Y(n483) );
  NAND2X0_LVT U622 ( .A1(n546), .A2(\mem1/xn [6]), .Y(n471) );
  OR2X2_RVT U627 ( .A1(n475), .A2(n597), .Y(n528) );
  XOR2X1_LVT U628 ( .A1(n528), .A2(n531), .Y(n476) );
  NAND2X0_RVT U629 ( .A1(n477), .A2(n476), .Y(n478) );
  AND2X1_RVT U634 ( .A1(n578), .A2(n486), .Y(n537) );
  AO21X1_LVT U638 ( .A1(n535), .A2(n537), .A3(n680), .Y(n496) );
  AO21X1_RVT U641 ( .A1(n492), .A2(n491), .A3(n529), .Y(n494) );
  NOR2X0_HVT U650 ( .A1(\top_mc1/sig_pc_out [4]), .A2(n505), .Y(n506) );
  AO222X1_RVT U652 ( .A1(n510), .A2(\top_mc1/sig_pc_out [4]), .A3(n509), .A4(
        n508), .A5(n507), .A6(\top_mc1/sig_ir_out [4]), .Y(n236) );
  INVX1_HVT U653 ( .A(n511), .Y(n560) );
  NOR4X1_RVT U654 ( .A1(n515), .A2(n514), .A3(n513), .A4(n512), .Y(n559) );
  NOR4X1_RVT U655 ( .A1(n519), .A2(n518), .A3(n517), .A4(n516), .Y(n558) );
  MUX21X1_RVT U656 ( .A1(mem_data2[7]), .A2(\top_mc1/sig_mdr_out [7]), .S0(
        n520), .Y(n250) );
  AO21X1_RVT U663 ( .A1(n531), .A2(n530), .A3(n529), .Y(n532) );
  NAND2X0_RVT U666 ( .A1(n538), .A2(n545), .Y(n543) );
  INVX8_HVT U287 ( .A(n572), .Y(n573) );
  INVX1_HVT U306 ( .A(mem_data2[2]), .Y(n576) );
  INVX1_HVT U322 ( .A(mem_data2[7]), .Y(n577) );
  NAND4X0_RVT U531 ( .A1(n377), .A2(n529), .A3(n376), .A4(n375), .Y(n378) );
  AND3X1_LVT U664 ( .A1(n534), .A2(n533), .A3(n532), .Y(n550) );
  OR2X1_RVT U319 ( .A1(\top_mc1/sig_state_out [1]), .A2(n592), .Y(n276) );
  OA21X1_RVT U586 ( .A1(n531), .A2(\mem1/last_n [5]), .A3(n435), .Y(n428) );
  NOR2X4_RVT U303 ( .A1(n706), .A2(n666), .Y(\mem_data1[1] ) );
  NAND4X0_RVT U496 ( .A1(n350), .A2(n349), .A3(n529), .A4(n348), .Y(n351) );
  NBUFFX2_LVT U492 ( .A(n648), .Y(n346) );
  OA22X1_LVT U605 ( .A1(mem_data2[0]), .A2(n578), .A3(n450), .A4(n449), .Y(
        n187) );
  XNOR2X1_LVT U316 ( .A1(\top_mc1/sig_ir_out [7]), .A2(\top_mc1/sig_ir_out [6]), .Y(n320) );
  DFFARX1_LVT \top_mc1/state1/state_out_reg[1]_rep1  ( .D(
        \top_mc1/sig_nstate [1]), .CLK(sig_p_clk), .RSTB(n571), .QN(n599) );
  NAND2X0_LVT U372 ( .A1(n539), .A2(n613), .Y(n285) );
  NAND3X0_LVT U665 ( .A1(n537), .A2(n536), .A3(n535), .Y(n538) );
  NAND4X1_LVT U486 ( .A1(n343), .A2(n597), .A3(n421), .A4(n620), .Y(n486) );
  OA22X1_LVT U497 ( .A1(mem_data2[4]), .A2(n578), .A3(n352), .A4(n351), .Y(
        n561) );
  OA22X1_LVT U532 ( .A1(mem_data2[3]), .A2(n578), .A3(n379), .A4(n378), .Y(
        n562) );
  MUX21X2_LVT U337 ( .A1(n629), .A2(n635), .S0(n277), .Y(n385) );
  NAND4X0_LVT U590 ( .A1(n431), .A2(n578), .A3(n430), .A4(n429), .Y(n432) );
  OR2X1_LVT U291 ( .A1(\top_mc1/sig_state_out [2]), .A2(n277), .Y(n275) );
  DFFARX1_LVT \top_mc1/state1/state_out_reg[0]  ( .D(\top_mc1/sig_nstate [0]), 
        .CLK(sig_p_clk), .RSTB(n571), .Q(\top_mc1/sig_state_out [0]) );
  DFFARX1_LVT \top_mc1/state1/state_out_reg[1]  ( .D(\top_mc1/sig_nstate [1]), 
        .CLK(sig_p_clk), .RSTB(n571), .Q(\top_mc1/sig_state_out [1]) );
  NAND4X0_LVT U604 ( .A1(n448), .A2(n447), .A3(n446), .A4(n445), .Y(n449) );
  OA21X1_LVT U640 ( .A1(n531), .A2(n490), .A3(n528), .Y(n492) );
  NAND4X0_LVT U643 ( .A1(n495), .A2(n496), .A3(n494), .A4(n493), .Y(n504) );
  AND2X4_LVT U321 ( .A1(n521), .A2(n322), .Y(n524) );
  DFFARX1_LVT \top_mc1/pc_logic1/pc_out_reg[3]  ( .D(n237), .CLK(sig_p_clk), 
        .RSTB(n571), .Q(\top_mc1/sig_pc_out [3]) );
  DFFARX1_LVT \top_mc1/pc_logic1/pc_out_reg[4]  ( .D(n236), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(\top_mc1/sig_pc_out [4]) );
  NAND4X0_LVT U598 ( .A1(n444), .A2(n443), .A3(n442), .A4(n441), .Y(n450) );
  AND2X1_LVT U375 ( .A1(n427), .A2(n385), .Y(n473) );
  NAND3X0_RVT U670 ( .A1(n545), .A2(\mem1/xn1 [7]), .A3(n544), .Y(n548) );
  MUX21X2_LVT U335 ( .A1(n627), .A2(n652), .S0(n277), .Y(n388) );
  OA22X1_LVT U552 ( .A1(mem_data2[1]), .A2(n578), .A3(n394), .A4(n393), .Y(
        n186) );
  AND2X1_LVT U369 ( .A1(n288), .A2(n427), .Y(n416) );
  AND4X1_LVT U584 ( .A1(n424), .A2(n423), .A3(n536), .A4(n422), .Y(n431) );
  INVX2_LVT U351 ( .A(n385), .Y(n288) );
  NAND3X0_LVT U668 ( .A1(n540), .A2(\mem1/tmp [7]), .A3(n545), .Y(n541) );
  MUX21X1_LVT U436 ( .A1(n311), .A2(\mem1/xn1 [0]), .S0(n310), .Y(n235) );
  NAND2X0_LVT U385 ( .A1(n544), .A2(n613), .Y(n292) );
  OR2X2_LVT U494 ( .A1(n419), .A2(n524), .Y(n529) );
  NAND2X0_LVT U599 ( .A1(n540), .A2(\mem1/tmp [0]), .Y(n448) );
  OA22X1_LVT U591 ( .A1(mem_data2[5]), .A2(n578), .A3(n433), .A4(n432), .Y(
        n182) );
  OA22X1_LVT U581 ( .A1(n419), .A2(n418), .A3(n417), .A4(n491), .Y(n423) );
  AND2X1_LVT U382 ( .A1(n288), .A2(n644), .Y(n289) );
  AND2X4_LVT U340 ( .A1(n643), .A2(n472), .Y(n546) );
  NAND2X0_LVT U550 ( .A1(n546), .A2(\mem1/xn [1]), .Y(n389) );
  NOR2X4_RVT U311 ( .A1(n704), .A2(n666), .Y(\mem_data1[5] ) );
  NAND2X0_RVT U437 ( .A1(n546), .A2(n604), .Y(n314) );
  AND2X1_RVT U342 ( .A1(n546), .A2(n573), .Y(n303) );
  NAND3X0_RVT U671 ( .A1(n546), .A2(\mem1/xn [7]), .A3(n545), .Y(n547) );
  NAND3X0_RVT U633 ( .A1(n485), .A2(n484), .A3(n531), .Y(n535) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[0]  ( .D(n264), .CLK(sig_p_clk), .RSTB(
        n571), .Q(\top_mc1/sig_ir_out [0]), .QN(n628) );
  NAND4X0_RVT U595 ( .A1(n643), .A2(n490), .A3(\mem1/one [0]), .A4(n435), .Y(
        n437) );
  NOR2X4_RVT U313 ( .A1(n273), .A2(n666), .Y(\mem_data1[6] ) );
  DFFASX1_RVT \top_mc1/state1/state_out_reg[2]  ( .D(1'b0), .CLK(sig_p_clk), 
        .SETB(n571), .Q(\top_mc1/sig_state_out [2]), .QN(n630) );
  NAND2X0_RVT U585 ( .A1(n593), .A2(\mem1/one [5]), .Y(n430) );
  AO22X1_RVT U427 ( .A1(\mem_data_out[7] ), .A2(n303), .A3(n590), .A4(
        \mem1/xn [7]), .Y(n188) );
  AO22X1_RVT U415 ( .A1(n681), .A2(n303), .A3(n590), .A4(\mem1/xn [3]), .Y(
        n192) );
  AO22X1_RVT U388 ( .A1(\mem_data1[6] ), .A2(n303), .A3(n590), .A4(
        \mem1/xn [6]), .Y(n189) );
  AO22X1_RVT U417 ( .A1(n681), .A2(n306), .A3(n588), .A4(\mem1/one [3]), .Y(
        n208) );
  AO22X1_RVT U397 ( .A1(\mem_data1[5] ), .A2(n302), .A3(n301), .A4(
        \mem1/last_n [5]), .Y(n214) );
  AO22X1_RVT U394 ( .A1(\mem_data1[5] ), .A2(n303), .A3(n590), .A4(
        \mem1/xn [5]), .Y(n190) );
  AO22X1_RVT U430 ( .A1(\mem_data_out[7] ), .A2(n306), .A3(n588), .A4(
        \mem1/one [7]), .Y(n204) );
  AO22X1_RVT U396 ( .A1(\mem_data1[5] ), .A2(n306), .A3(n588), .A4(
        \mem1/one [5]), .Y(n206) );
  AO22X1_RVT U390 ( .A1(\mem_data1[6] ), .A2(n306), .A3(n588), .A4(
        \mem1/one [6]), .Y(n205) );
  AO22X1_RVT U409 ( .A1(\mem_data1[4] ), .A2(n303), .A3(n590), .A4(
        \mem1/xn [4]), .Y(n191) );
  AO22X1_RVT U402 ( .A1(\mem_data1[1] ), .A2(n306), .A3(n588), .A4(
        \mem1/one [1]), .Y(n210) );
  AO22X1_RVT U400 ( .A1(\mem_data1[1] ), .A2(n303), .A3(n590), .A4(
        \mem1/xn [1]), .Y(n194) );
  AO22X1_RVT U411 ( .A1(\mem_data1[4] ), .A2(n306), .A3(n588), .A4(
        \mem1/one [4]), .Y(n207) );
  AO22X1_RVT U365 ( .A1(\mem_data1[2] ), .A2(n306), .A3(n588), .A4(
        \mem1/one [2]), .Y(n209) );
  AO22X1_RVT U349 ( .A1(\mem_data1[2] ), .A2(n303), .A3(n590), .A4(
        \mem1/xn [2]), .Y(n193) );
  AND2X1_RVT U405 ( .A1(n539), .A2(n667), .Y(n297) );
  AO22X1_RVT U392 ( .A1(n300), .A2(\mem_data1[6] ), .A3(n602), .A4(\mem1/n [6]), .Y(n221) );
  AO22X1_RVT U423 ( .A1(\mem_data_out[7] ), .A2(n300), .A3(n602), .A4(
        \mem1/n [7]), .Y(n220) );
  AO22X1_RVT U403 ( .A1(n300), .A2(\mem_data1[1] ), .A3(n602), .A4(\mem1/n [1]), .Y(n226) );
  AO22X1_RVT U398 ( .A1(\mem_data1[5] ), .A2(n300), .A3(n602), .A4(\mem1/n [5]), .Y(n222) );
  AO22X1_RVT U381 ( .A1(\mem_data1[2] ), .A2(n300), .A3(n602), .A4(\mem1/n [2]), .Y(n225) );
  AO22X1_RVT U413 ( .A1(n300), .A2(\mem_data1[4] ), .A3(n602), .A4(\mem1/n [4]), .Y(n223) );
  MUX21X1_RVT U422 ( .A1(n298), .A2(\mem1/last_n [3]), .S0(n301), .Y(n216) );
  AO22X1_RVT U426 ( .A1(\mem_data1[0] ), .A2(n302), .A3(n301), .A4(
        \mem1/last_n [0]), .Y(n219) );
  NAND2X0_RVT U623 ( .A1(n527), .A2(\mem1/one [6]), .Y(n470) );
  DFFARX2_RVT \top_mc1/ir1/ir_out_reg[5]  ( .D(n259), .CLK(sig_p_clk), .RSTB(
        n571), .Q(n637), .QN(n665) );
  OR2X1_HVT U505 ( .A1(n275), .A2(n661), .Y(n361) );
  MUX21X1_HVT U610 ( .A1(n454), .A2(n661), .S0(\top_mc1/sig_mdr_out [0]), .Y(
        n455) );
  MUX21X1_HVT U500 ( .A1(n622), .A2(n663), .S0(\top_mc1/sig_mdr_out [3]), .Y(
        n354) );
  MUX21X1_HVT U468 ( .A1(n622), .A2(n663), .S0(\top_mc1/sig_mdr_out [1]), .Y(
        n334) );
  MUX21X1_HVT U475 ( .A1(n622), .A2(n663), .S0(\top_mc1/sig_mdr_out [4]), .Y(
        n339) );
  MUX21X1_HVT U566 ( .A1(n622), .A2(n663), .S0(\top_mc1/sig_mdr_out [7]), .Y(
        n408) );
  MUX21X1_HVT U461 ( .A1(n622), .A2(n663), .S0(\top_mc1/sig_mdr_out [5]), .Y(
        n329) );
  MUX21X1_HVT U454 ( .A1(n622), .A2(n663), .S0(\top_mc1/sig_mdr_out [6]), .Y(
        n324) );
  MUX21X1_HVT U443 ( .A1(n622), .A2(n663), .S0(\top_mc1/sig_mdr_out [2]), .Y(
        n315) );
  DFFARX2_RVT \top_mc1/ir1/ir_out_reg[3]  ( .D(n261), .CLK(sig_p_clk), .RSTB(
        n571), .Q(\top_mc1/sig_ir_out [3]), .QN(n639) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[4]  ( .D(n260), .CLK(sig_p_clk), .RSTB(
        n571), .Q(\top_mc1/sig_ir_out [4]), .QN(n625) );
  DFFARX2_RVT \top_mc1/pc_logic1/pc_out_reg[1]  ( .D(n240), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(n616), .QN(n636) );
  DFFARX2_RVT \top_mc1/ir1/ir_out_reg[1]  ( .D(n263), .CLK(sig_p_clk), .RSTB(
        n571), .Q(n605), .QN(n619) );
  INVX4_RVT U368 ( .A(n645), .Y(n427) );
  INVX4_RVT U323 ( .A(n524), .Y(n578) );
  MUX21X1_RVT U408 ( .A1(n295), .A2(\mem1/last_n [1]), .S0(n301), .Y(n218) );
  AND2X2_RVT U386 ( .A1(n292), .A2(n601), .Y(n310) );
  OA22X1_RVT U344 ( .A1(\mem1/temp ), .A2(n572), .A3(n606), .A4(n594), .Y(n286) );
  NAND3X0_RVT U645 ( .A1(n539), .A2(\mem1/last_n [2]), .A3(n498), .Y(n501) );
  NAND3X0_RVT U667 ( .A1(n539), .A2(\mem1/last_n [7]), .A3(n545), .Y(n542) );
  AND2X2_RVT U379 ( .A1(n497), .A2(n573), .Y(n300) );
  AND2X1_RVT U348 ( .A1(n281), .A2(n601), .Y(n313) );
  NOR2X4_RVT U309 ( .A1(n703), .A2(n666), .Y(\mem_data1[4] ) );
  OR2X1_RVT U320 ( .A1(n276), .A2(n615), .Y(n521) );
  NOR2X4_RVT U305 ( .A1(n702), .A2(n666), .Y(\mem_data1[2] ) );
  MUX21X1_RVT U438 ( .A1(n314), .A2(\mem1/xn [0]), .S0(n313), .Y(n195) );
  NAND3X0_RVT U661 ( .A1(n593), .A2(\mem1/one [7]), .A3(n578), .Y(n533) );
  FADDX1_RVT U466 ( .A(\top_mc1/sig_mdr_out [1]), .B(\top_mc1/sig_acc_out [1]), 
        .CI(n333), .CO(n323), .S(n337) );
  AO22X1_RVT U284 ( .A1(n554), .A2(n553), .A3(n552), .A4(n551), .Y(n241) );
  INVX1_HVT U510 ( .A(n631), .Y(n365) );
  FADDX1_RVT U452 ( .A(\top_mc1/sig_mdr_out [2]), .B(\top_mc1/sig_acc_out [2]), 
        .CI(n323), .CO(n353), .S(n318) );
  NBUFFX4_HVT U513 ( .A(n585), .Y(mem_data2[2]) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[4]  ( .D(n254), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(\top_mc1/sig_mdr_out [4]) );
  FADDX1_RVT U498 ( .A(\top_mc1/sig_mdr_out [3]), .B(\top_mc1/sig_acc_out [3]), 
        .CI(n353), .CO(n338), .S(n357) );
  INVX2_RVT U350 ( .A(n646), .Y(n490) );
  NAND4X0_RVT U514 ( .A1(n365), .A2(\top_mc1/sig_state_out [1]), .A3(n364), 
        .A4(n710), .Y(n366) );
  INVX1_HVT U506 ( .A(n361), .Y(n360) );
  OR2X1_HVT U509 ( .A1(\top_mc1/sig_ir_out [7]), .A2(n361), .Y(n415) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[5]  ( .D(n253), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(\top_mc1/sig_mdr_out [5]) );
  FADDX1_RVT U473 ( .A(\top_mc1/sig_mdr_out [4]), .B(\top_mc1/sig_acc_out [4]), 
        .CI(n338), .CO(n328), .S(n342) );
  NBUFFX4_HVT U635 ( .A(n584), .Y(mem_data2[7]) );
  NBUFFX4_RVT U548 ( .A(n646), .Y(n475) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[7]  ( .D(n250), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(\top_mc1/sig_mdr_out [7]) );
  DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[6]  ( .D(n252), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(\top_mc1/sig_mdr_out [6]) );
  INVX1_HVT U575 ( .A(n416), .Y(n440) );
  INVX1_HVT U580 ( .A(n643), .Y(n491) );
  NAND3X0_RVT U542 ( .A1(n468), .A2(\mem1/tmp [1]), .A3(n343), .Y(n383) );
  NAND3X0_RVT U583 ( .A1(n468), .A2(\mem1/tmp [5]), .A3(n343), .Y(n422) );
  NAND3X0_RVT U624 ( .A1(n468), .A2(\mem1/tmp [6]), .A3(n343), .Y(n469) );
  NAND3X0_RVT U594 ( .A1(\mem1/n [0]), .A2(n473), .A3(n472), .Y(n438) );
  NAND2X0_HVT U608 ( .A1(n617), .A2(\top_mc1/sig_mdr_out [0]), .Y(n456) );
  OR2X1_RVT U520 ( .A1(n507), .A2(n509), .Y(n401) );
  FADDX1_RVT U562 ( .A(\top_mc1/sig_mdr_out [6]), .B(\top_mc1/sig_acc_out [6]), 
        .CI(n405), .CO(n407), .S(n327) );
  INVX1_RVT U602 ( .A(n529), .Y(n477) );
  NAND3X0_RVT U642 ( .A1(n540), .A2(\mem1/tmp [2]), .A3(n498), .Y(n493) );
  NAND2X0_HVT U533 ( .A1(n509), .A2(\top_mc1/sig_pc_out [0]), .Y(n380) );
  NAND3X0_RVT U646 ( .A1(n546), .A2(\mem1/xn [2]), .A3(n498), .Y(n500) );
  NAND3X0_RVT U530 ( .A1(\mem1/n [3]), .A2(n473), .A3(n472), .Y(n375) );
  NAND3X0_RVT U495 ( .A1(\mem1/n [4]), .A2(n473), .A3(n472), .Y(n348) );
  NAND3X0_RVT U626 ( .A1(\mem1/n [6]), .A2(n473), .A3(n472), .Y(n479) );
  NAND4X0_RVT U648 ( .A1(n500), .A2(n501), .A3(n502), .A4(n499), .Y(n503) );
  NAND2X0_HVT U537 ( .A1(n507), .A2(n605), .Y(n381) );
  NAND2X0_HVT U560 ( .A1(n507), .A2(\top_mc1/sig_ir_out [0]), .Y(n403) );
  MUX21X1_HVT U559 ( .A1(n402), .A2(n401), .S0(\top_mc1/sig_pc_out [0]), .Y(
        n404) );
  AO21X1_HVT U463 ( .A1(n332), .A2(n462), .A3(n331), .Y(n518) );
  AND2X1_RVT U371 ( .A1(n539), .A2(n573), .Y(n302) );
  AND2X2_RVT U301 ( .A1(n667), .A2(n465), .Y(\mem_data1[0] ) );
  AO21X1_RVT U568 ( .A1(n411), .A2(n462), .A3(n410), .Y(n515) );
  MUX21X1_HVT U651 ( .A1(\top_mc1/sig_pc_out [4]), .A2(n506), .S0(
        \top_mc1/sig_pc_out [3]), .Y(n508) );
  AO21X1_HVT U445 ( .A1(n318), .A2(n462), .A3(n317), .Y(n516) );
  AO22X1_RVT U540 ( .A1(n544), .A2(\mem1/xn1 [1]), .A3(n539), .A4(
        \mem1/last_n [1]), .Y(n394) );
  AND2X1_RVT U357 ( .A1(n540), .A2(n573), .Y(n305) );
  MUX21X1_HVT U592 ( .A1(mem_data2[0]), .A2(\top_mc1/sig_ir_out [0]), .S0(n679), .Y(n264) );
  MUX21X1_HVT U632 ( .A1(mem_data2[2]), .A2(\top_mc1/sig_ir_out [2]), .S0(n679), .Y(n262) );
  MUX21X1_HVT U573 ( .A1(mem_data2[5]), .A2(n663), .S0(n679), .Y(n259) );
  MUX21X1_HVT U525 ( .A1(mem_data2[3]), .A2(\top_mc1/sig_ir_out [3]), .S0(n679), .Y(n261) );
  MUX21X1_HVT U451 ( .A1(mem_data2[2]), .A2(\top_mc1/sig_mdr_out [2]), .S0(
        n520), .Y(n256) );
  MUX21X1_HVT U504 ( .A1(mem_data2[3]), .A2(\top_mc1/sig_mdr_out [3]), .S0(
        n520), .Y(n255) );
  MUX21X1_HVT U619 ( .A1(mem_data2[0]), .A2(\top_mc1/sig_mdr_out [0]), .S0(
        n520), .Y(n251) );
  MUX21X1_HVT U480 ( .A1(n698), .A2(\top_mc1/sig_ir_out [4]), .S0(n679), .Y(
        n260) );
  MUX21X1_HVT U539 ( .A1(n700), .A2(n605), .S0(n679), .Y(n263) );
  MUX21X1_HVT U472 ( .A1(n700), .A2(\top_mc1/sig_mdr_out [1]), .S0(n520), .Y(
        n257) );
  MUX21X1_HVT U657 ( .A1(mem_data2[7]), .A2(n617), .S0(n679), .Y(n265) );
  MUX21X1_HVT U620 ( .A1(n696), .A2(\top_mc1/sig_ir_out [6]), .S0(n679), .Y(
        n258) );
  MUX21X1_RVT U569 ( .A1(\top_mc1/sig_acc_out [7]), .A2(n515), .S0(n511), .Y(
        n242) );
  NAND2X0_HVT U572 ( .A1(n415), .A2(n524), .Y(\top_mc1/sig_nstate [0]) );
  DFFARX2_LVT \top_mc1/ir1/ir_out_reg[7]  ( .D(n265), .CLK(sig_p_clk), .RSTB(
        n571), .Q(\top_mc1/sig_ir_out [7]), .QN(n710) );
  AND2X1_LVT U356 ( .A1(n343), .A2(n468), .Y(n540) );
  NAND3X1_LVT U647 ( .A1(n544), .A2(\mem1/xn1 [2]), .A3(n498), .Y(n499) );
  AO22X1_LVT U424 ( .A1(n300), .A2(\mem_data1[0] ), .A3(n602), .A4(\mem1/n [0]), .Y(n227) );
  AO22X1_LVT U418 ( .A1(n300), .A2(\mem_data1[3] ), .A3(n602), .A4(\mem1/n [3]), .Y(n224) );
  INVX2_LVT U289 ( .A(n636), .Y(n609) );
  NAND3X1_LVT U290 ( .A1(n613), .A2(n472), .A3(n643), .Y(n281) );
  AND2X1_LVT U293 ( .A1(n600), .A2(n598), .Y(n307) );
  AND2X1_LVT U294 ( .A1(n600), .A2(n598), .Y(n588) );
  NAND2X0_LVT U295 ( .A1(n527), .A2(n613), .Y(n598) );
  NBUFFX2_LVT U296 ( .A(n527), .Y(n593) );
  INVX1_HVT U307 ( .A(\top_mc1/sig_ir_out [2]), .Y(n608) );
  INVX4_HVT U315 ( .A(n603), .Y(\mem_data1[3] ) );
  NBUFFX4_HVT U332 ( .A(n701), .Y(mem_data2[0]) );
  NBUFFX4_HVT U333 ( .A(n699), .Y(mem_data2[3]) );
  NBUFFX4_HVT U334 ( .A(n697), .Y(mem_data2[5]) );
  OR2X2_RVT U336 ( .A1(\mem1/temp ), .A2(n286), .Y(n600) );
  INVX2_RVT U341 ( .A(n312), .Y(n604) );
  INVX1_HVT U343 ( .A(n498), .Y(n680) );
  INVX2_RVT U367 ( .A(n639), .Y(n640) );
  INVX1_HVT U376 ( .A(n630), .Y(n631) );
  INVX2_RVT U406 ( .A(n603), .Y(n681) );
  NAND2X0_RVT U431 ( .A1(n452), .A2(n654), .Y(n606) );
  AND2X1_RVT U432 ( .A1(n665), .A2(\top_mc1/sig_ir_out [7]), .Y(n452) );
  OAI22X2_RVT U543 ( .A1(\mem1/temp ), .A2(n572), .A3(n594), .A4(n591), .Y(
        n613) );
  NAND2X0_RVT U546 ( .A1(n654), .A2(n452), .Y(n591) );
  NBUFFX2_RVT U551 ( .A(\top_mc1/sig_state_out [0]), .Y(n592) );
  OR2X1_LVT U553 ( .A1(n277), .A2(\top_mc1/sig_state_out [2]), .Y(n594) );
  OR2X1_RVT U630 ( .A1(n312), .A2(n596), .Y(n308) );
  NBUFFX2_RVT U631 ( .A(n644), .Y(n597) );
  AO22X1_RVT U636 ( .A1(\top_mc1/sig_pc_out [3]), .A2(n607), .A3(n614), .A4(
        n640), .Y(n620) );
  OR2X2_RVT U637 ( .A1(\mem1/temp ), .A2(n286), .Y(n601) );
  INVX2_RVT U644 ( .A(n651), .Y(n602) );
  OA21X1_RVT U649 ( .A1(n707), .A2(n497), .A3(n613), .Y(n651) );
  OR2X2_RVT U658 ( .A1(n708), .A2(n666), .Y(n603) );
  OR2X2_RVT U669 ( .A1(n465), .A2(n666), .Y(n312) );
  INVX2_RVT U672 ( .A(n619), .Y(n632) );
  OR2X2_LVT U675 ( .A1(\top_mc1/sig_state_out [0]), .A2(n599), .Y(n607) );
  AND2X1_RVT U678 ( .A1(\top_mc1/sig_ir_out [6]), .A2(\top_mc1/sig_ir_out [7]), 
        .Y(n612) );
  INVX1_RVT U680 ( .A(n630), .Y(n615) );
  AO22X1_LVT U684 ( .A1(\top_mc1/sig_pc_out [3]), .A2(n607), .A3(n614), .A4(
        n640), .Y(n621) );
  INVX2_RVT U686 ( .A(n625), .Y(n626) );
  INVX1_RVT U688 ( .A(n628), .Y(n629) );
  AND2X1_RVT U691 ( .A1(n473), .A2(n472), .Y(n497) );
  MUX21X2_LVT U694 ( .A1(n632), .A2(n609), .S0(n607), .Y(n645) );
  MUX21X2_LVT U695 ( .A1(n627), .A2(n652), .S0(n277), .Y(n646) );
  AO22X1_LVT U696 ( .A1(\top_mc1/sig_pc_out [4]), .A2(n607), .A3(n614), .A4(
        n626), .Y(n647) );
  AO22X1_LVT U697 ( .A1(\top_mc1/sig_pc_out [4]), .A2(n607), .A3(n614), .A4(
        n626), .Y(n648) );
  INVX1_HVT U705 ( .A(n637), .Y(n661) );
  INVX2_HVT U707 ( .A(n638), .Y(n663) );
  NAND2X0_RVT U710 ( .A1(n612), .A2(n665), .Y(n267) );
  INVX4_RVT U711 ( .A(n666), .Y(n667) );
  NAND3X0_RVT U712 ( .A1(n498), .A2(n497), .A3(\mem1/n [2]), .Y(n502) );
  OR2X2_LVT U713 ( .A1(\top_mc1/sig_state_out [0]), .A2(n599), .Y(n277) );
  NAND4X0_LVT U715 ( .A1(n668), .A2(n390), .A3(n384), .A4(n389), .Y(n393) );
  AND3X1_LVT U716 ( .A1(n391), .A2(n383), .A3(n578), .Y(n668) );
  INVX1_RVT U717 ( .A(n472), .Y(n670) );
  OA22X1_LVT U718 ( .A1(mem_data2[6]), .A2(n578), .A3(n683), .A4(n673), .Y(
        n181) );
  NAND4X0_LVT U719 ( .A1(n674), .A2(n478), .A3(n480), .A4(n479), .Y(n673) );
  AND2X1_LVT U720 ( .A1(n621), .A2(n648), .Y(n435) );
  NAND4X0_LVT U723 ( .A1(n550), .A2(n675), .A3(n542), .A4(n543), .Y(n180) );
  AND3X1_LVT U724 ( .A1(n541), .A2(n547), .A3(n548), .Y(n675) );
  OR2X1_LVT U725 ( .A1(n504), .A2(n503), .Y(n185) );
  INVX1_RVT U727 ( .A(n521), .Y(n678) );
  NBUFFX2_HVT U732 ( .A(n700), .Y(mem_data2[1]) );
  NBUFFX2_HVT U733 ( .A(n698), .Y(mem_data2[4]) );
  NBUFFX2_HVT U734 ( .A(n696), .Y(mem_data2[6]) );
  NBUFFX4_HVT U735 ( .A(\top_mc1/sig_acc_out [6]), .Y(n695) );
  AND2X2_RVT U353 ( .A1(n638), .A2(\top_mc1/sig_ir_out [7]), .Y(n622) );
  DFFARX1_RVT \top_mc1/ir1/ir_out_reg[2]  ( .D(n262), .CLK(sig_p_clk), .RSTB(
        n571), .Q(\top_mc1/sig_ir_out [2]), .QN(n641) );
  DFFARX1_LVT \top_mc1/ir1/ir_out_reg[6]  ( .D(n258), .CLK(sig_p_clk), .RSTB(
        n571), .Q(\top_mc1/sig_ir_out [6]), .QN(n623) );
  INVX1_LVT U690 ( .A(n634), .Y(n635) );
  INVX1_RVT U366 ( .A(n641), .Y(n627) );
  INVX1_LVT U681 ( .A(n642), .Y(n652) );
  NBUFFX2_HVT U300 ( .A(\top_mc1/sig_acc_out [0]), .Y(n465) );
  OR2X1_LVT U317 ( .A1(n320), .A2(n275), .Y(n322) );
  NBUFFX2_RVT U450 ( .A(n322), .Y(n520) );
  INVX0_RVT U482 ( .A(n647), .Y(n421) );
  INVX0_RVT U685 ( .A(n623), .Y(n624) );
  INVX8_HVT U285 ( .A(reset), .Y(n571) );
  MUX21X1_LVT U693 ( .A1(n632), .A2(n609), .S0(n607), .Y(n644) );
  NBUFFX2_HVT U346 ( .A(n666), .Y(n595) );
  AND2X1_LVT U352 ( .A1(n490), .A2(n288), .Y(n343) );
  AND2X1_LVT U692 ( .A1(n644), .A2(n385), .Y(n643) );
  NBUFFX2_HVT U286 ( .A(reset), .Y(n572) );
  AND3X2_LVT U361 ( .A1(n436), .A2(n490), .A3(n435), .Y(n527) );
  AND2X2_LVT U370 ( .A1(n416), .A2(n472), .Y(n539) );
  INVX0_RVT U662 ( .A(n528), .Y(n530) );
  INVX0_HVT U380 ( .A(n527), .Y(n596) );
  NAND3X0_LVT U603 ( .A1(n477), .A2(n475), .A3(n597), .Y(n445) );
  INVX0_LVT U722 ( .A(n483), .Y(n674) );
  INVX2_HVT U297 ( .A(n678), .Y(n679) );
  MUX21X1_RVT U433 ( .A1(n308), .A2(\mem1/one [0]), .S0(n307), .Y(n211) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[0]  ( .D(n239), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(\top_mc1/sig_pc_out [0]), .QN(n634) );
  DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[2]  ( .D(n238), .CLK(sig_p_clk), 
        .RSTB(n573), .Q(n589), .QN(n642) );
  AND2X2_LVT U383 ( .A1(n472), .A2(n289), .Y(n544) );
  NAND4X0_LVT U288 ( .A1(n471), .A2(n470), .A3(n536), .A4(n469), .Y(n683) );
  NAND3X0_HVT U292 ( .A1(n616), .A2(n589), .A3(\top_mc1/sig_pc_out [0]), .Y(
        n505) );
  AND2X1_HVT U298 ( .A1(n459), .A2(n458), .Y(n461) );
  INVX0_HVT U299 ( .A(n637), .Y(n638) );
  OR2X1_HVT U302 ( .A1(\top_mc1/sig_mdr_out [0]), .A2(n465), .Y(n459) );
  INVX2_RVT U304 ( .A(n710), .Y(n617) );
  NOR2X4_RVT U308 ( .A1(n705), .A2(n666), .Y(\mem_data_out[7] ) );
  AND2X1_RVT U310 ( .A1(n573), .A2(n593), .Y(n306) );
  AND2X1_RVT U314 ( .A1(n601), .A2(n281), .Y(n590) );
  AND2X2_LVT U318 ( .A1(n600), .A2(n285), .Y(n301) );
  AOI22X1_LVT U338 ( .A1(\mem1/xn [4]), .A2(n546), .A3(\mem1/last_n [4]), .A4(
        n539), .Y(n350) );
  AOI22X1_LVT U339 ( .A1(\mem1/xn [3]), .A2(n546), .A3(\mem1/last_n [3]), .A4(
        n539), .Y(n377) );
  OR2X1_RVT U345 ( .A1(n666), .A2(n706), .Y(n633) );
  NAND3X0_RVT U347 ( .A1(n498), .A2(\mem1/one [2]), .A3(n593), .Y(n495) );
  HADDX1_RVT U354 ( .A0(n407), .B0(n406), .SO(n411) );
  NAND3X0_RVT U358 ( .A1(n545), .A2(n497), .A3(\mem1/n [7]), .Y(n534) );
  NOR2X0_HVT U362 ( .A1(n617), .A2(n637), .Y(n462) );
  NAND2X1_LVT U363 ( .A1(n577), .A2(n524), .Y(n545) );
  HADDX1_HVT U364 ( .A0(\top_mc1/sig_acc_out [7]), .B0(
        \top_mc1/sig_mdr_out [7]), .SO(n406) );
  NAND3X0_LVT U373 ( .A1(n415), .A2(n595), .A3(n368), .Y(n509) );
  INVX4_RVT U377 ( .A(n713), .Y(n498) );
  AND2X1_LVT U378 ( .A1(n576), .A2(n524), .Y(n713) );
  AND2X1_LVT U420 ( .A1(n644), .A2(n385), .Y(n436) );
  AND3X4_LVT U441 ( .A1(n621), .A2(n388), .A3(n647), .Y(n472) );
  OR2X2_RVT U490 ( .A1(n267), .A2(n594), .Y(n666) );
  AND2X1_RVT U511 ( .A1(n624), .A2(n571), .Y(n654) );
  NOR2X0_LVT U516 ( .A1(\top_mc1/sig_state_out [0]), .A2(n599), .Y(n614) );
endmodule

