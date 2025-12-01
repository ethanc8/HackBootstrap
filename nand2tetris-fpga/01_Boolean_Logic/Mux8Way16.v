/**
 * 16-bit multiplexor: 
 * for i = 0..15 out[i] = a[i] if sel == 0 
 *                        b[i] if sel == 1
 */

`default_nettype none
module Mux8Way16(
	input [15:0] a,
	input [15:0] b,
	input [15:0] c,
	input [15:0] d,
	input [15:0] e,
	input [15:0] f,
	input [15:0] g,
	input [15:0] h,
   	input [2:0] sel,
	output [15:0] out
);

	wire [15:0] ab, cd, abcd, ef, gh, efgh;

	Mux16 AB(.a(a), .b(b), .sel(sel[0]), .out(ab));
	Mux16 CD(.a(c), .b(d), .sel(sel[0]), .out(cd));
	Mux16 ABCD(.a(ab), .b(cd), .sel(sel[1]), .out(abcd));

	Mux16 EF(.a(e), .b(f), .sel(sel[0]), .out(ef));
	Mux16 GH(.a(g), .b(h), .sel(sel[0]), .out(gh));
	Mux16 EFGH(.a(ef), .b(gh), .sel(sel[1]), .out(efgh));

	Mux16 OUT(.a(abcd), .b(efgh), .sel(sel[2]), .out(out));

endmodule
