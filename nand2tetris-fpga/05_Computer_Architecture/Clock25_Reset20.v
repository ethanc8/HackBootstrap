/**
* Uses CLK of 100MHz to generate:
* internal clock signal clk with 25MHz and
* a reset signal of approx. 20us length
*/
`default_nettype none
module Clock25_Reset20( 
    input CLK,			// external clock 100 MHz	
	output clk,			// internal clock 25 Mhz
	output reset 		// reset signal approx. 20us
);

	// prescaler[1] will divide it by 4
	wire [15:0] prescaler;
	PC PRESCALER(.clk(CLK),.load(1'b0),.in(16'b0),.reset(1'b0),.inc(1'b1),.out(prescaler));
	Buffer 	CLOCK(.in(prescaler[1]),.out(clk));

	wire reset_unbuf = (prescaler < 2000);

	Buffer RESETBUF(.in(reset_unbuf), .out(reset));

endmodule
