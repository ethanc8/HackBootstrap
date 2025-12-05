/**
* RAM3840 implements 3840 Bytes of RAM addressed from 0 - 3839
* out = M[address]
* if (load =i= 1) M[address][t+1] = in[t]
*/

`default_nettype none
module RAM3840(
	input clk,
	input [11:0] address,
	input [15:0] in,
	input load,
	output [15:0] out
);

	reg [15:0] regRAM [0:3839]; 
	always @(posedge clk)
		if (load) regRAM[address[11:0]] <= in;

	assign out = regRAM[address[11:0]];
	
	// DMux8Way(.in(load), .a(load0), .b(load1), .c(load2), .d(load3), .e(load4), .f(load5), .g(load6), .h(load7), .sel(address[11:9]));

	// wire load0; wire [0:7] out0;
	// wire load1; wire [0:7] out1;
	// wire load2; wire [0:7] out2;
	// wire load3; wire [0:7] out3;
	// wire load4; wire [0:7] out4;
	// wire load5; wire [0:7] out5;
	// wire load6; wire [0:7] out6;
	// wire load7; wire [0:7] out7;

	// RAM512(.in(in), .load(load0), .out(out0), .address(address[8:0]));
	// RAM512(.in(in), .load(load1), .out(out1), .address(address[8:0]));
	// RAM512(.in(in), .load(load2), .out(out2), .address(address[8:0]));
	// RAM512(.in(in), .load(load3), .out(out3), .address(address[8:0]));
	// RAM512(.in(in), .load(load4), .out(out4), .address(address[8:0]));
	// RAM512(.in(in), .load(load5), .out(out5), .address(address[8:0]));
	// RAM512(.in(in), .load(load6), .out(out6), .address(address[8:0]));
	// RAM512(.in(in), .load(load7), .out(out7), .address(address[8:0]));

	// Mux8Way16(.a(out0), .b(out1), .c(out2), .d(out3), .e(out4), .f(out5), .g(out6), .h(out7), .out(out), .sel(address[11:9]));

endmodule
