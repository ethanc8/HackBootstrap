/**
 * 16-bit multiplexor: 
 * for i = 0..15 out[i] = a[i] if sel == 0 
 *                        b[i] if sel == 1
 */

`default_nettype none
module Mux4Way16(
	input [15:0] a,
	input [15:0] b,
	input [15:0] c,
	input [15:0] d,
   	input [1:0] sel,
	output [15:0] out
);
	
	wire [15:0] ab, cd;

	Mux16 AB(.a(a), .b(b), .sel(sel[0]), .out(ab));
	Mux16 CD(.a(c), .b(d), .sel(sel[0]), .out(cd));
	Mux16 ABCD(.a(ab), .b(cd), .sel(sel[1]), .out(out));

endmodule
