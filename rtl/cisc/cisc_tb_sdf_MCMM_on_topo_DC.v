`timescale 1ns/1ps

module cisc_tb();
    reg reset = 1'b0;
    reg clk = 1'b0;
    wire [7:0] mem_data_in;
    wire [7:0] mem_data_out;
    wire [7:0] mem_data1;
    wire [7:0] mem_data2;

    cisc U0(.reset(reset), .clk(clk), .mem_data_in(mem_data_in), .mem_data_out(mem_data_out),.mem_data1(mem_data1), .mem_data2(mem_data2));

    always begin
        #0.7
        clk = ~clk;
    end

    initial begin
//	$sdf_annotate("../../tools_cisc/dc/write/cisc-topo.sdf", U0, , "sdf.log", "MAXIMUM", , "VCS_NEG_TCHK");

//	$sdf_annotate("../../tools_cisc/dc/MCMM_on/write/cisc-topo.sdf", U0, , "sdf.log", "MAXIMUM");
	$sdf_annotate("../../tools_cisc/dc/MCMM_on/write/cisc-topo.sdf", U0, , "sdf.log", "MINIMUM");

//	$sdf_annotate("../../tools_cisc/dc/write/cisc-topo.sdf", U0, "sdf.log")
        #0.3
        reset = 1'b1;
        #1.4
        reset = 1'b0;

        #1000
//	reset = 1'b1;
//	#1
//	reset = 1'b0;

        $finish;
    end

//    initial begin
//        $monitor("[%t] clock = %h, reset_N = %h, A = %h, Synch_Leading_Edge_A = %h", $time, clock, reset_N, A, Synch_Leading_Edge_A);
//    end

    initial begin
        $fsdbDumpfile("wave.fsdb");
	$fsdbDumpvars(0, cisc_tb);
    end

endmodule


