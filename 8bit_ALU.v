module alu (
    input  [7:0] a, b,     // 8-bit inputs
    input  [2:0] sel,      // Operation select
    output reg [7:0] out,  // Result
    output reg carry_out   // Carry flag for addition
);

    always @(*) begin
        carry_out = 1'b0;
        case(sel)
            3'b000: {carry_out, out} = a + b; // Addition
            3'b001: out = a - b;             // Subtraction
            3'b010: out = a & b;             // AND
            3'b011: out = a | b;             // OR
            3'b100: out = a ^ b;             // XOR
            3'b101: out = ~(a | b);          // NOR
            3'b110: out = (a > b) ? 8'd1 : 8'd0; // Comparison
            default: out = 8'h00;
        endcase
    end
endmodule
