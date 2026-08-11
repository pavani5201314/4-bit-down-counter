`timescale 1ns/1ps

module tb_down_counter_4bit;

    reg clk;
    reg reset;
    wire [3:0] count;

    // Instantiate the design
    down_counter_4bit uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;

        $display("Time\tReset\tCount");
        $monitor("%0t\t%b\t%b (%d)", 
                 $time, reset, count, count);

        // Apply reset
        #10;
        reset = 0;

        // Allow counter to count down
        #170;

        $finish;
    end

endmodule