/**
 * 16-bit register:
 * If load[t] == 1 then out[t+1] = in[t]
 * else out does not change
 */

`default_nettype none

module Register(
	input clk,
	input [15:0] in,
	input load,
	output [15:0] out
);

	always @(posedge clk) begin
		if (load)
			out <= in;
	end
	// Bit bit0(.in(in[0]), .out(out[0]), .load(load), .clk(clk));
	// Bit bit1(.in(in[1]), .out(out[1]), .load(load), .clk(clk));
	// Bit bit2(.in(in[2]), .out(out[2]), .load(load), .clk(clk));
	// Bit bit3(.in(in[3]), .out(out[3]), .load(load), .clk(clk));
	// Bit bit4(.in(in[4]), .out(out[4]), .load(load), .clk(clk));
	// Bit bit5(.in(in[5]), .out(out[5]), .load(load), .clk(clk));
	// Bit bit6(.in(in[6]), .out(out[6]), .load(load), .clk(clk));
	// Bit bit7(.in(in[7]), .out(out[7]), .load(load), .clk(clk));
	// Bit bit8(.in(in[8]), .out(out[8]), .load(load), .clk(clk));
	// Bit bit9(.in(in[9]), .out(out[9]), .load(load), .clk(clk));
	// Bit bit10(.in(in[10]), .out(out[10]), .load(load), .clk(clk));
	// Bit bit11(.in(in[11]), .out(out[11]), .load(load), .clk(clk));
	// Bit bit12(.in(in[12]), .out(out[12]), .load(load), .clk(clk));
	// Bit bit13(.in(in[13]), .out(out[13]), .load(load), .clk(clk));
	// Bit bit14(.in(in[14]), .out(out[14]), .load(load), .clk(clk));
	// Bit bit15(.in(in[15]), .out(out[15]), .load(load), .clk(clk));

endmodule
