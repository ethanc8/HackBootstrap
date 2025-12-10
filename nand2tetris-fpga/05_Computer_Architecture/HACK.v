/**
 * The HACK computer, including CPU, ROM, RAM and the generator for
 * reset and clk (25MHz) signal. For approx. 20us HACK CPU resets.
 * From this point onward the user is at the mercy of the software.
 * In particular, depending on the program's code, the LED may show
 * some output and the user may be able to interact with the computer
 * via the BUT.
 */

`default_nettype none
module HACK( 
    input CLK,			// external clock 100 MHz	
	input [1:0] BUT,	// user button (0 if pressed, 1 if released)
	output [1:0] LED	// leds (0 off, 1 on)
);

	wire clk, reset;
	Clock25_Reset20 CLKRST(.CLK(CLK), .out(clk), .reset(reset));

	wire [15:0] pc;
	wire [15:0] instruction;
	ROM rom(.pc(pc), .instruction(instruction));

	wire [15:0] addressM;
	wire writeM;
	wire [15:0] inM;
	wire [15:0] outM;
	CPU cpu(
		.reset(reset),
		.clk(clk),
		.pc(pc),
		.instruction(instruction),
		.addressM(addressM),
		.writeM(writeM),
		.inM(inM),
		.outM(outM),
	);

	wire loadRAM, wire loadIO0, wire loadIOB, wire loadIOC, wire loadIOD, wire loadIOE, wire loadIOF;
	wire inRAM [15:0];
	RAM(.clk(clk), .address(address), .load(loadRAM), .in(outM), .out(inRAM));

	

endmodule
