`timescale 1ns / 1ps

module tb_t_flipflop;

    // Inputs (declared as registers)
    reg clk;
    reg rst;
    reg t;

    // Outputs (declared as wires)
    wire q;
    wire q_bar;

    // Instantiate the Unit Under Test (UUT)
    t_flipflop uut (
        .clk(clk),
        .rst(rst),
        .t(t),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock Generator: 20ns period (50 MHz)
    always begin
        #10 clk = ~clk;
    end

    initial begin
        // Initialize inputs
        clk = 0;
        rst = 1;
        t = 0;

        // Display header in console
        $display("Time\t rst \t T \t Q \t Q_bar");
        $display("---------------------------------------");
        $dumpfile("t_flipflop");
        $dumpvars(0, tb_t_flipflop);

        // Release reset mid-clock cycle at 15ns
        #15 rst = 0;
        
        // Test Case 1: T=1 -> Output should toggle (0 -> 1) at 20ns clock edge
        t = 1;
        #20;
        $display("%0dns\t  %b  \t %b \t %b \t   %b (Toggled)", $time, rst, t, q, q_bar);

        // Test Case 2: T=1 -> Output should toggle again (1 -> 0) at 40ns clock edge
        t = 1;
        #20;
        $display("%0dns\t  %b  \t %b \t %b \t   %b (Toggled)", $time, rst, t, q, q_bar);

        // Test Case 3: T=0 -> Output should HOLD state (stay 0) at 60ns clock edge
        t = 0;
        #20;
        $display("%0dns\t  %b  \t %b \t %b \t   %b (Holding)", $time, rst, t, q, q_bar);

        // Test Case 4: T=1 -> Output should toggle (0 -> 1) at 80ns clock edge
        t = 1;
        #20;
        $display("%0dns\t  %b  \t %b \t %b \t   %b (Toggled)", $time, rst, t, q, q_bar);

        // End simulation
        $finish;
    end
      
endmodule
