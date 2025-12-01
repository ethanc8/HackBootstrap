/**
 * And gate: 
 * out = 1 if (a == 1 and b == 1)
 *       0 otherwise
 */

`default_nettype none
module And(
	input a,
	input b,
	output out
);

	wire aNandB;
	Nand NAND1(.a(a), .b(b), .out(aNandB));

	Not NOT1(.in(aNandB), .out(out));

endmodule
