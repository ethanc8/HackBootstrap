/**
 * 1-bit register:
 * If load[t] == 1 then out[t+1] = in[t]
 *    else out does not change (out[t+1] = out[t])
 */

`default_nettype none
module Bit(
	input clk,
	input in,
	input load,
	output out
);

	wire dffout;
	wire muxin;
	assign muxin = load ? in : dffout;
	DFF dff0(.in(muxin), .out(dffout), .clk(clk));
	assign out = dffout;

endmodule
