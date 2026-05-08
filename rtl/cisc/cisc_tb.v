`timescale 1ns/1ps

`ifndef CLK_PERIOD
    `define CLK_PERIOD 1.4
`endif

module cisc_tb();
    reg reset;
    reg clk = 1'b0;
    wire [7:0] mem_data_in;
    wire [7:0] mem_data_out;
    wire [7:0] mem_data1;
    wire [7:0] mem_data2;

    parameter real PERIOD = `CLK_PERIOD;

    cisc U0(.reset(reset), .clk(clk), .mem_data_in(mem_data_in), .mem_data_out(mem_data_out),.mem_data1(mem_data1), .mem_data2(mem_data2));

    always begin
        #(PERIOD/2)
        clk = ~clk;
    end

    initial begin
        `ifdef SIM_DESC
            $display("%s", `SIM_DESC);
        `endif
    end

    initial begin
        $fsdbDumpfile(`FSDB_FILE);
        $fsdbDumpvars(0, cisc_tb);
    end

    `ifdef DUMP_SAIF
        initial begin
            $set_toggle_region(cisc_tb.U0);

            // reset phase
            #(PERIOD * 4); // 1.4 * 4 = 5.6

            // start after reset complete
            $toggle_start();

            // Fibonacci sequence loop
            #(PERIOD * 469.5); // 1.4 * 469.5 = 657.3

            // stop at 662.9(= 1.4 * 473.5)
            $toggle_stop();

            $toggle_report("activity.saif", 1.0e-12, "cisc_tb.U0");
            // filename, time unit, instance name
        end

        initial begin
            $dumpfile("rtl.vcd");
            $dumpvars(0, cisc_tb.U0);
        end
    `endif

    initial begin
        `ifdef USE_SDF
            $display("SDF annotation: %s (%s)", `SDF_FILE, `SDF_MODE);
            $sdf_annotate(`SDF_FILE, U0, , `SDF_LOG, `SDF_MODE);
        `else
            $display("No SDF annotation");
        `endif
    end

    initial begin

        reset = 1'b0;
        #(PERIOD/4)

        reset = 1'b1;
        #(PERIOD*3)

        reset = 1'b0;

        #1000

        $finish;
    end


endmodule


