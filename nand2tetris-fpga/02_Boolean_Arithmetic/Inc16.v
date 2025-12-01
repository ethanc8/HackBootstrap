/**
 * 16-bit incrementer:
 * out = in + 1 (arithmetic addition)
 */

`default_nettype none
module Inc16(
	input [15:0] in,
	output [15:0] out
);

	wire [15:0] one;
	assign one = 1;

	Add16 ADD(.a(in), .b(one), .out(out));

endmodule
