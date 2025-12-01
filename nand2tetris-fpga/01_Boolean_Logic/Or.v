 /**
 * Or gate:
 * out = 1 if (a == 1 or b == 1)
 *       0 otherwise
 */

`default_nettype none
module Or(
	input a,
	input b,
	output out
);

	wire notA;
	wire notB;
	Not NOTA(.in(a), .out(notA));
	Not NOTB(.in(b), .out(notB));

	Nand NAND(.a(notA), .b(notB), .out(out));

endmodule
