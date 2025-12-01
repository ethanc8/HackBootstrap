/**
 * Adds two 16-bit values.
 * The most significant carry bit is ignored.
 * out = a + b (16 bit)
 */

`default_nettype none
module Add16(
	input [15:0] a,
	input [15:0] b,
	output [15:0] out
);

	wire [15:0] carry;

	HalfAdder ADD0(.a(a[0]), .b(b[0]), .sum(out[0]), .carry(carry[0]));

	genvar i;
	generate
	for(i = 1; i < 16; i = i + 1) begin
		FullAdder ADD(.a(a[i]), .b(b[i]), .c(carry[i-1]), .sum(out[i]), .carry(carry[i]));
	end
	endgenerate

endmodule
