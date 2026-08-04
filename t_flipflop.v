// Standalone T Flip-Flop Module
module t_flipflop (
    input  wire clk,   // Clock input
    input  wire rst,   // Asynchronous active-high reset
    input  wire t,     // Toggle input
    output reg  q,     // Output q
    output wire q_bar  // Inverted output q
);

    // Continuous assignment for the inverted output
    assign q_bar = ~q;

    // Sequential logic block
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 1'b0; // Clear output on reset
        end else begin
            if (t) begin
                q <= ~q;  // Invert/Toggle state
            end else begin
                q <= q;   // Hold state
            end
        end
    end

endmodule
