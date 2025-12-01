/** 
 * Multiplexor:
 * out = a if sel == 0
 *       b otherwise
 */

`default_nettype none
module Mux(
	input a,
	input b,
	input sel,
	output out
);

	wire notSel;
	wire outA;
	wire outB;
	Not NOT(.in(sel), .out(notSel));
	Nand NANDA(.a(a), .b(notSel), .out(outA));
	Nand NANDB(.a(b), .b(sel), .out(outB));
	Nand NANDOUT(.a(outA), .b(outB), .out(out));

endmodule
