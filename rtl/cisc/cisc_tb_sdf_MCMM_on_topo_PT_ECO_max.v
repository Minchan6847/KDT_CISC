`timescale 1ns/1ps

module cisc_tb();
    reg reset;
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
	$sdf_annotate("../../tools_cisc/pt/MCMM_on/topo/7.PT_ECO/sdf/cisc-max-3.0.sdf", U0, , "sdf.log", "MAXIMUM");
//	$sdf_annotate("../../tools_cisc/pt/MCMM_on/topo/7.PT_ECO/sdf/cisc-min-3.0.sdf", U0, , "sdf.log", "MINIMUM");

        reset = 1'b0;
        #0.3
//        reset = 1'b1;
//        #0.086
//        reset = 1'b0;

//        #0.214
        reset = 1'b1;
//        #1.434
//      #1.4
//      #1.7
        #2.8
        reset = 1'b0;

        #1000
//	reset = 1'b1;
//	#1
//	reset = 1'b0;

        $finish;
    end

    initial begin
        $fsdbDumpfile("wave.fsdb");
	    $fsdbDumpvars(0, cisc_tb);
    end

endmodule


