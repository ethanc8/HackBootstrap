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
	Clock25_Reset20 CLKRST(.CLK(CLK), .clk(clk), .reset(reset));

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
		.outM(outM)
	);

	wire loadRAM;
	wire loadLED;
	wire loadDEBUG0;
	wire loadDEBUG1;
	wire loadDEBUG2;
	wire loadDEBUG3;
	wire loadDEBUG4;
	wire [15:0] outRAM;
	wire [15:0] outLED;
	wire [15:0] outBUT;
	wire [15:0] outDEBUG0;
	wire [15:0] outDEBUG1;
	wire [15:0] outDEBUG2;
	wire [15:0] outDEBUG3;
	wire [15:0] outDEBUG4;


	Memory mem(
		.address(addressM),
		.load(writeM),
		.out(inM),
		.loadRAM(loadRAM),
		.loadIO0(loadLED),
		.loadIOB(loadDEBUG0),
		.loadIOC(loadDEBUG1),
		.loadIOD(loadDEBUG2),
		.loadIOE(loadDEBUG3),
		.loadIOF(loadDEBUG4),
		.inRAM(outRAM),
		.inIO0(outLED),
		.inIO1(outBUT),
		.inIOB(outDEBUG0),
		.inIOC(outDEBUG1),
		.inIOD(outDEBUG2),
		.inIOE(outDEBUG3),
		.inIOF(outDEBUG4)
	);

	RAM3840 ram(
		.clk(clk),
		.address(addressM),
		.load(loadRAM),
		.in(outM),
		.out(outRAM)
	);

	Register led(
		.clk(clk),
		.load(loadLED),
		.in(outM),
		.out(outLED)
	);
	assign LED = outLED[1:0];

	assign outBUT = {14'b0, BUT};

	Register DEBUG0(
		.clk(clk),
		.load(loadDEBUG0),
		.in(outM),
		.out(outDEBUG0)
	);
	Register DEBUG1(
		.clk(clk),
		.load(loadDEBUG1),
		.in(outM),
		.out(outDEBUG1)
	);
	Register DEBUG2(
		.clk(clk),
		.load(loadDEBUG2),
		.in(outM),
		.out(outDEBUG2)
	);
	Register DEBUG3(
		.clk(clk),
		.load(loadDEBUG3),
		.in(outM),
		.out(outDEBUG3)
	);
	Register DEBUG4(
		.clk(clk),
		.load(loadDEBUG4),
		.in(outM),
		.out(outDEBUG4)
	);


endmodule
