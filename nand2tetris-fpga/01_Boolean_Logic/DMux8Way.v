/**
 * 8-way demultiplexor:
 * {a, b, c, d, e, f, g, h} = {in, 0, 0, 0, 0, 0, 0, 0} if sel == 000
 *                            {0, in, 0, 0, 0, 0, 0, 0} if sel == 001
 *                            etc.
 *                            {0, 0, 0, 0, 0, 0, 0, in} if sel == 111
 */

`default_nettype none
module DMux8Way(
	input in,
	input [2:0] sel,
    output a,
	output b,
	output c,
	output d,
	output e,
	output f,
	output g,
	output h
);

	
	wire abcd, ab, cd, efgh, ef, gh;

	DMux IN(.in(in), .sel(sel[2]), .a(abcd), .b(efgh));

	DMux ABCD(.in(abcd), .sel(sel[1]), .a(ab), .b(cd));
	DMux AB(.in(ab), .sel(sel[0]), .a(a), .b(b));
	DMux CD(.in(cd), .sel(sel[0]), .a(c), .b(d));

	DMux EFGH(.in(efgh), .sel(sel[1]), .a(ef), .b(gh));
	DMux EF(.in(ef), .sel(sel[0]), .a(e), .b(f));
	DMux GH(.in(gh), .sel(sel[0]), .a(g), .b(h));

endmodule
