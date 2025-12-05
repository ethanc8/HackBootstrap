/**
 * A 16-bit counter with load and reset control bits.
 * if      (reset[t] == 1) out[t+1] = 0
 * else if (load[t] == 1)  out[t+1] = in[t]
 * else if (inc[t] == 1)   out[t+1] = out[t] + 1  (integer addition)
 * else                    out[t+1] = out[t]
 */

`default_nettype none
module PC(
	input clk,
	input [15:0] in,
	input load,
	input inc,
	input reset,
	output [15:0] out
);	
	
	// always @(posedge clk) begin
	// 	if (reset)
	// 			out <= 16'd0;
	// 	else if (load)
	// 			out <= in;
	// 	else if (inc)
	// 			out <= out + 16'd1;
	// 	// else hold
	// end

	wire loadReg;
	assign loadReg = reset | load | inc;

	wire [15:0] outReg;
	wire [15:0] regInc;
	wire [15:0] inLoad;
	wire [15:0] inReg;
	assign regInc = inc ? outReg + 1 : 0;
	assign inLoad = load ? in : regInc;
	assign inReg = reset ? 0 : inLoad;

	Register reg0(.in(inReg), .load(loadReg), .out(outReg), .clk(clk));
	
	assign out = outReg;

endmodule
