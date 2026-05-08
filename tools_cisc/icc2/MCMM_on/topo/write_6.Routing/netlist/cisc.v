// IC Compiler II Version T-2022.03-SP5 Verilog Writer
// Generated on 5/1/2026 at 19:7:20
// Library Name: cisc.nlib
// Block Name: cisc
// User Label: route_auto
// Write Command: write_verilog MCMM_on/topo/write_6.Routing/netlist/cisc.v
module clk_gen ( clk , p_clk , n_clk ) ;
input  clk ;
output p_clk ;
output n_clk ;

assign p_clk = clk ;

INVX4_LVT ZCTSINV_3645_1371 ( .A ( clk ) , .Y ( n_clk ) ) ;
endmodule


module cisc ( reset , clk , mem_data_in , mem_data_out , mem_data1 , 
    mem_data2 ) ;
input  reset ;
input  clk ;
output [7:0] mem_data_in ;
output [7:0] mem_data_out ;
output [7:0] mem_data1 ;
output [7:0] mem_data2 ;

wire [7:0] \mem1/xn ;
wire [7:0] \mem1/xn1 ;
wire [7:0] \mem1/n ;
wire [7:0] \mem1/last_n ;
wire [7:0] \mem1/one ;
wire [7:0] \mem1/tmp ;
wire [1:0] \top_mc1/sig_nstate ;
wire [2:0] \top_mc1/sig_state_out ;
wire [7:0] \top_mc1/sig_mdr_out ;
wire [7:0] \top_mc1/sig_ir_out ;
wire [4:0] \top_mc1/sig_pc_out ;
wire [7:0] \top_mc1/sig_acc_out ;

assign mem_data1[6] = mem_data_out[6] ;
assign mem_data1[5] = mem_data_out[5] ;
assign mem_data1[4] = mem_data_out[4] ;
assign mem_data1[2] = mem_data_out[2] ;
assign mem_data1[1] = mem_data_out[1] ;
assign mem_data1[0] = mem_data_out[0] ;
assign mem_data_out[7] = mem_data1[7] ;
assign mem_data1[3] = mem_data_out[3] ;

clk_gen clk_gen1 ( .clk ( clk ) , .p_clk ( sig_p_clk ) , 
    .n_clk ( sig_n_clk ) ) ;
DFFARX1_RVT \mem1/mem_data2_reg[7] ( .D ( n180 ) , .CLK ( ccd_setup_0 ) , 
    .RSTB ( n573 ) , .Q ( n584 ) ) ;
DFFARX1_RVT \mem1/mem_data2_reg[2] ( .D ( n185 ) , .CLK ( ZCTSNET_1 ) , 
    .RSTB ( n573 ) , .Q ( n585 ) ) ;
DFFARX1_LVT \mem1/mem_data2_reg[6] ( .D ( n181 ) , .CLK ( ZCTSNET_0 ) , 
    .RSTB ( n573 ) , .Q ( n696 ) ) ;
DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[0] ( .D ( n251 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_mdr_out [0] ) ) ;
DFFARX1_RVT \top_mc1/acc1/acc_out_reg[0] ( .D ( n249 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_acc_out [0] ) ) ;
DFFARX1_RVT \mem1/mem_data2_reg[0] ( .D ( n187 ) , .CLK ( ZCTSNET_1 ) , 
    .RSTB ( n573 ) , .Q ( n701 ) ) ;
DFFARX1_RVT \mem1/mem_data2_reg[5] ( .D ( n182 ) , .CLK ( ZCTSNET_0 ) , 
    .RSTB ( n573 ) , .Q ( n697 ) ) ;
DFFARX1_RVT \top_mc1/acc1/acc_out_reg[7] ( .D ( n242 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_acc_out [7] ) , .QN ( n705 ) ) ;
DFFARX1_RVT \mem1/mem_data2_reg[1] ( .D ( n186 ) , .CLK ( ZCTSNET_0 ) , 
    .RSTB ( n573 ) , .Q ( n700 ) ) ;
DFFARX1_RVT \mem1/mem_data2_reg[3] ( .D ( n562 ) , .CLK ( ZCTSNET_1 ) , 
    .RSTB ( n573 ) , .Q ( n699 ) ) ;
DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[3] ( .D ( n255 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( gre_net_83 ) , .Q ( \top_mc1/sig_mdr_out [3] ) ) ;
DFFARX1_RVT \top_mc1/acc1/acc_out_reg[3] ( .D ( n246 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_acc_out [3] ) , .QN ( n708 ) ) ;
DFFARX1_RVT \mem1/mem_data2_reg[4] ( .D ( n561 ) , .CLK ( ZCTSNET_1 ) , 
    .RSTB ( n573 ) , .Q ( n698 ) ) ;
DFFARX1_HVT \top_mc1/acc1/acc_out_reg[4] ( .D ( n245 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n573 ) , .Q ( \top_mc1/sig_acc_out [4] ) , .QN ( n703 ) ) ;
DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[1] ( .D ( n257 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_mdr_out [1] ) ) ;
DFFARX1_RVT \top_mc1/acc1/acc_out_reg[1] ( .D ( n248 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_acc_out [1] ) , .QN ( n706 ) ) ;
DFFARX1_RVT \top_mc1/acc1/acc_out_reg[5] ( .D ( n244 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_acc_out [5] ) , .QN ( n704 ) ) ;
DFFARX1_RVT \top_mc1/acc1/acc_out_reg[6] ( .D ( n243 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_acc_out [6] ) ) ;
DFFARX1_RVT \top_mc1/mdr1/mdr_out_reg[2] ( .D ( n256 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_mdr_out [2] ) ) ;
DFFARX1_RVT \top_mc1/acc1/acc_out_reg[2] ( .D ( n247 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_acc_out [2] ) , .QN ( n702 ) ) ;
DFFX1_RVT \mem1/xn_reg[0] ( .D ( n195 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [0] ) ) ;
DFFX1_RVT \mem1/xn1_reg[0] ( .D ( n235 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [0] ) ) ;
DFFX1_RVT \mem1/xn1_reg[7] ( .D ( n228 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [7] ) ) ;
DFFX1_RVT \mem1/one_reg[0] ( .D ( n211 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/one [0] ) ) ;
DFFX1_RVT \mem1/one_reg[7] ( .D ( n204 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/one [7] ) ) ;
DFFX1_RVT \mem1/tmp_reg[0] ( .D ( n203 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [0] ) ) ;
DFFX1_RVT \mem1/tmp_reg[7] ( .D ( n196 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [7] ) ) ;
DFFX1_RVT \mem1/xn_reg[7] ( .D ( n188 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [7] ) ) ;
DFFX1_RVT \mem1/last_n_reg[0] ( .D ( n219 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [0] ) ) ;
DFFX1_RVT \mem1/last_n_reg[7] ( .D ( n212 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [7] ) ) ;
DFFX1_RVT \mem1/n_reg[0] ( .D ( n227 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/n [0] ) ) ;
DFFX1_RVT \mem1/n_reg[7] ( .D ( n220 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/n [7] ) ) ;
DFFX1_RVT \mem1/last_n_reg[3] ( .D ( n216 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [3] ) ) ;
DFFX1_RVT \mem1/xn1_reg[3] ( .D ( n232 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [3] ) ) ;
DFFX1_RVT \mem1/n_reg[3] ( .D ( n224 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/n [3] ) ) ;
DFFX1_RVT \mem1/one_reg[3] ( .D ( n208 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/one [3] ) ) ;
DFFX1_RVT \mem1/tmp_reg[3] ( .D ( n200 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [3] ) ) ;
DFFX1_RVT \mem1/xn_reg[3] ( .D ( n192 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [3] ) ) ;
DFFX1_RVT \mem1/xn1_reg[4] ( .D ( n231 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [4] ) ) ;
DFFX1_RVT \mem1/n_reg[4] ( .D ( n223 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/n [4] ) ) ;
DFFX1_RVT \mem1/last_n_reg[4] ( .D ( n215 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [4] ) ) ;
DFFX1_RVT \mem1/one_reg[4] ( .D ( n207 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/one [4] ) ) ;
DFFX1_RVT \mem1/tmp_reg[4] ( .D ( n199 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [4] ) ) ;
DFFX1_RVT \mem1/xn_reg[4] ( .D ( n191 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [4] ) ) ;
DFFX1_RVT \mem1/last_n_reg[1] ( .D ( n218 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [1] ) ) ;
DFFX1_RVT \mem1/xn1_reg[1] ( .D ( n234 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [1] ) ) ;
DFFX1_RVT \mem1/n_reg[1] ( .D ( n226 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/n [1] ) ) ;
DFFX1_RVT \mem1/one_reg[1] ( .D ( n210 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/one [1] ) ) ;
DFFX1_RVT \mem1/tmp_reg[1] ( .D ( n202 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [1] ) ) ;
DFFX1_RVT \mem1/xn_reg[1] ( .D ( n194 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [1] ) ) ;
DFFX1_RVT \mem1/xn1_reg[5] ( .D ( n230 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [5] ) ) ;
DFFX1_RVT \mem1/n_reg[5] ( .D ( n222 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/n [5] ) , .QN ( n709 ) ) ;
DFFX1_RVT \mem1/last_n_reg[5] ( .D ( n214 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [5] ) ) ;
DFFX1_RVT \mem1/one_reg[5] ( .D ( n206 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/one [5] ) ) ;
DFFX1_RVT \mem1/tmp_reg[5] ( .D ( n198 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [5] ) ) ;
DFFX1_RVT \mem1/xn_reg[5] ( .D ( n190 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [5] ) ) ;
DFFX1_RVT \mem1/xn1_reg[6] ( .D ( n229 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [6] ) ) ;
DFFX1_RVT \mem1/n_reg[6] ( .D ( n221 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/n [6] ) ) ;
DFFX1_RVT \mem1/last_n_reg[6] ( .D ( n213 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [6] ) ) ;
DFFX1_RVT \mem1/one_reg[6] ( .D ( n205 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/one [6] ) ) ;
DFFX1_RVT \mem1/tmp_reg[6] ( .D ( n197 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [6] ) ) ;
DFFX1_RVT \mem1/xn_reg[6] ( .D ( n189 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [6] ) ) ;
DFFX1_RVT \mem1/xn1_reg[2] ( .D ( n233 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn1 [2] ) ) ;
DFFX1_RVT \mem1/n_reg[2] ( .D ( n225 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/n [2] ) ) ;
DFFX1_RVT \mem1/last_n_reg[2] ( .D ( n217 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/last_n [2] ) ) ;
DFFX1_RVT \mem1/one_reg[2] ( .D ( n209 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/one [2] ) ) ;
DFFX1_RVT \mem1/tmp_reg[2] ( .D ( n201 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem1/tmp [2] ) ) ;
DFFX1_RVT \mem1/xn_reg[2] ( .D ( n193 ) , .CLK ( ZCTSNET_1 ) , 
    .Q ( \mem1/xn [2] ) ) ;
DFFARX1_RVT R_0 ( .D ( n241 ) , .CLK ( ZCTSNET_2 ) , .RSTB ( n571 ) , 
    .Q ( n554 ) ) ;
DFFASX1_RVT R_1 ( .D ( n560 ) , .CLK ( ZCTSNET_2 ) , .SETB ( n571 ) , 
    .Q ( n553 ) ) ;
DFFASX1_RVT R_2 ( .D ( n559 ) , .CLK ( ZCTSNET_2 ) , .SETB ( n571 ) , 
    .Q ( n552 ) ) ;
DFFARX1_RVT R_3 ( .D ( n558 ) , .CLK ( ZCTSNET_2 ) , .RSTB ( n571 ) , 
    .Q ( n551 ) ) ;
DFFARX1_HVT \mem1/temp_reg ( .D ( optlc_net_67 ) , .CLK ( ZCTSNET_1 ) , 
    .RSTB ( n573 ) , .Q ( \mem1/temp ) , .QN ( n707 ) ) ;
NBUFFX2_HVT gre_h_inst_2319 ( .A ( n571 ) , .Y ( gre_net_83 ) ) ;
AND2X1_HVT U324 ( .A1 ( n578 ) , .A2 ( mem_data2[0] ) , 
    .Y ( mem_data_in[0] ) ) ;
AND2X1_HVT U325 ( .A1 ( n578 ) , .A2 ( mem_data2[1] ) , 
    .Y ( mem_data_in[1] ) ) ;
AND2X1_HVT U326 ( .A1 ( n578 ) , .A2 ( mem_data2[2] ) , 
    .Y ( mem_data_in[2] ) ) ;
AND2X1_HVT U327 ( .A1 ( n578 ) , .A2 ( mem_data2[3] ) , 
    .Y ( mem_data_in[3] ) ) ;
AND2X1_HVT U328 ( .A1 ( n578 ) , .A2 ( n698 ) , .Y ( mem_data_in[4] ) ) ;
AND2X1_HVT U329 ( .A1 ( n578 ) , .A2 ( mem_data2[5] ) , 
    .Y ( mem_data_in[5] ) ) ;
AND2X1_HVT U330 ( .A1 ( n578 ) , .A2 ( n696 ) , .Y ( mem_data_in[6] ) ) ;
AND2X1_HVT U331 ( .A1 ( n578 ) , .A2 ( mem_data2[7] ) , 
    .Y ( mem_data_in[7] ) ) ;
AND2X1_LVT U355 ( .A1 ( n645 ) , .A2 ( n435 ) , .Y ( n468 ) ) ;
OAI21X2_LVT U359 ( .A1 ( n707 ) , .A2 ( n540 ) , .A3 ( n613 ) , .Y ( n304 ) ) ;
AO22X1_RVT U360 ( .A1 ( n305 ) , .A2 ( mem_data_out[2] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [2] ) , .Y ( n201 ) ) ;
AO22X1_RVT U374 ( .A1 ( mem_data_out[2] ) , .A2 ( n302 ) , .A3 ( n301 ) , 
    .A4 ( \mem1/last_n [2] ) , .Y ( n217 ) ) ;
AND2X1_RVT U384 ( .A1 ( n544 ) , .A2 ( n573 ) , .Y ( n309 ) ) ;
AO22X1_RVT U387 ( .A1 ( mem_data_out[2] ) , .A2 ( n309 ) , .A3 ( n310 ) , 
    .A4 ( \mem1/xn1 [2] ) , .Y ( n233 ) ) ;
AO22X1_RVT U389 ( .A1 ( n305 ) , .A2 ( mem_data_out[6] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [6] ) , .Y ( n197 ) ) ;
AO22X1_RVT U391 ( .A1 ( mem_data_out[6] ) , .A2 ( n302 ) , .A3 ( n301 ) , 
    .A4 ( \mem1/last_n [6] ) , .Y ( n213 ) ) ;
AO22X1_RVT U393 ( .A1 ( mem_data_out[6] ) , .A2 ( n309 ) , .A3 ( n310 ) , 
    .A4 ( \mem1/xn1 [6] ) , .Y ( n229 ) ) ;
AO22X1_RVT U395 ( .A1 ( n305 ) , .A2 ( mem_data_out[5] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [5] ) , .Y ( n198 ) ) ;
AO22X1_RVT U399 ( .A1 ( mem_data_out[5] ) , .A2 ( n309 ) , .A3 ( n310 ) , 
    .A4 ( \mem1/xn1 [5] ) , .Y ( n230 ) ) ;
AO22X1_RVT U401 ( .A1 ( n305 ) , .A2 ( mem_data_out[1] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [1] ) , .Y ( n202 ) ) ;
AO22X1_RVT U404 ( .A1 ( mem_data_out[1] ) , .A2 ( n309 ) , .A3 ( n310 ) , 
    .A4 ( \mem1/xn1 [1] ) , .Y ( n234 ) ) ;
NAND2X0_RVT U407 ( .A1 ( n297 ) , .A2 ( n633 ) , .Y ( n295 ) ) ;
AO22X1_RVT U410 ( .A1 ( n305 ) , .A2 ( mem_data_out[4] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [4] ) , .Y ( n199 ) ) ;
AO22X1_RVT U412 ( .A1 ( mem_data_out[4] ) , .A2 ( n302 ) , .A3 ( n301 ) , 
    .A4 ( \mem1/last_n [4] ) , .Y ( n215 ) ) ;
AO22X1_RVT U414 ( .A1 ( mem_data_out[4] ) , .A2 ( n309 ) , .A3 ( n310 ) , 
    .A4 ( \mem1/xn1 [4] ) , .Y ( n231 ) ) ;
AO22X1_RVT U416 ( .A1 ( n305 ) , .A2 ( mem_data_out[3] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [3] ) , .Y ( n200 ) ) ;
AO22X1_RVT U419 ( .A1 ( n681 ) , .A2 ( n309 ) , .A3 ( n310 ) , 
    .A4 ( \mem1/xn1 [3] ) , .Y ( n232 ) ) ;
NAND2X0_RVT U421 ( .A1 ( n297 ) , .A2 ( n603 ) , .Y ( n298 ) ) ;
AO22X1_RVT U425 ( .A1 ( mem_data1[7] ) , .A2 ( n302 ) , .A3 ( n301 ) , 
    .A4 ( \mem1/last_n [7] ) , .Y ( n212 ) ) ;
AO22X1_RVT U428 ( .A1 ( n305 ) , .A2 ( mem_data1[7] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [7] ) , .Y ( n196 ) ) ;
AO22X1_RVT U429 ( .A1 ( n305 ) , .A2 ( mem_data_out[0] ) , .A3 ( n304 ) , 
    .A4 ( \mem1/tmp [0] ) , .Y ( n203 ) ) ;
AO22X1_RVT U434 ( .A1 ( mem_data1[7] ) , .A2 ( n309 ) , .A3 ( n310 ) , 
    .A4 ( \mem1/xn1 [7] ) , .Y ( n228 ) ) ;
NAND2X0_RVT U435 ( .A1 ( n604 ) , .A2 ( n544 ) , .Y ( n311 ) ) ;
NAND2X0_RVT U439 ( .A1 ( \top_mc1/sig_acc_out [0] ) , 
    .A2 ( \top_mc1/sig_mdr_out [0] ) , .Y ( n458 ) ) ;
INVX0_HVT U440 ( .A ( n458 ) , .Y ( n333 ) ) ;
NAND4X0_RVT ctmTdsLR_1_2212 ( .A1 ( n415 ) , .A2 ( n366 ) , .A3 ( n520 ) , 
    .A4 ( n666 ) , .Y ( n509 ) ) ;
AO221X1_LVT ctmTdsLR_1_2213 ( .A1 ( n527 ) , .A2 ( \mem1/one [4] ) , 
    .A3 ( n540 ) , .A4 ( \mem1/tmp [4] ) , .A5 ( n374 ) , .Y ( n352 ) ) ;
NBUFFX2_RVT ccd_setup_inst_2446 ( .A ( ZCTSNET_1 ) , .Y ( ccd_setup_0 ) ) ;
INVX0_HVT ctmTdsLR_1_578 ( .A ( n312 ) , .Y ( tmp_net6 ) ) ;
NAND2X0_RVT ctmTdsLR_2_579 ( .A1 ( tmp_net6 ) , .A2 ( n527 ) , .Y ( n308 ) ) ;
MUX21X1_HVT U449 ( .A1 ( \top_mc1/sig_acc_out [2] ) , .A2 ( n516 ) , 
    .S0 ( ZBUF_262_0 ) , .Y ( n247 ) ) ;
INVX1_LVT ctmTdsLR_1_2243 ( .A ( tmp_net49 ) , .Y ( n485 ) ) ;
AND4X4_LVT ctmTdsLR_1_2198 ( .A1 ( n435 ) , .A2 ( n490 ) , .A3 ( n385 ) , 
    .A4 ( n644 ) , .Y ( n527 ) ) ;
INVX2_RVT ctmTdsLR_1_2239 ( .A ( tmp_net47 ) , .Y ( n613 ) ) ;
MUX21X1_RVT U457 ( .A1 ( \top_mc1/sig_acc_out [6] ) , .A2 ( n517 ) , 
    .S0 ( ZBUF_262_0 ) , .Y ( n243 ) ) ;
MUX21X1_RVT U458 ( .A1 ( n696 ) , .A2 ( ropt_net_86 ) , .S0 ( n520 ) , 
    .Y ( n252 ) ) ;
FADDX1_RVT U459 ( .A ( \top_mc1/sig_mdr_out [5] ) , 
    .B ( \top_mc1/sig_acc_out [5] ) , .CI ( n328 ) , .CO ( n405 ) , 
    .S ( n332 ) ) ;
OR2X2_LVT ctmTdsLR_1_2199 ( .A1 ( mem_data2[2] ) , .A2 ( tmp_net28 ) , 
    .Y ( n498 ) ) ;
INVX2_RVT ctmTdsLR_2_2200 ( .A ( n524 ) , .Y ( tmp_net28 ) ) ;
MUX21X1_RVT U464 ( .A1 ( \top_mc1/sig_acc_out [5] ) , .A2 ( n518 ) , 
    .S0 ( ZBUF_262_0 ) , .Y ( n244 ) ) ;
MUX21X1_RVT U465 ( .A1 ( n697 ) , .A2 ( \top_mc1/sig_mdr_out [5] ) , 
    .S0 ( n520 ) , .Y ( n253 ) ) ;
OAI221X1_RVT ctmTdsLR_1_2219 ( .A1 ( n398 ) , .A2 ( n402 ) , .A3 ( n397 ) , 
    .A4 ( n396 ) , .A5 ( tmp_net34 ) , .Y ( n238 ) ) ;
NAND2X0_HVT ctmTdsLR_2_2220 ( .A1 ( tmp_net48 ) , 
    .A2 ( \top_mc1/sig_ir_out [2] ) , .Y ( tmp_net34 ) ) ;
AO21X1_HVT U470 ( .A1 ( n337 ) , .A2 ( n462 ) , .A3 ( n336 ) , .Y ( n519 ) ) ;
MUX21X1_HVT U471 ( .A1 ( \top_mc1/sig_acc_out [1] ) , .A2 ( n519 ) , 
    .S0 ( ZBUF_262_0 ) , .Y ( n248 ) ) ;
AND3X4_LVT ctmTdsLR_1_2201 ( .A1 ( n472 ) , .A2 ( n644 ) , .A3 ( n288 ) , 
    .Y ( n544 ) ) ;
OA21X1_LVT ctmTdsLR_1_2202 ( .A1 ( n531 ) , .A2 ( n442 ) , .A3 ( tmp_net29 ) , 
    .Y ( n391 ) ) ;
AO21X1_RVT U477 ( .A1 ( n342 ) , .A2 ( n462 ) , .A3 ( n341 ) , .Y ( n513 ) ) ;
MUX21X1_RVT U478 ( .A1 ( \top_mc1/sig_acc_out [4] ) , .A2 ( n513 ) , 
    .S0 ( ZBUF_262_0 ) , .Y ( n245 ) ) ;
MUX21X1_RVT U479 ( .A1 ( n698 ) , .A2 ( \top_mc1/sig_mdr_out [4] ) , 
    .S0 ( n520 ) , .Y ( n254 ) ) ;
INVX0_LVT ctmTdsLR_1_2245 ( .A ( tmp_net50 ) , .Y ( n675 ) ) ;
AND2X1_LVT U483 ( .A1 ( n490 ) , .A2 ( n421 ) , .Y ( n484 ) ) ;
NAND2X0_LVT U484 ( .A1 ( n485 ) , .A2 ( n484 ) , .Y ( n442 ) ) ;
AND2X1_LVT U485 ( .A1 ( n578 ) , .A2 ( n442 ) , .Y ( n480 ) ) ;
NAND2X0_LVT U487 ( .A1 ( n480 ) , .A2 ( n486 ) , .Y ( n374 ) ) ;
NOR2X0_HVT ctmTdsLR_1_2217 ( .A1 ( \top_mc1/sig_pc_out [3] ) , .A2 ( n505 ) , 
    .Y ( tmp_net33 ) ) ;
MUX41X1_RVT ctmTdsLR_1_2218 ( .A1 ( \top_mc1/sig_mdr_out [1] ) , 
    .A3 ( n617 ) , .A2 ( tmp_net39 ) , .A4 ( n663 ) , 
    .S0 ( \top_mc1/sig_mdr_out [1] ) , .S1 ( \top_mc1/sig_acc_out [1] ) , 
    .Y ( n336 ) ) ;
NAND2X0_RVT U491 ( .A1 ( n544 ) , .A2 ( \mem1/xn1 [4] ) , .Y ( n349 ) ) ;
OR2X1_RVT U493 ( .A1 ( n621 ) , .A2 ( n648 ) , .Y ( n419 ) ) ;
AO221X1_LVT ctmTdsLR_1_2214 ( .A1 ( n527 ) , .A2 ( \mem1/one [3] ) , 
    .A3 ( n540 ) , .A4 ( \mem1/tmp [3] ) , .A5 ( n374 ) , .Y ( n379 ) ) ;
NAND3X0_RVT ctmTdsLR_1_2267 ( .A1 ( tmp_net64 ) , .A2 ( n390 ) , 
    .A3 ( n389 ) , .Y ( n393 ) ) ;
AO21X1_HVT U502 ( .A1 ( n357 ) , .A2 ( n462 ) , .A3 ( n356 ) , .Y ( n514 ) ) ;
MUX21X1_HVT U503 ( .A1 ( \top_mc1/sig_acc_out [3] ) , .A2 ( n514 ) , 
    .S0 ( ZBUF_262_0 ) , .Y ( n246 ) ) ;
NAND3X1_RVT ctmTdsLR_2_2203 ( .A1 ( n473 ) , .A2 ( n472 ) , 
    .A3 ( \mem1/n [1] ) , .Y ( tmp_net29 ) ) ;
MUX41X1_RVT ctmTdsLR_1_2204 ( .A1 ( ropt_net_85 ) , .A3 ( n617 ) , 
    .A2 ( tmp_net39 ) , .A4 ( n663 ) , .S0 ( ropt_net_85 ) , 
    .S1 ( \top_mc1/sig_acc_out [2] ) , .Y ( n317 ) ) ;
AND3X1_RVT U512 ( .A1 ( n623 ) , .A2 ( n637 ) , .A3 ( n241 ) , .Y ( n364 ) ) ;
INVX1_RVT ctmTdsLR_1_2221 ( .A ( tmp_net35 ) , .Y ( n452 ) ) ;
NAND2X0_LVT ctmTdsLR_2_2222 ( .A1 ( n665 ) , .A2 ( \top_mc1/sig_ir_out [7] ) , 
    .Y ( tmp_net35 ) ) ;
INVX0_RVT ctmTdsLR_1_2223 ( .A ( tmp_net36 ) , .Y ( n654 ) ) ;
NAND2X0_RVT U521 ( .A1 ( n509 ) , .A2 ( n505 ) , .Y ( n370 ) ) ;
NAND2X0_RVT U522 ( .A1 ( n401 ) , .A2 ( n370 ) , .Y ( n510 ) ) ;
NBUFFX2_HVT ropt_mt_inst_2447 ( .A ( \top_mc1/sig_mdr_out [6] ) , 
    .Y ( ropt_net_86 ) ) ;
INVX0_RVT gre_d_INV_149_inst_2309 ( .A ( \top_mc1/sig_state_out [0] ) , 
    .Y ( gre_INV_149_0 ) ) ;
NAND2X0_RVT ctmTdsLR_2_2224 ( .A1 ( n624 ) , .A2 ( n571 ) , .Y ( tmp_net36 ) ) ;
OA22X1_RVT ctmTdsLR_2_2240 ( .A1 ( \mem1/temp ) , .A2 ( n572 ) , 
    .A3 ( n591 ) , .A4 ( n594 ) , .Y ( tmp_net47 ) ) ;
NAND2X0_RVT U529 ( .A1 ( n544 ) , .A2 ( \mem1/xn1 [3] ) , .Y ( n376 ) ) ;
INVX0_RVT U534 ( .A ( n509 ) , .Y ( n402 ) ) ;
OA21X1_HVT U535 ( .A1 ( n402 ) , .A2 ( \top_mc1/sig_pc_out [0] ) , 
    .A3 ( n401 ) , .Y ( n396 ) ) ;
MUX21X1_RVT U536 ( .A1 ( n380 ) , .A2 ( n396 ) , .S0 ( n616 ) , .Y ( n382 ) ) ;
NAND2X0_RVT U538 ( .A1 ( n382 ) , .A2 ( n381 ) , .Y ( n240 ) ) ;
NAND2X0_RVT U541 ( .A1 ( n527 ) , .A2 ( \mem1/one [1] ) , .Y ( n384 ) ) ;
NBUFFX2_RVT U544 ( .A ( n385 ) , .Y ( n531 ) ) ;
MUX41X1_RVT ctmTdsLR_1_2205 ( .A1 ( \top_mc1/sig_mdr_out [3] ) , 
    .A3 ( n617 ) , .A2 ( tmp_net39 ) , .A4 ( n663 ) , 
    .S0 ( \top_mc1/sig_mdr_out [3] ) , .S1 ( \top_mc1/sig_acc_out [3] ) , 
    .Y ( n356 ) ) ;
OAI21X2_RVT ctmTdsLR_1_2206 ( .A1 ( n707 ) , .A2 ( n497 ) , .A3 ( n613 ) , 
    .Y ( n602 ) ) ;
AO21X1_HVT U549 ( .A1 ( n475 ) , .A2 ( n643 ) , .A3 ( n529 ) , .Y ( n390 ) ) ;
NBUFFX2_HVT ZBUF_110_inst_2276 ( .A ( \top_mc1/sig_acc_out [0] ) , 
    .Y ( ZBUF_110_0 ) ) ;
INVX0_HVT U555 ( .A ( n589 ) , .Y ( n397 ) ) ;
NAND2X0_HVT U556 ( .A1 ( n397 ) , .A2 ( \top_mc1/sig_pc_out [0] ) , 
    .Y ( n395 ) ) ;
MUX21X1_HVT U557 ( .A1 ( n397 ) , .A2 ( n395 ) , .S0 ( n616 ) , .Y ( n398 ) ) ;
TIEH_RVT optlc_2292 ( .Y ( optlc_net_67 ) ) ;
NAND2X0_HVT U561 ( .A1 ( n404 ) , .A2 ( n403 ) , .Y ( n239 ) ) ;
TIEL_HVT optlc_2293 ( .Y ( optlc_net_68 ) ) ;
MUX41X1_RVT ctmTdsLR_1_2208 ( .A1 ( n456 ) , .A3 ( n456 ) , .A2 ( n454 ) , 
    .A4 ( n661 ) , .S0 ( \top_mc1/sig_mdr_out [0] ) , .S1 ( ZBUF_110_0 ) , 
    .Y ( n464 ) ) ;
OR3X1_HVT U570 ( .A1 ( \top_mc1/sig_state_out [1] ) , .A2 ( gre_INV_149_0 ) , 
    .A3 ( n631 ) , .Y ( n414 ) ) ;
NAND3X1_HVT U571 ( .A1 ( n415 ) , .A2 ( n520 ) , .A3 ( n414 ) , 
    .Y ( \top_mc1/sig_nstate [1] ) ) ;
AO22X1_RVT U574 ( .A1 ( n544 ) , .A2 ( \mem1/xn1 [5] ) , .A3 ( n546 ) , 
    .A4 ( \mem1/xn [5] ) , .Y ( n433 ) ) ;
OR2X1_RVT U576 ( .A1 ( n419 ) , .A2 ( n475 ) , .Y ( n439 ) ) ;
OR2X1_RVT U577 ( .A1 ( n440 ) , .A2 ( n439 ) , .Y ( n424 ) ) ;
NAND2X0_RVT U578 ( .A1 ( n475 ) , .A2 ( n531 ) , .Y ( n418 ) ) ;
INVX0_HVT U579 ( .A ( n484 ) , .Y ( n417 ) ) ;
NAND4X1_RVT U582 ( .A1 ( n485 ) , .A2 ( n475 ) , .A3 ( n421 ) , .A4 ( n288 ) , 
    .Y ( n536 ) ) ;
NAND2X0_LVT U588 ( .A1 ( n531 ) , .A2 ( n709 ) , .Y ( n426 ) ) ;
NAND4X0_RVT U589 ( .A1 ( n428 ) , .A2 ( n475 ) , .A3 ( n427 ) , .A4 ( n426 ) , 
    .Y ( n429 ) ) ;
NAND2X0_RVT U593 ( .A1 ( n539 ) , .A2 ( \mem1/last_n [0] ) , .Y ( n444 ) ) ;
AND3X1_RVT U596 ( .A1 ( n438 ) , .A2 ( n578 ) , .A3 ( n437 ) , .Y ( n443 ) ) ;
AO21X1_RVT U597 ( .A1 ( n440 ) , .A2 ( n491 ) , .A3 ( n439 ) , .Y ( n441 ) ) ;
AND4X1_LVT ctmTdsLR_2_2268 ( .A1 ( n391 ) , .A2 ( n384 ) , .A3 ( n383 ) , 
    .A4 ( n578 ) , .Y ( tmp_net64 ) ) ;
TIEL_HVT optlc_2294 ( .Y ( optlc_net_69 ) ) ;
INVX0_HVT U609 ( .A ( tmp_net39 ) , .Y ( n454 ) ) ;
NAND3X0_RVT ctmTdsLR_1_2233 ( .A1 ( tmp_net42 ) , .A2 ( tmp_net44 ) , 
    .A3 ( tmp_net46 ) , .Y ( n517 ) ) ;
NAND2X0_RVT ctmTdsLR_2_2234 ( .A1 ( n327 ) , .A2 ( n462 ) , .Y ( tmp_net42 ) ) ;
NAND3X1_HVT U617 ( .A1 ( n464 ) , .A2 ( n511 ) , .A3 ( n463 ) , .Y ( n512 ) ) ;
OA21X1_HVT U618 ( .A1 ( ZBUF_110_0 ) , .A2 ( n511 ) , .A3 ( n512 ) , 
    .Y ( n249 ) ) ;
NAND2X0_HVT ctmTdsLR_3_2235 ( .A1 ( tmp_net43 ) , 
    .A2 ( \top_mc1/sig_acc_out [6] ) , .Y ( tmp_net44 ) ) ;
NAND2X1_RVT U622 ( .A1 ( n546 ) , .A2 ( \mem1/xn [6] ) , .Y ( n471 ) ) ;
OR2X2_RVT U627 ( .A1 ( n644 ) , .A2 ( n475 ) , .Y ( n528 ) ) ;
XOR2X2_RVT U628 ( .A1 ( n528 ) , .A2 ( n531 ) , .Y ( n476 ) ) ;
NAND2X0_RVT U629 ( .A1 ( n476 ) , .A2 ( n477 ) , .Y ( n478 ) ) ;
AND2X1_RVT U634 ( .A1 ( n578 ) , .A2 ( n486 ) , .Y ( n537 ) ) ;
AO21X1_LVT U638 ( .A1 ( n537 ) , .A2 ( n535 ) , .A3 ( n680 ) , .Y ( n496 ) ) ;
AO21X1_RVT U641 ( .A1 ( n492 ) , .A2 ( n491 ) , .A3 ( n529 ) , .Y ( n494 ) ) ;
NOR2X0_HVT U650 ( .A1 ( \top_mc1/sig_pc_out [4] ) , .A2 ( n505 ) , 
    .Y ( n506 ) ) ;
AO222X1_RVT U652 ( .A1 ( n510 ) , .A2 ( \top_mc1/sig_pc_out [4] ) , 
    .A3 ( n509 ) , .A4 ( n508 ) , .A5 ( tmp_net48 ) , 
    .A6 ( \top_mc1/sig_ir_out [4] ) , .Y ( n236 ) ) ;
INVX0_HVT U653 ( .A ( n511 ) , .Y ( n560 ) ) ;
NOR4X1_RVT U654 ( .A1 ( n514 ) , .A2 ( n512 ) , .A3 ( n513 ) , .A4 ( n515 ) , 
    .Y ( n559 ) ) ;
NOR4X1_RVT U655 ( .A1 ( n519 ) , .A2 ( n518 ) , .A3 ( n517 ) , .A4 ( n516 ) , 
    .Y ( n558 ) ) ;
MUX21X1_RVT U656 ( .A1 ( mem_data2[7] ) , .A2 ( gre_net_84 ) , .S0 ( n520 ) , 
    .Y ( n250 ) ) ;
AO21X1_RVT U663 ( .A1 ( n531 ) , .A2 ( n530 ) , .A3 ( n529 ) , .Y ( n532 ) ) ;
NAND2X0_RVT U666 ( .A1 ( n538 ) , .A2 ( n545 ) , .Y ( n543 ) ) ;
INVX8_HVT U287 ( .A ( n572 ) , .Y ( n573 ) ) ;
NAND2X0_HVT ctmTdsLR_1_2258 ( .A1 ( n462 ) , .A2 ( tmp_net58 ) , .Y ( n463 ) ) ;
INVX0_HVT U322 ( .A ( mem_data2[7] ) , .Y ( n577 ) ) ;
NAND4X0_LVT U531 ( .A1 ( n377 ) , .A2 ( n376 ) , .A3 ( n375 ) , .A4 ( n529 ) , 
    .Y ( n378 ) ) ;
OA21X1_HVT ctmTdsLR_2_2259 ( .A1 ( \top_mc1/sig_mdr_out [0] ) , 
    .A2 ( ZBUF_110_0 ) , .A3 ( n458 ) , .Y ( tmp_net58 ) ) ;
AO222X1_HVT ctmTdsLR_2_590 ( .A1 ( n510 ) , .A2 ( \top_mc1/sig_pc_out [3] ) , 
    .A3 ( n509 ) , .A4 ( tmp_net33 ) , .A5 ( tmp_net48 ) , 
    .A6 ( \top_mc1/sig_ir_out [3] ) , .Y ( n237 ) ) ;
OA21X1_RVT U586 ( .A1 ( n531 ) , .A2 ( BUF_net_0 ) , .A3 ( n435 ) , 
    .Y ( n428 ) ) ;
NOR2X4_RVT U303 ( .A1 ( n706 ) , .A2 ( n666 ) , .Y ( mem_data_out[1] ) ) ;
NAND4X0_LVT U496 ( .A1 ( n350 ) , .A2 ( n349 ) , .A3 ( n348 ) , .A4 ( n529 ) , 
    .Y ( n351 ) ) ;
NBUFFX2_HVT gre_mt_inst_2320 ( .A ( \top_mc1/sig_mdr_out [7] ) , 
    .Y ( gre_net_84 ) ) ;
OA22X1_LVT U605 ( .A1 ( mem_data2[0] ) , .A2 ( n578 ) , .A3 ( n450 ) , 
    .A4 ( n449 ) , .Y ( n187 ) ) ;
XNOR2X1_RVT U316 ( .A1 ( \top_mc1/sig_ir_out [7] ) , 
    .A2 ( \top_mc1/sig_ir_out [6] ) , .Y ( n320 ) ) ;
DFFARX1_LVT \top_mc1/state1/state_out_reg[1]_rep1 ( 
    .D ( \top_mc1/sig_nstate [1] ) , .CLK ( ZCTSNET_2 ) , .RSTB ( n571 ) , 
    .QN ( n599 ) ) ;
NAND2X0_RVT U372 ( .A1 ( n539 ) , .A2 ( n613 ) , .Y ( n285 ) ) ;
NAND3X0_LVT U665 ( .A1 ( n537 ) , .A2 ( n536 ) , .A3 ( n535 ) , .Y ( n538 ) ) ;
NAND4X1_LVT U486 ( .A1 ( n343 ) , .A2 ( n421 ) , .A3 ( n620 ) , .A4 ( n644 ) , 
    .Y ( n486 ) ) ;
OA22X1_LVT U497 ( .A1 ( mem_data2[4] ) , .A2 ( n578 ) , .A3 ( n351 ) , 
    .A4 ( n352 ) , .Y ( n561 ) ) ;
OA22X1_LVT U532 ( .A1 ( mem_data2[3] ) , .A2 ( n578 ) , .A3 ( n378 ) , 
    .A4 ( n379 ) , .Y ( n562 ) ) ;
MUX21X2_LVT U337 ( .A1 ( n629 ) , .A2 ( n635 ) , .S0 ( n277 ) , .Y ( n385 ) ) ;
NAND4X0_LVT U590 ( .A1 ( n431 ) , .A2 ( n578 ) , .A3 ( n430 ) , .A4 ( n429 ) , 
    .Y ( n432 ) ) ;
OR2X1_LVT U291 ( .A1 ( \top_mc1/sig_state_out [2] ) , .A2 ( n277 ) , 
    .Y ( n275 ) ) ;
DFFARX1_LVT \top_mc1/state1/state_out_reg[0] ( 
    .D ( \top_mc1/sig_nstate [0] ) , .CLK ( ZCTSNET_2 ) , .RSTB ( n571 ) , 
    .Q ( \top_mc1/sig_state_out [0] ) ) ;
DFFARX1_LVT \top_mc1/state1/state_out_reg[1] ( 
    .D ( \top_mc1/sig_nstate [1] ) , .CLK ( ZCTSNET_2 ) , .RSTB ( n571 ) , 
    .Q ( \top_mc1/sig_state_out [1] ) ) ;
MUX21X1_HVT ctmTdsLR_4_2236 ( .A1 ( tmp_net39 ) , .A2 ( n663 ) , 
    .S0 ( ropt_net_86 ) , .Y ( tmp_net43 ) ) ;
OA21X1_RVT U640 ( .A1 ( n531 ) , .A2 ( n490 ) , .A3 ( n528 ) , .Y ( n492 ) ) ;
NAND4X0_LVT U643 ( .A1 ( n496 ) , .A2 ( n494 ) , .A3 ( n495 ) , .A4 ( n493 ) , 
    .Y ( n504 ) ) ;
AND2X4_LVT U321 ( .A1 ( n521 ) , .A2 ( n322 ) , .Y ( n524 ) ) ;
DFFARX1_LVT \top_mc1/pc_logic1/pc_out_reg[3] ( .D ( n237 ) , 
    .CLK ( ZCTSNET_2 ) , .RSTB ( n571 ) , .Q ( \top_mc1/sig_pc_out [3] ) ) ;
DFFARX1_LVT \top_mc1/pc_logic1/pc_out_reg[4] ( .D ( n236 ) , 
    .CLK ( ZCTSNET_2 ) , .RSTB ( n573 ) , .Q ( \top_mc1/sig_pc_out [4] ) ) ;
NAND4X0_LVT U598 ( .A1 ( n443 ) , .A2 ( n441 ) , .A3 ( n444 ) , .A4 ( n442 ) , 
    .Y ( n450 ) ) ;
AND2X1_LVT U375 ( .A1 ( n427 ) , .A2 ( n385 ) , .Y ( n473 ) ) ;
NAND3X0_RVT U670 ( .A1 ( n545 ) , .A2 ( \mem1/xn1 [7] ) , .A3 ( n544 ) , 
    .Y ( n548 ) ) ;
MUX21X2_LVT U335 ( .A1 ( n627 ) , .A2 ( n652 ) , .S0 ( n277 ) , .Y ( n388 ) ) ;
OA22X1_LVT U552 ( .A1 ( n578 ) , .A2 ( mem_data2[1] ) , .A3 ( n394 ) , 
    .A4 ( n393 ) , .Y ( n186 ) ) ;
AND2X1_LVT U369 ( .A1 ( n288 ) , .A2 ( n427 ) , .Y ( n416 ) ) ;
AND4X1_LVT U584 ( .A1 ( n424 ) , .A2 ( n423 ) , .A3 ( n422 ) , .A4 ( n536 ) , 
    .Y ( n431 ) ) ;
INVX4_RVT U351 ( .A ( n385 ) , .Y ( n288 ) ) ;
NAND3X0_LVT U668 ( .A1 ( n540 ) , .A2 ( n545 ) , .A3 ( \mem1/tmp [7] ) , 
    .Y ( n541 ) ) ;
MUX21X1_RVT U436 ( .A1 ( n311 ) , .A2 ( \mem1/xn1 [0] ) , .S0 ( n310 ) , 
    .Y ( n235 ) ) ;
NAND2X0_LVT U385 ( .A1 ( n544 ) , .A2 ( n613 ) , .Y ( n292 ) ) ;
OR2X2_LVT U494 ( .A1 ( n419 ) , .A2 ( n524 ) , .Y ( n529 ) ) ;
NAND3X0_HVT ctmTdsLR_5_2237 ( .A1 ( ropt_net_86 ) , .A2 ( gre_a_INV_72_0 ) , 
    .A3 ( n617 ) , .Y ( tmp_net46 ) ) ;
OA22X1_LVT U591 ( .A1 ( n433 ) , .A2 ( n432 ) , .A3 ( n697 ) , .A4 ( n578 ) , 
    .Y ( n182 ) ) ;
OA22X1_RVT U581 ( .A1 ( n417 ) , .A2 ( n491 ) , .A3 ( n419 ) , .A4 ( n418 ) , 
    .Y ( n423 ) ) ;
INVX2_RVT ctmTdsLR_1_2260 ( .A ( tmp_net59 ) , .Y ( n588 ) ) ;
AND2X4_LVT U340 ( .A1 ( n643 ) , .A2 ( n472 ) , .Y ( n546 ) ) ;
NAND2X0_RVT U550 ( .A1 ( n546 ) , .A2 ( \mem1/xn [1] ) , .Y ( n389 ) ) ;
NOR2X4_RVT U311 ( .A1 ( n704 ) , .A2 ( n666 ) , .Y ( mem_data_out[5] ) ) ;
NAND2X0_RVT U437 ( .A1 ( n546 ) , .A2 ( n604 ) , .Y ( n314 ) ) ;
AND2X1_RVT U342 ( .A1 ( n546 ) , .A2 ( n573 ) , .Y ( n303 ) ) ;
NAND3X0_RVT U671 ( .A1 ( n545 ) , .A2 ( n546 ) , .A3 ( \mem1/xn [7] ) , 
    .Y ( n547 ) ) ;
NAND3X1_RVT U633 ( .A1 ( n485 ) , .A2 ( n484 ) , .A3 ( n531 ) , .Y ( n535 ) ) ;
DFFARX1_RVT \top_mc1/ir1/ir_out_reg[0] ( .D ( n264 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_ir_out [0] ) , .QN ( n628 ) ) ;
NAND4X0_RVT U595 ( .A1 ( n643 ) , .A2 ( n490 ) , .A3 ( \mem1/one [0] ) , 
    .A4 ( n435 ) , .Y ( n437 ) ) ;
NOR2X4_RVT U313 ( .A1 ( n666 ) , .A2 ( gre_a_INV_72_0 ) , 
    .Y ( mem_data_out[6] ) ) ;
DFFASX1_RVT \top_mc1/state1/state_out_reg[2] ( .D ( optlc_net_81 ) , 
    .CLK ( sig_p_clk ) , .SETB ( n571 ) , .Q ( \top_mc1/sig_state_out [2] ) , 
    .QN ( n630 ) ) ;
NAND2X0_RVT U585 ( .A1 ( n527 ) , .A2 ( \mem1/one [5] ) , .Y ( n430 ) ) ;
AO22X1_RVT U427 ( .A1 ( mem_data1[7] ) , .A2 ( n303 ) , .A3 ( n590 ) , 
    .A4 ( \mem1/xn [7] ) , .Y ( n188 ) ) ;
AO22X1_RVT U415 ( .A1 ( n681 ) , .A2 ( n303 ) , .A3 ( n590 ) , 
    .A4 ( \mem1/xn [3] ) , .Y ( n192 ) ) ;
AO22X1_RVT U388 ( .A1 ( mem_data_out[6] ) , .A2 ( n303 ) , .A3 ( n590 ) , 
    .A4 ( \mem1/xn [6] ) , .Y ( n189 ) ) ;
AO22X1_RVT U417 ( .A1 ( n681 ) , .A2 ( n306 ) , .A3 ( n588 ) , 
    .A4 ( \mem1/one [3] ) , .Y ( n208 ) ) ;
AO22X1_RVT U397 ( .A1 ( mem_data_out[5] ) , .A2 ( n302 ) , .A3 ( n301 ) , 
    .A4 ( BUF_net_0 ) , .Y ( n214 ) ) ;
AO22X1_RVT U394 ( .A1 ( mem_data_out[5] ) , .A2 ( n303 ) , .A3 ( n590 ) , 
    .A4 ( \mem1/xn [5] ) , .Y ( n190 ) ) ;
AO22X1_RVT U430 ( .A1 ( mem_data1[7] ) , .A2 ( n306 ) , .A3 ( n588 ) , 
    .A4 ( \mem1/one [7] ) , .Y ( n204 ) ) ;
AO22X1_RVT U396 ( .A1 ( mem_data_out[5] ) , .A2 ( n306 ) , .A3 ( n588 ) , 
    .A4 ( \mem1/one [5] ) , .Y ( n206 ) ) ;
AO22X1_RVT U390 ( .A1 ( mem_data_out[6] ) , .A2 ( n306 ) , .A3 ( n588 ) , 
    .A4 ( \mem1/one [6] ) , .Y ( n205 ) ) ;
AO22X1_RVT U409 ( .A1 ( mem_data_out[4] ) , .A2 ( n303 ) , .A3 ( n590 ) , 
    .A4 ( \mem1/xn [4] ) , .Y ( n191 ) ) ;
AO22X1_RVT U402 ( .A1 ( mem_data_out[1] ) , .A2 ( n306 ) , .A3 ( n588 ) , 
    .A4 ( \mem1/one [1] ) , .Y ( n210 ) ) ;
AO22X1_RVT U400 ( .A1 ( mem_data_out[1] ) , .A2 ( n303 ) , .A3 ( n590 ) , 
    .A4 ( \mem1/xn [1] ) , .Y ( n194 ) ) ;
AO22X1_RVT U411 ( .A1 ( mem_data_out[4] ) , .A2 ( n306 ) , .A3 ( n588 ) , 
    .A4 ( \mem1/one [4] ) , .Y ( n207 ) ) ;
AO22X1_RVT U365 ( .A1 ( mem_data_out[2] ) , .A2 ( n306 ) , .A3 ( n588 ) , 
    .A4 ( \mem1/one [2] ) , .Y ( n209 ) ) ;
AO22X1_RVT U349 ( .A1 ( mem_data_out[2] ) , .A2 ( n303 ) , .A3 ( n590 ) , 
    .A4 ( \mem1/xn [2] ) , .Y ( n193 ) ) ;
AND2X1_RVT U405 ( .A1 ( n539 ) , .A2 ( n667 ) , .Y ( n297 ) ) ;
AO22X1_RVT U392 ( .A1 ( n300 ) , .A2 ( mem_data_out[6] ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [6] ) , .Y ( n221 ) ) ;
AO22X1_RVT U423 ( .A1 ( mem_data1[7] ) , .A2 ( n300 ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [7] ) , .Y ( n220 ) ) ;
AO22X1_RVT U403 ( .A1 ( n300 ) , .A2 ( mem_data_out[1] ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [1] ) , .Y ( n226 ) ) ;
AO22X1_RVT U398 ( .A1 ( mem_data_out[5] ) , .A2 ( n300 ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [5] ) , .Y ( n222 ) ) ;
AO22X1_RVT U381 ( .A1 ( mem_data_out[2] ) , .A2 ( n300 ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [2] ) , .Y ( n225 ) ) ;
AO22X1_RVT U413 ( .A1 ( n300 ) , .A2 ( mem_data_out[4] ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [4] ) , .Y ( n223 ) ) ;
MUX21X1_RVT U422 ( .A1 ( n298 ) , .A2 ( \mem1/last_n [3] ) , .S0 ( n301 ) , 
    .Y ( n216 ) ) ;
AO22X1_RVT U426 ( .A1 ( mem_data_out[0] ) , .A2 ( n302 ) , .A3 ( n301 ) , 
    .A4 ( \mem1/last_n [0] ) , .Y ( n219 ) ) ;
NAND2X0_RVT U623 ( .A1 ( n527 ) , .A2 ( \mem1/one [6] ) , .Y ( n470 ) ) ;
DFFARX1_RVT \top_mc1/ir1/ir_out_reg[5] ( .D ( n259 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( n637 ) , .QN ( n665 ) ) ;
OR2X1_RVT U505 ( .A1 ( n275 ) , .A2 ( n661 ) , .Y ( n361 ) ) ;
NBUFFX2_HVT ropt_mt_inst_2321 ( .A ( \top_mc1/sig_mdr_out [2] ) , 
    .Y ( ropt_net_85 ) ) ;
NAND2X0_LVT ctmTdsLR_2_2244 ( .A1 ( n620 ) , .A2 ( n427 ) , .Y ( tmp_net49 ) ) ;
NAND3X0_RVT ctmTdsLR_2_2246 ( .A1 ( n541 ) , .A2 ( n547 ) , .A3 ( n548 ) , 
    .Y ( tmp_net50 ) ) ;
AO22X1_RVT ctmTdsLR_3_2211 ( .A1 ( n546 ) , .A2 ( \mem1/xn [0] ) , 
    .A3 ( n544 ) , .A4 ( \mem1/xn1 [0] ) , .Y ( tmp_net31 ) ) ;
NAND2X0_RVT ctmTdsLR_1_2247 ( .A1 ( n281 ) , .A2 ( n601 ) , .Y ( tmp_net51 ) ) ;
NAND3X0_LVT ctmTdsLR_1_2248 ( .A1 ( tmp_net52 ) , .A2 ( tmp_net53 ) , 
    .A3 ( tmp_net54 ) , .Y ( n449 ) ) ;
NAND2X0_RVT ctmTdsLR_2_2249 ( .A1 ( n540 ) , .A2 ( \mem1/tmp [0] ) , 
    .Y ( tmp_net52 ) ) ;
INVX0_RVT ctmTdsLR_3_2250 ( .A ( tmp_net31 ) , .Y ( tmp_net53 ) ) ;
DFFARX1_RVT \top_mc1/ir1/ir_out_reg[3] ( .D ( n261 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_ir_out [3] ) , .QN ( n639 ) ) ;
DFFARX1_RVT \top_mc1/ir1/ir_out_reg[4] ( .D ( n260 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_ir_out [4] ) , .QN ( n625 ) ) ;
DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[1] ( .D ( n240 ) , 
    .CLK ( ZCTSNET_2 ) , .RSTB ( n573 ) , .Q ( n616 ) , .QN ( n636 ) ) ;
DFFARX1_RVT \top_mc1/ir1/ir_out_reg[1] ( .D ( n263 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( n605 ) , .QN ( n619 ) ) ;
INVX2_RVT U368 ( .A ( n645 ) , .Y ( n427 ) ) ;
INVX4_RVT U323 ( .A ( n524 ) , .Y ( n578 ) ) ;
MUX21X1_RVT U408 ( .A1 ( n295 ) , .A2 ( \mem1/last_n [1] ) , .S0 ( n301 ) , 
    .Y ( n218 ) ) ;
AND2X2_LVT U386 ( .A1 ( n292 ) , .A2 ( n601 ) , .Y ( n310 ) ) ;
OA22X1_RVT U344 ( .A1 ( \mem1/temp ) , .A2 ( n572 ) , .A3 ( n606 ) , 
    .A4 ( n594 ) , .Y ( n286 ) ) ;
NAND3X0_LVT U645 ( .A1 ( n539 ) , .A2 ( \mem1/last_n [2] ) , .A3 ( n498 ) , 
    .Y ( n501 ) ) ;
NAND3X0_RVT U667 ( .A1 ( n545 ) , .A2 ( n539 ) , .A3 ( \mem1/last_n [7] ) , 
    .Y ( n542 ) ) ;
AND2X1_RVT U379 ( .A1 ( n497 ) , .A2 ( n573 ) , .Y ( n300 ) ) ;
NAND2X0_LVT ctmTdsLR_2_2261 ( .A1 ( n598 ) , .A2 ( n600 ) , .Y ( tmp_net59 ) ) ;
NOR2X4_RVT U309 ( .A1 ( n703 ) , .A2 ( n666 ) , .Y ( mem_data_out[4] ) ) ;
NOR2X4_RVT U305 ( .A1 ( n702 ) , .A2 ( n666 ) , .Y ( mem_data_out[2] ) ) ;
MUX21X1_RVT U438 ( .A1 ( \mem1/xn [0] ) , .A2 ( n314 ) , .S0 ( tmp_net51 ) , 
    .Y ( n195 ) ) ;
NAND3X0_RVT U661 ( .A1 ( n578 ) , .A2 ( n527 ) , .A3 ( \mem1/one [7] ) , 
    .Y ( n533 ) ) ;
FADDX1_RVT U466 ( .A ( \top_mc1/sig_mdr_out [1] ) , 
    .B ( \top_mc1/sig_acc_out [1] ) , .CI ( n333 ) , .CO ( n323 ) , 
    .S ( n337 ) ) ;
AO22X1_RVT U284 ( .A1 ( n554 ) , .A2 ( n553 ) , .A3 ( n552 ) , .A4 ( n551 ) , 
    .Y ( n241 ) ) ;
INVX0_HVT U510 ( .A ( n631 ) , .Y ( n365 ) ) ;
FADDX1_RVT U452 ( .A ( ropt_net_85 ) , .B ( \top_mc1/sig_acc_out [2] ) , 
    .CI ( n323 ) , .CO ( n353 ) , .S ( n318 ) ) ;
NBUFFX4_HVT U513 ( .A ( n585 ) , .Y ( mem_data2[2] ) ) ;
DFFARX2_HVT \top_mc1/mdr1/mdr_out_reg[4] ( .D ( n254 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n573 ) , .Q ( \top_mc1/sig_mdr_out [4] ) ) ;
FADDX1_RVT U498 ( .A ( \top_mc1/sig_mdr_out [3] ) , 
    .B ( \top_mc1/sig_acc_out [3] ) , .CI ( n353 ) , .CO ( n338 ) , 
    .S ( n357 ) ) ;
INVX2_RVT U350 ( .A ( n646 ) , .Y ( n490 ) ) ;
NAND4X0_RVT U514 ( .A1 ( n364 ) , .A2 ( n365 ) , 
    .A3 ( \top_mc1/sig_state_out [1] ) , .A4 ( n710 ) , .Y ( n366 ) ) ;
INVX0_HVT U506 ( .A ( n361 ) , .Y ( n360 ) ) ;
OR2X1_HVT U509 ( .A1 ( \top_mc1/sig_ir_out [7] ) , .A2 ( n361 ) , 
    .Y ( n415 ) ) ;
DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[5] ( .D ( n253 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n573 ) , .Q ( \top_mc1/sig_mdr_out [5] ) ) ;
FADDX1_RVT U473 ( .A ( \top_mc1/sig_mdr_out [4] ) , 
    .B ( \top_mc1/sig_acc_out [4] ) , .CI ( n338 ) , .CO ( n328 ) , 
    .S ( n342 ) ) ;
NBUFFX4_HVT U635 ( .A ( n584 ) , .Y ( mem_data2[7] ) ) ;
NBUFFX4_RVT U548 ( .A ( n646 ) , .Y ( n475 ) ) ;
DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[7] ( .D ( n250 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n573 ) , .Q ( \top_mc1/sig_mdr_out [7] ) ) ;
DFFARX1_HVT \top_mc1/mdr1/mdr_out_reg[6] ( .D ( n252 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n573 ) , .Q ( \top_mc1/sig_mdr_out [6] ) ) ;
INVX0_HVT U575 ( .A ( n416 ) , .Y ( n440 ) ) ;
INVX0_RVT U580 ( .A ( n643 ) , .Y ( n491 ) ) ;
NAND3X0_RVT U542 ( .A1 ( n468 ) , .A2 ( \mem1/tmp [1] ) , .A3 ( n343 ) , 
    .Y ( n383 ) ) ;
NAND3X0_RVT U583 ( .A1 ( n468 ) , .A2 ( n343 ) , .A3 ( \mem1/tmp [5] ) , 
    .Y ( n422 ) ) ;
NAND3X0_RVT U624 ( .A1 ( n468 ) , .A2 ( \mem1/tmp [6] ) , .A3 ( n343 ) , 
    .Y ( n469 ) ) ;
NAND3X1_RVT U594 ( .A1 ( \mem1/n [0] ) , .A2 ( n473 ) , .A3 ( n472 ) , 
    .Y ( n438 ) ) ;
NAND2X0_HVT U608 ( .A1 ( n617 ) , .A2 ( \top_mc1/sig_mdr_out [0] ) , 
    .Y ( n456 ) ) ;
OR2X1_RVT U520 ( .A1 ( tmp_net48 ) , .A2 ( n509 ) , .Y ( n401 ) ) ;
FADDX1_RVT U562 ( .A ( ropt_net_86 ) , .B ( \top_mc1/sig_acc_out [6] ) , 
    .CI ( n405 ) , .CO ( n407 ) , .S ( n327 ) ) ;
INVX1_RVT U602 ( .A ( n529 ) , .Y ( n477 ) ) ;
NAND3X0_LVT U642 ( .A1 ( n540 ) , .A2 ( \mem1/tmp [2] ) , .A3 ( n498 ) , 
    .Y ( n493 ) ) ;
NAND2X0_HVT U533 ( .A1 ( n509 ) , .A2 ( \top_mc1/sig_pc_out [0] ) , 
    .Y ( n380 ) ) ;
NAND3X0_LVT U646 ( .A1 ( n546 ) , .A2 ( \mem1/xn [2] ) , .A3 ( n498 ) , 
    .Y ( n500 ) ) ;
NAND3X0_RVT U530 ( .A1 ( \mem1/n [3] ) , .A2 ( n473 ) , .A3 ( n472 ) , 
    .Y ( n375 ) ) ;
NAND3X0_RVT U495 ( .A1 ( \mem1/n [4] ) , .A2 ( n473 ) , .A3 ( n472 ) , 
    .Y ( n348 ) ) ;
NAND3X0_RVT U626 ( .A1 ( \mem1/n [6] ) , .A2 ( n473 ) , .A3 ( n472 ) , 
    .Y ( n479 ) ) ;
TIEL_HVT optlc_2295 ( .Y ( optlc_net_70 ) ) ;
NAND2X0_HVT U537 ( .A1 ( tmp_net48 ) , .A2 ( n605 ) , .Y ( n381 ) ) ;
NAND2X0_HVT U560 ( .A1 ( tmp_net48 ) , .A2 ( \top_mc1/sig_ir_out [0] ) , 
    .Y ( n403 ) ) ;
MUX21X1_HVT U559 ( .A1 ( n402 ) , .A2 ( n401 ) , 
    .S0 ( \top_mc1/sig_pc_out [0] ) , .Y ( n404 ) ) ;
AO21X1_HVT U463 ( .A1 ( n332 ) , .A2 ( n462 ) , .A3 ( n331 ) , .Y ( n518 ) ) ;
AND2X1_RVT U371 ( .A1 ( n539 ) , .A2 ( n573 ) , .Y ( n302 ) ) ;
AND2X2_RVT U301 ( .A1 ( n667 ) , .A2 ( ZBUF_110_0 ) , .Y ( mem_data_out[0] ) ) ;
AO21X1_RVT U568 ( .A1 ( n411 ) , .A2 ( n462 ) , .A3 ( n410 ) , .Y ( n515 ) ) ;
MUX21X1_HVT U651 ( .A1 ( \top_mc1/sig_pc_out [4] ) , .A2 ( n506 ) , 
    .S0 ( \top_mc1/sig_pc_out [3] ) , .Y ( n508 ) ) ;
AO21X1_HVT U445 ( .A1 ( n318 ) , .A2 ( n462 ) , .A3 ( n317 ) , .Y ( n516 ) ) ;
AO22X1_RVT U540 ( .A1 ( n544 ) , .A2 ( \mem1/xn1 [1] ) , .A3 ( n539 ) , 
    .A4 ( \mem1/last_n [1] ) , .Y ( n394 ) ) ;
AND2X2_RVT U357 ( .A1 ( n540 ) , .A2 ( n573 ) , .Y ( n305 ) ) ;
MUX21X1_HVT U592 ( .A1 ( mem_data2[0] ) , .A2 ( \top_mc1/sig_ir_out [0] ) , 
    .S0 ( n679 ) , .Y ( n264 ) ) ;
MUX21X1_HVT U632 ( .A1 ( mem_data2[2] ) , .A2 ( \top_mc1/sig_ir_out [2] ) , 
    .S0 ( n679 ) , .Y ( n262 ) ) ;
MUX21X1_RVT U573 ( .A1 ( n697 ) , .A2 ( n663 ) , .S0 ( n679 ) , .Y ( n259 ) ) ;
MUX21X1_HVT U525 ( .A1 ( mem_data2[3] ) , .A2 ( \top_mc1/sig_ir_out [3] ) , 
    .S0 ( n679 ) , .Y ( n261 ) ) ;
MUX21X1_RVT U451 ( .A1 ( mem_data2[2] ) , .A2 ( ropt_net_85 ) , .S0 ( n520 ) , 
    .Y ( n256 ) ) ;
MUX21X1_RVT U504 ( .A1 ( mem_data2[3] ) , .A2 ( \top_mc1/sig_mdr_out [3] ) , 
    .S0 ( n520 ) , .Y ( n255 ) ) ;
MUX21X1_RVT U619 ( .A1 ( mem_data2[0] ) , .A2 ( \top_mc1/sig_mdr_out [0] ) , 
    .S0 ( n520 ) , .Y ( n251 ) ) ;
MUX21X1_HVT U480 ( .A1 ( n698 ) , .A2 ( \top_mc1/sig_ir_out [4] ) , 
    .S0 ( n679 ) , .Y ( n260 ) ) ;
MUX21X1_RVT U539 ( .A1 ( mem_data2[1] ) , .A2 ( n605 ) , .S0 ( n679 ) , 
    .Y ( n263 ) ) ;
MUX21X1_HVT U472 ( .A1 ( n700 ) , .A2 ( \top_mc1/sig_mdr_out [1] ) , 
    .S0 ( n520 ) , .Y ( n257 ) ) ;
MUX21X1_RVT U657 ( .A1 ( mem_data2[7] ) , .A2 ( n617 ) , .S0 ( n679 ) , 
    .Y ( n265 ) ) ;
MUX21X1_HVT U620 ( .A1 ( n696 ) , .A2 ( \top_mc1/sig_ir_out [6] ) , 
    .S0 ( n679 ) , .Y ( n258 ) ) ;
MUX21X1_RVT U569 ( .A1 ( \top_mc1/sig_acc_out [7] ) , .A2 ( n515 ) , 
    .S0 ( ZBUF_262_0 ) , .Y ( n242 ) ) ;
NAND2X0_HVT U572 ( .A1 ( n415 ) , .A2 ( n524 ) , 
    .Y ( \top_mc1/sig_nstate [0] ) ) ;
DFFARX1_LVT \top_mc1/ir1/ir_out_reg[7] ( .D ( n265 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_ir_out [7] ) , .QN ( n710 ) ) ;
AND2X2_RVT U356 ( .A1 ( n343 ) , .A2 ( n468 ) , .Y ( n540 ) ) ;
NAND3X0_LVT U647 ( .A1 ( n544 ) , .A2 ( \mem1/xn1 [2] ) , .A3 ( n498 ) , 
    .Y ( n499 ) ) ;
AO22X1_RVT U424 ( .A1 ( n300 ) , .A2 ( mem_data_out[0] ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [0] ) , .Y ( n227 ) ) ;
AO22X1_RVT U418 ( .A1 ( n300 ) , .A2 ( mem_data_out[3] ) , .A3 ( n602 ) , 
    .A4 ( \mem1/n [3] ) , .Y ( n224 ) ) ;
INVX2_RVT U289 ( .A ( n636 ) , .Y ( n609 ) ) ;
NAND3X1_RVT U290 ( .A1 ( n613 ) , .A2 ( n643 ) , .A3 ( n472 ) , .Y ( n281 ) ) ;
NAND2X0_LVT ctmTdsLR_1_2269 ( .A1 ( n503 ) , .A2 ( tmp_net66 ) , .Y ( n185 ) ) ;
TIEL_HVT optlc_2296 ( .Y ( optlc_net_71 ) ) ;
NAND2X0_RVT U295 ( .A1 ( n613 ) , .A2 ( n527 ) , .Y ( n598 ) ) ;
INVX0_HVT ctmTdsLR_2_568 ( .A ( \top_mc1/sig_state_out [1] ) , 
    .Y ( tmp_net4 ) ) ;
NAND3X1_RVT ctmTdsLR_4_2251 ( .A1 ( n477 ) , .A2 ( n475 ) , .A3 ( n644 ) , 
    .Y ( tmp_net54 ) ) ;
INVX4_HVT U315 ( .A ( n603 ) , .Y ( mem_data_out[3] ) ) ;
NBUFFX4_HVT U332 ( .A ( n701 ) , .Y ( mem_data2[0] ) ) ;
NBUFFX4_HVT U333 ( .A ( n699 ) , .Y ( mem_data2[3] ) ) ;
OR2X1_RVT U336 ( .A1 ( \mem1/temp ) , .A2 ( n286 ) , .Y ( n600 ) ) ;
INVX0_RVT U341 ( .A ( n312 ) , .Y ( n604 ) ) ;
INVX0_RVT U343 ( .A ( n498 ) , .Y ( n680 ) ) ;
INVX1_RVT U367 ( .A ( n639 ) , .Y ( n640 ) ) ;
INVX0_HVT U376 ( .A ( n630 ) , .Y ( n631 ) ) ;
INVX4_HVT U406 ( .A ( n603 ) , .Y ( n681 ) ) ;
NAND2X0_RVT U431 ( .A1 ( n452 ) , .A2 ( n654 ) , .Y ( n606 ) ) ;
INVX0_RVT ctmTdsLR_1_2252 ( .A ( tmp_net55 ) , .Y ( n550 ) ) ;
NAND3X0_RVT ctmTdsLR_2_2253 ( .A1 ( n533 ) , .A2 ( n532 ) , .A3 ( n534 ) , 
    .Y ( tmp_net55 ) ) ;
NAND2X0_RVT U546 ( .A1 ( n654 ) , .A2 ( n452 ) , .Y ( n591 ) ) ;
NBUFFX2_HVT gre_a_BUF_66_inst_2312 ( .A ( n697 ) , .Y ( mem_data2[5] ) ) ;
OR2X1_LVT U553 ( .A1 ( n277 ) , .A2 ( \top_mc1/sig_state_out [2] ) , 
    .Y ( n594 ) ) ;
NBUFFX4_RVT ZCTSBUF_2070_1369 ( .A ( sig_n_clk ) , .Y ( ZCTSNET_0 ) ) ;
AO22X1_LVT U636 ( .A1 ( \top_mc1/sig_pc_out [3] ) , .A2 ( n607 ) , 
    .A3 ( n614 ) , .A4 ( n640 ) , .Y ( n620 ) ) ;
OR2X1_RVT U637 ( .A1 ( \mem1/temp ) , .A2 ( n286 ) , .Y ( n601 ) ) ;
INVX2_RVT ctmTdsLR_1_2254 ( .A ( tmp_net56 ) , .Y ( n497 ) ) ;
NAND2X0_LVT ctmTdsLR_2_2255 ( .A1 ( n473 ) , .A2 ( n472 ) , .Y ( tmp_net56 ) ) ;
OR2X2_RVT U658 ( .A1 ( n708 ) , .A2 ( n666 ) , .Y ( n603 ) ) ;
OR2X1_RVT U669 ( .A1 ( ZBUF_110_0 ) , .A2 ( n666 ) , .Y ( n312 ) ) ;
NBUFFX8_LVT ZCTSBUF_3274_1370 ( .A ( sig_n_clk ) , .Y ( ZCTSNET_1 ) ) ;
OR2X2_LVT U675 ( .A1 ( n599 ) , .A2 ( \top_mc1/sig_state_out [0] ) , 
    .Y ( n607 ) ) ;
INVX0_RVT ctmTdsLR_1_2256 ( .A ( tmp_net57 ) , .Y ( n306 ) ) ;
AOI22X1_RVT ctmTdsLR_1_583 ( .A1 ( n544 ) , .A2 ( \mem1/xn1 [6] ) , 
    .A3 ( n539 ) , .A4 ( \mem1/last_n [6] ) , .Y ( n674 ) ) ;
AO22X1_LVT U684 ( .A1 ( n607 ) , .A2 ( \top_mc1/sig_pc_out [3] ) , 
    .A3 ( n614 ) , .A4 ( n640 ) , .Y ( n621 ) ) ;
INVX1_RVT U686 ( .A ( n625 ) , .Y ( n626 ) ) ;
INVX0_RVT U688 ( .A ( n628 ) , .Y ( n629 ) ) ;
NAND2X0_RVT ctmTdsLR_1_2262 ( .A1 ( n598 ) , .A2 ( n600 ) , .Y ( tmp_net60 ) ) ;
MUX21X2_LVT U694 ( .A1 ( ZINV_72_0 ) , .A2 ( n609 ) , .S0 ( n607 ) , 
    .Y ( n645 ) ) ;
MUX21X2_LVT U695 ( .A1 ( n627 ) , .A2 ( n652 ) , .S0 ( n277 ) , .Y ( n646 ) ) ;
AO22X1_LVT U696 ( .A1 ( n607 ) , .A2 ( \top_mc1/sig_pc_out [4] ) , 
    .A3 ( n614 ) , .A4 ( n626 ) , .Y ( n647 ) ) ;
AO22X1_LVT U697 ( .A1 ( n607 ) , .A2 ( \top_mc1/sig_pc_out [4] ) , 
    .A3 ( n614 ) , .A4 ( n626 ) , .Y ( n648 ) ) ;
INVX0_HVT U705 ( .A ( n637 ) , .Y ( n661 ) ) ;
INVX2_HVT U707 ( .A ( n638 ) , .Y ( n663 ) ) ;
MUX41X1_HVT ctmTdsLR_1_2192 ( .A1 ( \top_mc1/sig_mdr_out [5] ) , 
    .A3 ( n617 ) , .A2 ( tmp_net39 ) , .A4 ( n663 ) , 
    .S0 ( \top_mc1/sig_mdr_out [5] ) , .S1 ( \top_mc1/sig_acc_out [5] ) , 
    .Y ( n331 ) ) ;
INVX0_RVT U711 ( .A ( n666 ) , .Y ( n667 ) ) ;
NAND3X0_LVT U712 ( .A1 ( n498 ) , .A2 ( n497 ) , .A3 ( \mem1/n [2] ) , 
    .Y ( n502 ) ) ;
OR2X2_LVT U713 ( .A1 ( \top_mc1/sig_state_out [0] ) , .A2 ( n599 ) , 
    .Y ( n277 ) ) ;
INVX1_RVT ctmTdsLR_3_2271 ( .A ( n504 ) , .Y ( tmp_net66 ) ) ;
AND4X1_LVT U648_roptpi_2272 ( .A1 ( n501 ) , .A2 ( n502 ) , .A3 ( n500 ) , 
    .A4 ( n499 ) , .Y ( n503 ) ) ;
NAND2X0_RVT ctmTdsLR_2_2257 ( .A1 ( n573 ) , .A2 ( n527 ) , .Y ( tmp_net57 ) ) ;
OA22X1_LVT U718 ( .A1 ( mem_data2[6] ) , .A2 ( n578 ) , .A3 ( n683 ) , 
    .A4 ( n673 ) , .Y ( n181 ) ) ;
NAND4X0_LVT U719 ( .A1 ( n674 ) , .A2 ( n478 ) , .A3 ( n480 ) , .A4 ( n479 ) , 
    .Y ( n673 ) ) ;
AND2X1_LVT U720 ( .A1 ( n621 ) , .A2 ( n648 ) , .Y ( n435 ) ) ;
NAND4X0_LVT U723 ( .A1 ( n675 ) , .A2 ( n550 ) , .A3 ( n543 ) , .A4 ( n542 ) , 
    .Y ( n180 ) ) ;
TIEL_HVT optlc_2297 ( .Y ( optlc_net_72 ) ) ;
AND2X2_HVT ctmTdsLR_2_2229_roptpi_2274 ( .A1 ( n638 ) , 
    .A2 ( \top_mc1/sig_ir_out [7] ) , .Y ( tmp_net39 ) ) ;
INVX0_HVT U727 ( .A ( n521 ) , .Y ( n678 ) ) ;
AND3X2_HVT ctmTdsLR_2_2242_roptpi_2275 ( .A1 ( \top_mc1/sig_ir_out [6] ) , 
    .A2 ( n617 ) , .A3 ( n360 ) , .Y ( tmp_net48 ) ) ;
NBUFFX2_HVT U733 ( .A ( n698 ) , .Y ( mem_data2[4] ) ) ;
NBUFFX2_HVT U734 ( .A ( n696 ) , .Y ( mem_data2[6] ) ) ;
TIEL_HVT optlc_2298 ( .Y ( optlc_net_73 ) ) ;
DFFARX1_RVT \top_mc1/ir1/ir_out_reg[2] ( .D ( n262 ) , .CLK ( ZCTSNET_2 ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_ir_out [2] ) , .QN ( n641 ) ) ;
DFFARX1_LVT \top_mc1/ir1/ir_out_reg[6] ( .D ( n258 ) , .CLK ( sig_p_clk ) , 
    .RSTB ( n571 ) , .Q ( \top_mc1/sig_ir_out [6] ) , .QN ( n623 ) ) ;
INVX0_RVT U690 ( .A ( n634 ) , .Y ( n635 ) ) ;
INVX0_LVT U366 ( .A ( n641 ) , .Y ( n627 ) ) ;
INVX1_RVT U681 ( .A ( n642 ) , .Y ( n652 ) ) ;
NBUFFX16_LVT ZCTSBUF_770_1372 ( .A ( sig_p_clk ) , .Y ( ZCTSNET_2 ) ) ;
OR2X1_RVT U317 ( .A1 ( n320 ) , .A2 ( n275 ) , .Y ( n322 ) ) ;
NBUFFX4_HVT U450 ( .A ( n322 ) , .Y ( n520 ) ) ;
INVX0_RVT U482 ( .A ( n647 ) , .Y ( n421 ) ) ;
INVX0_RVT U685 ( .A ( n623 ) , .Y ( n624 ) ) ;
INVX8_HVT U285 ( .A ( aps_rename_1_ ) , .Y ( n571 ) ) ;
MUX21X2_LVT U693 ( .A1 ( ZINV_72_0 ) , .A2 ( n609 ) , .S0 ( n607 ) , 
    .Y ( n644 ) ) ;
TIEL_HVT optlc_2299 ( .Y ( optlc_net_74 ) ) ;
AND2X1_LVT U352 ( .A1 ( n490 ) , .A2 ( n288 ) , .Y ( n343 ) ) ;
AND2X1_LVT U692 ( .A1 ( n644 ) , .A2 ( n385 ) , .Y ( n643 ) ) ;
NBUFFX2_HVT U286 ( .A ( aps_rename_1_ ) , .Y ( n572 ) ) ;
TIEL_HVT optlc_2300 ( .Y ( optlc_net_75 ) ) ;
AND2X2_LVT U370 ( .A1 ( n416 ) , .A2 ( n472 ) , .Y ( n539 ) ) ;
INVX0_RVT U662 ( .A ( n528 ) , .Y ( n530 ) ) ;
INVX0_HVT gre_a_INV_72_inst_2314 ( .A ( \top_mc1/sig_acc_out [6] ) , 
    .Y ( gre_a_INV_72_0 ) ) ;
TIEL_HVT optlc_2301 ( .Y ( optlc_net_76 ) ) ;
INVX4_HVT U297 ( .A ( n678 ) , .Y ( n679 ) ) ;
MUX21X1_RVT U433 ( .A1 ( \mem1/one [0] ) , .A2 ( n308 ) , .S0 ( tmp_net60 ) , 
    .Y ( n211 ) ) ;
DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[0] ( .D ( n239 ) , 
    .CLK ( ZCTSNET_2 ) , .RSTB ( n573 ) , .Q ( \top_mc1/sig_pc_out [0] ) , 
    .QN ( n634 ) ) ;
DFFARX1_RVT \top_mc1/pc_logic1/pc_out_reg[2] ( .D ( n238 ) , 
    .CLK ( ZCTSNET_2 ) , .RSTB ( n573 ) , .Q ( n589 ) , .QN ( n642 ) ) ;
TIEL_HVT optlc_2302 ( .Y ( optlc_net_77 ) ) ;
NAND4X0_LVT U288 ( .A1 ( n471 ) , .A2 ( n470 ) , .A3 ( n536 ) , .A4 ( n469 ) , 
    .Y ( n683 ) ) ;
NAND3X0_HVT U292 ( .A1 ( n616 ) , .A2 ( n589 ) , 
    .A3 ( \top_mc1/sig_pc_out [0] ) , .Y ( n505 ) ) ;
TIEL_HVT optlc_2303 ( .Y ( optlc_net_78 ) ) ;
INVX0_HVT U299 ( .A ( n637 ) , .Y ( n638 ) ) ;
TIEL_HVT optlc_2304 ( .Y ( optlc_net_79 ) ) ;
INVX2_HVT U304 ( .A ( n710 ) , .Y ( n617 ) ) ;
NOR2X4_RVT U308 ( .A1 ( n705 ) , .A2 ( n666 ) , .Y ( mem_data1[7] ) ) ;
TIEL_HVT optlc_2305 ( .Y ( optlc_net_80 ) ) ;
AND2X1_RVT U314 ( .A1 ( n601 ) , .A2 ( n281 ) , .Y ( n590 ) ) ;
AND2X2_LVT U318 ( .A1 ( n600 ) , .A2 ( n285 ) , .Y ( n301 ) ) ;
AOI22X1_LVT U338 ( .A1 ( \mem1/xn [4] ) , .A2 ( n546 ) , 
    .A3 ( \mem1/last_n [4] ) , .A4 ( n539 ) , .Y ( n350 ) ) ;
AOI22X1_RVT U339 ( .A1 ( \mem1/xn [3] ) , .A2 ( n546 ) , 
    .A3 ( \mem1/last_n [3] ) , .A4 ( n539 ) , .Y ( n377 ) ) ;
OR2X1_HVT U345 ( .A1 ( n666 ) , .A2 ( n706 ) , .Y ( n633 ) ) ;
NAND3X0_RVT U347 ( .A1 ( n498 ) , .A2 ( \mem1/one [2] ) , .A3 ( n527 ) , 
    .Y ( n495 ) ) ;
HADDX1_RVT U354 ( .A0 ( n407 ) , .B0 ( n406 ) , .SO ( n411 ) ) ;
NAND3X0_LVT U358 ( .A1 ( n545 ) , .A2 ( n497 ) , .A3 ( \mem1/n [7] ) , 
    .Y ( n534 ) ) ;
NOR2X2_HVT U362 ( .A1 ( n617 ) , .A2 ( n637 ) , .Y ( n462 ) ) ;
NAND2X1_LVT U363 ( .A1 ( n577 ) , .A2 ( n524 ) , .Y ( n545 ) ) ;
HADDX1_HVT U364 ( .A0 ( \top_mc1/sig_acc_out [7] ) , .B0 ( gre_net_84 ) , 
    .SO ( n406 ) ) ;
TIEL_HVT optlc_2306 ( .Y ( optlc_net_81 ) ) ;
TIEL_HVT optlc_2307 ( .Y ( optlc_net_82 ) ) ;
AND3X4_LVT U441 ( .A1 ( n621 ) , .A2 ( n388 ) , .A3 ( n647 ) , .Y ( n472 ) ) ;
OR2X4_RVT U490 ( .A1 ( n267 ) , .A2 ( n594 ) , .Y ( n666 ) ) ;
NOR2X2_LVT U516 ( .A1 ( \top_mc1/sig_state_out [0] ) , .A2 ( n599 ) , 
    .Y ( n614 ) ) ;
INVX1_HVT SPARE_0 ( .A ( optlc_net_68 ) ) ;
INVX1_HVT SPARE_1 ( .A ( optlc_net_72 ) ) ;
DCAP_HVT \boundarycell!DCAP_HVT!0 () ;
DCAP_HVT \boundarycell!DCAP_HVT!1 () ;
DCAP_HVT \boundarycell!DCAP_HVT!2 () ;
DCAP_HVT \boundarycell!DCAP_HVT!3 () ;
DCAP_HVT \boundarycell!DCAP_HVT!4 () ;
DCAP_HVT \boundarycell!DCAP_HVT!5 () ;
DCAP_HVT \boundarycell!DCAP_HVT!6 () ;
DCAP_HVT \boundarycell!DCAP_HVT!7 () ;
DCAP_HVT \boundarycell!DCAP_HVT!8 () ;
DCAP_HVT \boundarycell!DCAP_HVT!9 () ;
DCAP_HVT \boundarycell!DCAP_HVT!10 () ;
DCAP_HVT \boundarycell!DCAP_HVT!11 () ;
DCAP_HVT \boundarycell!DCAP_HVT!12 () ;
DCAP_HVT \boundarycell!DCAP_HVT!13 () ;
DCAP_HVT \boundarycell!DCAP_HVT!14 () ;
DCAP_HVT \boundarycell!DCAP_HVT!15 () ;
DCAP_HVT \boundarycell!DCAP_HVT!16 () ;
DCAP_HVT \boundarycell!DCAP_HVT!17 () ;
DCAP_HVT \boundarycell!DCAP_HVT!18 () ;
DCAP_HVT \boundarycell!DCAP_HVT!19 () ;
DCAP_HVT \boundarycell!DCAP_HVT!20 () ;
DCAP_HVT \boundarycell!DCAP_HVT!21 () ;
DCAP_HVT \boundarycell!DCAP_HVT!22 () ;
DCAP_HVT \boundarycell!DCAP_HVT!23 () ;
DCAP_HVT \boundarycell!DCAP_HVT!24 () ;
DCAP_HVT \boundarycell!DCAP_HVT!25 () ;
DCAP_HVT \boundarycell!DCAP_HVT!26 () ;
DCAP_HVT \boundarycell!DCAP_HVT!27 () ;
DCAP_HVT \boundarycell!DCAP_HVT!28 () ;
DCAP_HVT \boundarycell!DCAP_HVT!29 () ;
DCAP_HVT \boundarycell!DCAP_HVT!30 () ;
DCAP_HVT \boundarycell!DCAP_HVT!31 () ;
DCAP_HVT \boundarycell!DCAP_HVT!32 () ;
DCAP_HVT \boundarycell!DCAP_HVT!33 () ;
DCAP_HVT \boundarycell!DCAP_HVT!34 () ;
DCAP_HVT \boundarycell!DCAP_HVT!35 () ;
DCAP_HVT \boundarycell!DCAP_HVT!36 () ;
DCAP_HVT \boundarycell!DCAP_HVT!37 () ;
DCAP_HVT \boundarycell!DCAP_HVT!38 () ;
DCAP_HVT \boundarycell!DCAP_HVT!39 () ;
DCAP_HVT \boundarycell!DCAP_HVT!40 () ;
DCAP_HVT \boundarycell!DCAP_HVT!41 () ;
DCAP_HVT \boundarycell!DCAP_HVT!42 () ;
DCAP_HVT \boundarycell!DCAP_HVT!43 () ;
DCAP_HVT \boundarycell!DCAP_HVT!44 () ;
DCAP_HVT \boundarycell!DCAP_HVT!45 () ;
DCAP_HVT \boundarycell!DCAP_HVT!46 () ;
DCAP_HVT \boundarycell!DCAP_HVT!47 () ;
DCAP_HVT \boundarycell!DCAP_HVT!48 () ;
DCAP_HVT \boundarycell!DCAP_HVT!49 () ;
DCAP_HVT \boundarycell!DCAP_HVT!50 () ;
DCAP_HVT \boundarycell!DCAP_HVT!51 () ;
DCAP_HVT \boundarycell!DCAP_HVT!52 () ;
DCAP_HVT \boundarycell!DCAP_HVT!53 () ;
DCAP_HVT \boundarycell!DCAP_HVT!54 () ;
DCAP_HVT \boundarycell!DCAP_HVT!55 () ;
DCAP_HVT \boundarycell!DCAP_HVT!56 () ;
DCAP_HVT \boundarycell!DCAP_HVT!57 () ;
DCAP_HVT \boundarycell!DCAP_HVT!58 () ;
DCAP_HVT \boundarycell!DCAP_HVT!59 () ;
DCAP_HVT \boundarycell!DCAP_HVT!60 () ;
DCAP_HVT \boundarycell!DCAP_HVT!61 () ;
DCAP_HVT \boundarycell!DCAP_HVT!62 () ;
DCAP_HVT \boundarycell!DCAP_HVT!63 () ;
DCAP_HVT \boundarycell!DCAP_HVT!64 () ;
DCAP_HVT \boundarycell!DCAP_HVT!65 () ;
DCAP_HVT \boundarycell!DCAP_HVT!66 () ;
DCAP_HVT \boundarycell!DCAP_HVT!67 () ;
DCAP_HVT \boundarycell!DCAP_HVT!68 () ;
DCAP_HVT \boundarycell!DCAP_HVT!69 () ;
DCAP_HVT \boundarycell!DCAP_HVT!70 () ;
DCAP_HVT \boundarycell!DCAP_HVT!71 () ;
INVX1_HVT SPARE_2 ( .A ( optlc_net_82 ) ) ;
INVX1_HVT SPARE_3 ( .A ( optlc_net_70 ) ) ;
INVX1_HVT SPARE_4 ( .A ( optlc_net_71 ) ) ;
NBUFFX2_HVT SPARE_0_0 ( .A ( optlc_net_68 ) ) ;
NBUFFX2_HVT SPARE_0_1 ( .A ( optlc_net_72 ) ) ;
NBUFFX2_HVT SPARE_0_2 ( .A ( optlc_net_82 ) ) ;
NBUFFX2_HVT SPARE_0_3 ( .A ( optlc_net_70 ) ) ;
NBUFFX2_HVT SPARE_0_4 ( .A ( optlc_net_71 ) ) ;
INVX2_HVT SPARE_1_0 ( .A ( optlc_net_81 ) ) ;
INVX2_HVT SPARE_1_1 ( .A ( optlc_net_68 ) ) ;
INVX2_HVT SPARE_1_2 ( .A ( optlc_net_72 ) ) ;
INVX2_HVT SPARE_1_3 ( .A ( optlc_net_75 ) ) ;
NBUFFX4_HVT SPARE_2_0 ( .A ( optlc_net_81 ) ) ;
NBUFFX4_HVT SPARE_2_1 ( .A ( optlc_net_68 ) ) ;
NBUFFX4_HVT SPARE_2_2 ( .A ( optlc_net_72 ) ) ;
NBUFFX4_HVT SPARE_2_3 ( .A ( optlc_net_71 ) ) ;
NAND2X1_HVT SPARE_3_0 ( .A1 ( optlc_net_81 ) , .A2 ( optlc_net_81 ) ) ;
NAND2X1_HVT SPARE_3_1 ( .A1 ( optlc_net_73 ) , .A2 ( optlc_net_73 ) ) ;
NAND2X1_HVT SPARE_3_2 ( .A1 ( optlc_net_75 ) , .A2 ( optlc_net_75 ) ) ;
NOR2X1_HVT SPARE_4_0 ( .A1 ( optlc_net_81 ) , .A2 ( optlc_net_81 ) ) ;
NOR2X1_HVT SPARE_4_1 ( .A1 ( optlc_net_78 ) , .A2 ( optlc_net_78 ) ) ;
NOR2X1_HVT SPARE_4_2 ( .A1 ( optlc_net_75 ) , .A2 ( optlc_net_75 ) ) ;
INVX4_HVT SPARE_5_0 ( .A ( optlc_net_73 ) ) ;
INVX4_HVT SPARE_5_1 ( .A ( optlc_net_77 ) ) ;
NBUFFX8_HVT SPARE_6_0 ( .A ( optlc_net_79 ) ) ;
NBUFFX8_HVT SPARE_6_1 ( .A ( optlc_net_69 ) ) ;
AOI21X1_HVT SPARE_7_0 ( .A1 ( optlc_net_79 ) , .A2 ( optlc_net_79 ) , 
    .A3 ( optlc_net_79 ) ) ;
AOI21X1_HVT SPARE_7_1 ( .A1 ( optlc_net_74 ) , .A2 ( optlc_net_74 ) , 
    .A3 ( optlc_net_74 ) ) ;
OAI21X1_HVT SPARE_8_0 ( .A1 ( optlc_net_79 ) , .A2 ( optlc_net_79 ) , 
    .A3 ( optlc_net_79 ) ) ;
OAI21X1_HVT SPARE_8_1 ( .A1 ( optlc_net_71 ) , .A2 ( optlc_net_71 ) , 
    .A3 ( optlc_net_71 ) ) ;
NAND3X1_HVT SPARE_9_0 ( .A1 ( optlc_net_73 ) , .A2 ( optlc_net_73 ) , 
    .A3 ( optlc_net_73 ) ) ;
NAND3X1_HVT SPARE_9_1 ( .A1 ( optlc_net_77 ) , .A2 ( optlc_net_77 ) , 
    .A3 ( optlc_net_77 ) ) ;
NOR3X1_HVT SPARE_10_0 ( .A1 ( optlc_net_78 ) , .A2 ( optlc_net_78 ) , 
    .A3 ( optlc_net_78 ) ) ;
NOR3X1_HVT SPARE_10_1 ( .A1 ( optlc_net_69 ) , .A2 ( optlc_net_69 ) , 
    .A3 ( optlc_net_69 ) ) ;
MUX21X1_HVT SPARE_11_0 ( .A1 ( optlc_net_80 ) , .A2 ( optlc_net_80 ) , 
    .S0 ( optlc_net_80 ) ) ;
MUX21X1_HVT SPARE_11_1 ( .A1 ( optlc_net_74 ) , .A2 ( optlc_net_74 ) , 
    .S0 ( optlc_net_74 ) ) ;
INVX2_RVT SPARE_12_0 ( .A ( optlc_net_79 ) ) ;
INVX2_RVT SPARE_12_1 ( .A ( optlc_net_71 ) ) ;
NBUFFX4_RVT SPARE_13_0 ( .A ( optlc_net_73 ) ) ;
NBUFFX4_RVT SPARE_13_1 ( .A ( optlc_net_75 ) ) ;
AND2X1_HVT SPARE_14_0 ( .A1 ( optlc_net_76 ) , .A2 ( optlc_net_76 ) ) ;
OR2X1_HVT SPARE_15_0 ( .A1 ( optlc_net_76 ) , .A2 ( optlc_net_76 ) ) ;
NBUFFX2_HVT BUFT_RR_0 ( .A ( \mem1/last_n [5] ) , .Y ( BUF_net_0 ) ) ;
NBUFFX2_HVT BUFT_RR_2 ( .A ( reset ) , .Y ( aps_rename_1_ ) ) ;
INVX1_RVT ZINV_72_inst_283 ( .A ( n619 ) , .Y ( ZINV_72_0 ) ) ;
NBUFFX2_HVT ZBUF_61_inst_1964 ( .A ( n700 ) , .Y ( mem_data2[1] ) ) ;
NAND3X0_RVT ctmTdsLR_3_569 ( .A1 ( gre_INV_149_0 ) , .A2 ( n630 ) , 
    .A3 ( tmp_net4 ) , .Y ( n521 ) ) ;
NOR4X1_HVT ctmTdsLR_1_574 ( .A1 ( n599 ) , .A2 ( n320 ) , .A3 ( n631 ) , 
    .A4 ( gre_INV_149_0 ) , .Y ( n511 ) ) ;
NBUFFX2_HVT ZBUF_262_inst_628 ( .A ( n511 ) , .Y ( ZBUF_262_0 ) ) ;
NAND3X0_RVT ctmTdsLR_1_2190 ( .A1 ( n665 ) , .A2 ( \top_mc1/sig_ir_out [7] ) , 
    .A3 ( \top_mc1/sig_ir_out [6] ) , .Y ( n267 ) ) ;
MUX41X1_RVT ctmTdsLR_1_2193 ( .A1 ( \top_mc1/sig_mdr_out [4] ) , 
    .A3 ( n617 ) , .A2 ( tmp_net39 ) , .A4 ( n663 ) , 
    .S0 ( \top_mc1/sig_mdr_out [4] ) , .S1 ( \top_mc1/sig_acc_out [4] ) , 
    .Y ( n341 ) ) ;
MUX41X1_HVT ctmTdsLR_1_2194 ( .A1 ( gre_net_84 ) , .A3 ( n617 ) , 
    .A2 ( tmp_net39 ) , .A4 ( n663 ) , .S0 ( gre_net_84 ) , 
    .S1 ( \top_mc1/sig_acc_out [7] ) , .Y ( n410 ) ) ;
endmodule


