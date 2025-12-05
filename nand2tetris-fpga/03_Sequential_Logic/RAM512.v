/**
* RAM512 implements 512 Bytes of RAM addressed from 0 - 511
* out = M[address]
* if (load =i= 1) M[address][t+1] = in[t]
*/

`default_nettype none
module RAM512(
	input clk,
	input [8:0] address,
	input [15:0] in,
	input load,
	output [15:0] out
);

	reg [15:0] regRAM [0:511]; 
	always @(posedge clk)
		if (load) regRAM[address[8:0]] <= in;

	assign out = regRAM[address[8:0]];

	// wire [15:0] out0;
	// wire [15:0] out1;

	// wire load0;
	// assign load0 = address[8] ? 0 : load;
	// wire load1;
	// assign load1 = address[8] ? load : 0;
	
	// // Put your code here:
	// RAM256(.clk(clk), .address(address[7:0]), .in(in), .load(load0), .out(out0));
	// RAM256(.clk(clk), .address(address[7:0]), .in(in), .load(load1), .out(out1));

	// assign out = address[8] ? out1 : out0;

endmodule
